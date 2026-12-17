# 校园自行车维修系统

校企合作实践项目。围绕校园场景的自行车维修服务，提供学生在线报修、维修师傅接单处理、管理员后台运营的一体化平台。

系统由三部分组成：面向学生的 H5 移动端、面向维修师傅的 H5 工作台，以及面向管理员的 Web 管理后台，三者共享同一套后端服务与数据库。

## 功能模块

- **学生端（H5）**：登录注册、在线报修、到店预约、紧急救援、工单进度查询、服务评价、意见反馈、维修站点浏览、个人中心。
- **师傅端（H5）**：工单调度与接单、工单处理与完工、账单与收益、配件与价格维护、师傅账号管理、个人评价、服务设置。
- **管理后台（Web）**：工作台看板、工单管理、维修站点管理、服务与配件价格管理、收益统计与导出、维修师傅管理、用户管理、服务评价与反馈管理、公告管理、系统设置、系统管理（用户/角色/菜单/字典）。
- **后端服务**：认证与短信、权限安全、工单流转、文件与资源管理、数据统计、定时任务与代码生成等公共能力。

## 架构与设计

```
 学生 H5 (uni-app)          师傅 H5 (uni-app)          管理后台 (Vue3 + Ant Design Vue)
        │                          │                            │
        └──────────────┬───────────┴─────────────┬──────────────┘
                       │  HTTP / JSON (JWT)       │
                       ▼                          ▼
              ┌──────────────────────────────────────────────┐
              │          Spring Boot 后端（端口 10003）        │
              │  /h5/**   H5 用户 & 师傅接口                  │
              │  /repairshop/**、/system/**  管理端接口       │
              │  Spring Security + JWT 过滤器 + 角色校验      │
              └──────────────┬───────────────┬──────────────┘
                             │               │
                        MySQL 8.0         Redis（Token / 验证码 / 频控）
```

### 多端会话隔离

- 登录成功后 JWT 中记录 `userType`：`users`（学生）、`master`（师傅）、管理端用户沿用系统角色。
- `JwtAuthenticationTokenFilter` 跳过 `/h5/**`（由 H5 Controller 内部校验 Token 与角色），
  其余路径一律走 Spring Security 过滤链；若携带的是 `users`/`master` 的 Token 访问管理端接口，
  直接返回 `403 H5账号无权访问管理端接口`，避免越权写入 `sys_user` 或调用后台接口。
- H5 接口按角色再校验一次：用户端只允许 `users`，师傅端只允许 `master`；师傅修改资料时
  忽略请求体中的 `id`，强制使用当前登录账号的 `userId`，防止改他人手机号接管账号。

### 工单状态机

工单状态：`0 待接单 → 1 待到店 → 2 维修中 → 3 待取车 → 4 已完成`，另有 `5 已取消`、`6 已爽约`。

| 动作 | 触发角色 | 前置状态 | 目标状态 |
|---|---|---|---|
| 创建工单 | 学生 | - | 0 |
| 接单 `accept` | 师傅 | 0 | 1（写入 `repairman_id`） |
| 到店 `arrive` | 师傅（须为接单师傅） | 1 | 2 |
| 提交完工 `completeRepair` | 师傅（须为接单师傅） | 2 | 3（写入维修说明与金额） |
| 确认取车 `confirmPickup` | 学生（工单归属人） | 3 | 4（写入完成时间） |
| 取消 `cancel` | 学生（工单归属人） | 0 / 1 | 5 |

- 状态更新使用 **CAS 乐观更新**：`UPDATE ... SET order_status = ? WHERE id = ? AND order_status = ?`，
  更新行数不为 1 时提示“工单状态已变化，请刷新后重试”，避免并发重复流转。
- 每次流转写入 `zxtk_work_order_log`（操作人、前后状态、动作、备注）。
- 管理端编辑工单时禁止直接修改 `order_status` 与 `amount`，状态与金额只能由上述流程写入。
- 金额校验：非负、上限 `9999999999.99`（对齐 `DECIMAL(12,2)`）、超过两位小数按 `HALF_UP` 舍入。

### 认证与短信

- 学生/师傅登录采用“手机号 + 短信验证码”，验证码存 Redis，默认 10 分钟有效；
  同一手机号 60 秒内只能发送一次；连续输错 5 次作废验证码并锁定 10 分钟；
  校验成功后立即删除验证码，防止重放。
- 未配置阿里云短信 AK/SK 时进入演示模式：验证码打印到后端控制台，便于本地演示。
- 管理端登录沿用验证码 + 账号密码，JWT 存 Redis，支持登录失败次数限制。

### 数据库

- `zxtk_repairshop.sql` 为全量恢复脚本（建表 + 基础数据），已做演示数据脱敏：
  移除与修车业务无关的历史业务表（考生信息、线索跟踪、照片、用户地址等）、
  清空运营日志表记录、移除真实姓名/手机号/IP，示例账号统一为 `138xxxxxxxx` 占位号。
- 业务表：`zxtk_users`（学生）、`zxtk_repairman`（师傅）、`zxtk_station`（站点）、
  `zxtk_price`（配件/服务价格）、`zxtk_work_order`（工单）、`zxtk_work_order_log`（工单日志）、
  `zxtk_review`（评价）、`zxtk_feedback`（反馈）。
- 权限与系统表沿用标准权限模型：`sys_user`、`sys_role`、`sys_menu`、`sys_role_menu`、`sys_config` 等。

## 目录结构

| 目录 / 文件 | 说明 | 主要技术 |
|---|---|---|
| `zxtk-repairshop-server-dev/` | 后端服务（Maven 多模块：admin / common / framework / generator / h5 / system） | Java、Spring Boot、MyBatis、MySQL、Redis |
| `repairshop-web-dev/` | Web 管理端 | Vue3、Vite、Ant Design Vue |
| `repairshop-h5-dev/` | H5 移动端（学生端 + 师傅端，可打包小程序） | uni-app、Vue3、Vite |
| `zxtk_repairshop.sql` | 数据库脚本（建表与基础数据） | MySQL |

## 环境要求

- Java 8 运行环境与 Maven
- Node.js 与 npm
- MySQL 数据库、Redis 服务

## 启动方式

### 后端服务（默认端口 10003）

```bash
cd zxtk-repairshop-server-dev
mvn clean package            # 含单元测试：状态机 / 多端隔离 / 短信防穷举
java -jar repairshop-admin/target/repairshop-admin.jar
```

也可在 IDE 中直接运行启动类 `com.zxtk.ZxtkRepairshopApplication`（位于 `repairshop-admin` 模块）。接口文档地址：`http://localhost:10003/swagger-ui/index.html`。

启动前需先准备数据库并执行 `zxtk_repairshop.sql`，再设置下表中列出的运行环境变量。切换生产环境使用 `--spring.profiles.active=prod`。

### 单元测试

后端包含 23 个 JUnit5 + Mockito 单元测试（18 + 5），不依赖数据库与 Redis：

```bash
cd zxtk-repairshop-server-dev
mvn test                     # 全部测试
mvn -pl repairshop-system -am test   # 只跑工单状态机与短信测试
```

| 测试类 | 覆盖内容 |
|---|---|
| `ZxtkWorkOrderServiceImplTest` | 工单状态机非法流转、归属校验、金额上限与精度、CAS 并发冲突 |
| `JwtAuthenticationTokenFilterTest` | H5 用户/师傅 Token 访问管理端返回 403、管理员 Token 放行、`/h5/**` 跳过过滤器 |
| `SmsServiceImplTest` | 验证码一次性使用、连续 5 次失败锁定、发送频控、演示模式 |

### Web 管理端

```bash
cd repairshop-web-dev
npm install
npm run dev        # 开发模式，代理目标见 env/.env.dev 中的 VITE_PROXY_TARGET
npm run build      # 生产构建
```

### H5 移动端

```bash
cd repairshop-h5-dev
npm install
npm run dev:h5          # 浏览器中调试
npm run dev:mp-weixin   # 微信开发者工具中调试小程序
```

H5 开发环境的接口代理目标见 `.env.development`。

## 运行环境变量

凭据不写入代码与配置文件，统一由运行环境注入：

| 环境变量 | 是否必需 | 用途 |
|---|---|---|
| `JWT_SECRET` | 必需，缺失时应用启动失败 | JWT 签名密钥，建议使用足够长度的随机串 |
| `ALIYUN_SMS_ACCESS_KEY_ID`、`ALIYUN_SMS_ACCESS_KEY_SECRET` | 使用短信时必需；未配置时进入演示模式，验证码仅打印到后端控制台 | 阿里云短信 |
| `WECHAT_CORP_SECRET`、`WECHAT_CORP_SECRET_2` | 使用企业微信时必需 | 企业微信应用 secret |
| `WECHAT_USER_INFO_URL` | 使用企业微信时必需 | 企业微信用户信息接口地址 |
| `WECHAT_MINI_SECRET` | 使用小程序时必需 | 小程序 secret |
| `WECHAT_CORP_ID` | 企业微信调试类使用 | 企业微信 corpId |
| `DB_USERNAME`、`DB_PASSWORD` | 生产环境必需（prod 无默认值，缺失则连接失败）；本地 dev 默认 `root / 123456` | MySQL 账号密码 |
| `REDIS_PASSWORD` | 生产环境必需（prod 无默认值）；本地 dev 默认 `123456` | Redis 密码 |
| `DRUID_USERNAME`、`DRUID_PASSWORD` | 生产环境必需（prod 无默认值）；本地 dev 默认 `admin / 123456` | Druid 监控控制台账号密码 |
| `UPLOAD_PATH` | 可选，默认 `.`（项目根目录）；生产建议 `/data/upload` | 文件上传根目录 |
| `UPLOAD_URL` | 可选，默认 `http://localhost:10003/common/upload` | 上传接口对外地址 |

设置方式：IDE 的 Run/Debug Configurations → Environment variables；命令行 Linux / macOS 用 `export KEY=值`，Windows 用 `set KEY=值`；也支持 `-DKEY=值` 形式的 JVM 参数。

> 说明：本仓库不含任何真实凭据。dev 配置保留了本地演示用的默认值（`123456`），
> 仅用于本机一键启动；**生产部署必须通过上述环境变量注入自己的口令**，全局搜索 `123456` 即可确认
> 这些默认值只出现在 dev 配置里。

## 贡献说明

- 依赖与构建产物不入库：`node_modules/`、`target/`、`dist/`、`logs/`、`.idea/` 等已加入忽略规则。
- 新增依赖后请一并提交依赖清单文件，保证他人可直接完成构建。
- 修改后端接口或前端调用时，同步更新本文档对应说明，避免文档与实际不一致。
