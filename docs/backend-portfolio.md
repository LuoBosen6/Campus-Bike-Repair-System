# 后端项目说明（个人参与部分清单）

本文档用于说明本仓库中**由我负责实现的后端模块**及其设计要点，便于面试时定位代码、讲解思路。
项目基于通用后台框架二次开发，框架自带的权限/代码生成/监控等基础能力不属于个人亮点，
下面列出的是我实际参与开发的核心业务与安全设计。

## 一、我负责的代码范围

### 1. 工单核心（状态机）

| 文件 | 说明 |
|---|---|
| `repairshop-system/src/main/java/com/zxtk/system/service/impl/ZxtkWorkOrderServiceImpl.java` | 工单创建、状态流转、收益统计、看板数据 |
| `repairshop-system/src/main/java/com/zxtk/system/domain/ZxtkWorkOrder.java` | 工单实体（状态、金额、预约、位置、故障类型） |
| `repairshop-system/src/main/resources/mapper/system/ZxtkWorkOrderMapper.xml` | 工单/工单日志 SQL，含 CAS 状态更新 |
| `repairshop-system/src/main/java/com/zxtk/system/domain/ZxtkWorkOrderLog.java` | 工单流转日志 |

设计要点：

- 状态机 `0 待接单 → 1 待到店 → 2 维修中 → 3 待取车 → 4 已完成`，另有 `5 已取消`、`6 已爽约`；
  每一步只允许对应角色在对应前置状态下触发。
- 状态更新用数据库 CAS：`UPDATE ... WHERE id = ? AND order_status = ?`，失败即提示刷新重试。
- 每次流转写 `zxtk_work_order_log`（谁、从什么状态到什么状态、动作、备注）。
- 金额限制：非负、不超过 `9999999999.99`、超过两位小数按 `HALF_UP` 舍入（对齐 `DECIMAL(12,2)`）。
- 管理端编辑工单时禁止直接改状态与金额，防止绕过状态机二次改价。

### 2. H5 端接口层（学生 / 师傅）

| 文件 | 说明 |
|---|---|
| `repairshop-h5/.../controller/auth/AuthController.java` | 短信验证码、注册、登录（学生/师傅）、退出、当前用户信息 |
| `repairshop-h5/.../controller/user/UserH5Controller.java` | 学生端工单：创建、我的工单、详情、日志、取消、确认取车 |
| `repairshop-h5/.../controller/master/MasterWorkOrderController.java` | 师傅端：接单、到店、完工、账单、评价、收入汇总 |
| `repairshop-h5/.../controller/user/ReviewH5Controller.java` | 学生提交评价 |
| `repairshop-h5/.../controller/user/FeedbackH5Controller.java` | 学生意见反馈 |
| `repairshop-h5/.../controller/H5ResourceController.java` | 站点、配件、师傅资料（按角色限定） |

设计要点：

- H5 接口与管理端接口物理分离：`/h5/**` 由 Controller 自己校验 Token 与角色，
  Spring Security 的 JWT 过滤器跳过该前缀。
- 每个接口都校验“当前登录人是否为工单归属人/接单师傅”，防止横向越权。
- 师傅修改资料时强制 `setId(当前登录人 userId)`，忽略请求体传入的 id。

### 3. 认证与短信安全

| 文件 | 说明 |
|---|---|
| `repairshop-system/.../service/impl/AuthServiceImpl.java` | 注册/登录业务，验证码校验统一走 SmsService |
| `repairshop-system/.../service/impl/SmsServiceImpl.java` | 验证码发送、校验、失败锁定、发送频控 |
| `repairshop-framework/.../security/filter/JwtAuthenticationTokenFilter.java` | JWT 过滤、H5/管理端会话隔离 |
| `repairshop-framework/.../web/service/TokenService.java` | Token 生成、解析、Redis 会话存储、刷新 |

设计要点：

- 验证码存 Redis（默认 10 分钟），一次性使用，校验成功立即删除。
- 同一手机号 60 秒内只能发一次；连续输错 5 次作废验证码并锁定 10 分钟（防 6 位验证码穷举）。
- H5 用户（`userType=users`）或师傅（`master`）的 Token 访问管理端接口时直接返回 403。
- 未配置短信 AK/SK 时进入演示模式：验证码打印到控制台，便于本地演示。

### 4. 管理端业务接口

`repairshop-admin/src/main/java/com/zxtk/web/controller/admin/` 下的
`OrderController`、`StationController`、`PriceController`、`RepairmanController`、
`ReviewController`、`FeedbackController`、`RevenueController`、`WorkbenchController`、`UserController`。

### 5. 数据库

`zxtk_repairshop.sql`：业务表 `zxtk_users / zxtk_repairman / zxtk_station / zxtk_price /
zxtk_work_order / zxtk_work_order_log / zxtk_review / zxtk_feedback`，以及权限模型基础表。

### 6. 单元测试（本次补充）

| 测试类 | 覆盖点 |
|---|---|
| `repairshop-system/.../ZxtkWorkOrderServiceImplTest.java` | 非法状态流转、归属校验、金额上限/精度、CAS 冲突、取车完成 |
| `repairshop-framework/.../JwtAuthenticationTokenFilterTest.java` | H5/师傅 Token 访问管理端 403、管理员放行、`/h5/**` 跳过过滤器 |
| `repairshop-system/.../SmsServiceImplTest.java` | 验证码一次性使用、5 次失败锁定、发送频控、演示模式 |

运行方式：`cd zxtk-repairshop-server-dev && mvn test`（JUnit5 + Mockito，不依赖数据库和 Redis）。

## 二、面试时可讲的三个技术点

1. **多端会话隔离**：同一个后端同时服务学生 H5、师傅 H5 和管理端。登录时把角色写入
   JWT 会话（`userType`），过滤器对管理端路径拒绝 H5 Token；H5 路径由 Controller 再校验角色。
   解决的是“共用一套 JWT 时低权限 Token 越权调后台接口”的问题。
2. **工单状态机的并发安全**：状态更新用条件更新（CAS）而不是“先查后改”，
   并发接单时只有一个成功；每次流转写日志，便于对账与排查。
3. **短信验证码防穷举**：验证码一次性、60 秒频控、5 次失败锁定，
   并在注册/登录两条链路复用同一套校验逻辑，避免只在一处加固。

## 三、边界说明（避免夸大）

- 框架自带的权限模型、代码生成、监控、定时任务等为通用能力，不计入个人亮点。
- 项目定位为演示版，未做压力测试和线上部署；验证方式为构建 + 单元测试 + 手工走查。
- Web 管理端与 H5 前端页面为团队协作完成，本文档只列出后端部分。
