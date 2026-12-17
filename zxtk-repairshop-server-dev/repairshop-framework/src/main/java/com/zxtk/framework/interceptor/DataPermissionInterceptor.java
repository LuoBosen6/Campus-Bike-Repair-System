//package com.zxtk.framework.interceptor;
//
//import com.zxtk.common.annotation.DataPermission;
//import com.zxtk.system.service.IZxtkWarnUsersService;
//import net.sf.jsqlparser.JSQLParserException;
//import net.sf.jsqlparser.parser.CCJSqlParserUtil;
//import net.sf.jsqlparser.statement.select.PlainSelect;
//import net.sf.jsqlparser.statement.select.Select;
//import org.apache.ibatis.executor.statement.StatementHandler;
//import org.apache.ibatis.mapping.BoundSql;
//import org.apache.ibatis.mapping.MappedStatement;
//import org.apache.ibatis.mapping.ParameterMap;
//import org.apache.ibatis.mapping.SqlCommandType;
//import org.apache.ibatis.plugin.*;
//import org.apache.ibatis.reflection.MetaObject;
//import org.apache.ibatis.reflection.SystemMetaObject;
//import org.apache.ibatis.session.ResultHandler;
//import org.apache.ibatis.session.RowBounds;
//import org.springframework.stereotype.Component;
//
//import java.lang.reflect.Method;
//import java.sql.Connection;
//import java.util.*;
//import java.util.stream.Collectors;
//
//import org.apache.ibatis.mapping.*;
//
//@Component
//@Intercepts({
//        @Signature(
//                type = StatementHandler.class,
//                method = "prepare",
//                args = {Connection.class, Integer.class}
//        )
//})
//public class DataPermissionInterceptor implements Interceptor {
//
//    // 2. 提供 setter 方法，让 MyBatis 配置类手动注入
//    // 移除所有 @Autowired/@Resource 注入
//    private IZxtkWarnUsersService getPermissionService() {
//        // 第一次需要时才从上下文获取（此时 sqlSessionFactory 已创建完成）
//        return SpringContextHolder.getBean(IZxtkWarnUsersService.class);
//    }
//
//    @Override
//    public Object intercept(Invocation invocation) throws Throwable {
//        StatementHandler statementHandler = (StatementHandler) invocation.getTarget();
//        MetaObject metaObject = SystemMetaObject.forObject(statementHandler);
//        MappedStatement mappedStatement = (MappedStatement) metaObject.getValue("delegate.mappedStatement");
//        SqlCommandType sqlCommandType = mappedStatement.getSqlCommandType();
//        // 1. 只处理 SELECT 语句
//        if (sqlCommandType != SqlCommandType.SELECT) {
//            return invocation.proceed();
//        }
//        // 2. 获取 PageHelper 处理后的 BoundSql（含 LIMIT ? OFFSET ?）
//        BoundSql boundSql = statementHandler.getBoundSql();
//        Object parameterObject = boundSql.getParameterObject(); // 含分页参数（First_PageHelper/Second_PageHelper）
//        String originalSql = boundSql.getSql(); // 此时 SQL 已被 PageHelper 添加 LIMIT，例如：SELECT ... FROM table LIMIT ? OFFSET ?
//
//        // 3. 检查是否需要权限过滤
//        boolean needFilter = checkDataPermissionAnnotation(mappedStatement, parameterObject);
//        if (!needFilter) {
//            return invocation.proceed();
//        }
//
//        // 4. 获取当前用户权限
//        String filterUserId = null;
//        if (parameterObject instanceof Map) {
//            Map<?, ?> paramMap = (Map<?, ?>) parameterObject;
//            Object filterUserIdObj = paramMap.get("filterUserId");
//            if (filterUserIdObj instanceof String) {
//                filterUserId = (String) filterUserIdObj;
//            }
//        }
////        if (currentUserId == null || currentUserId.trim().isEmpty()) {
////            return invocation.proceed();
////        }
//// 6. 获取当前登录用户 ID（从 ThreadLocal 上下文）
//        List<String> authorizedCollegeIds = getPermissionService().getAuthorizedCollegeIds(filterUserId);
//
//        // 无权限：返回无参数空结果 SQL
//        if (authorizedCollegeIds.isEmpty()) {
//            metaObject.setValue("delegate.boundSql.sql", "SELECT * FROM zxtk_attendance_user_warning WHERE 1=0");
//            metaObject.setValue("delegate.boundSql.parameterObject", null); // 清空参数，避免绑定
//            return invocation.proceed();
//        }
//
//        // 5. 核心：在含 LIMIT 的 SQL 基础上添加权限条件（保留 LIMIT）
//        // 有权限：在分页 SQL 基础上添加权限条件
//        String filteredSql = addDataPermissionCondition(originalSql, authorizedCollegeIds, mappedStatement, parameterObject);
//        metaObject.setValue("delegate.boundSql.sql", filteredSql);
//        return invocation.proceed();
//    }
//
//    /**
//     * 检查Mapper方法是否标记了@DataPermission注解
//     */
//    /**
//     * 检查 Mapper 方法是否标记 @DataPermission 注解（MyBatis 3.5.13 适配）
//     */
//    private boolean checkDataPermissionAnnotation(MappedStatement mappedStatement, Object parameterObject) {
//        try {
//            // 解析 Mapper 类名和方法名
//            String mapperId = mappedStatement.getId(); // 格式：com.xxx.mapper.XxxMapper.methodName
//            String mapperClass = mapperId.substring(0, mapperId.lastIndexOf("."));
//            String methodName = mapperId.substring(mapperId.lastIndexOf(".") + 1);
//            Class<?> mapperClazz = Class.forName(mapperClass);
//
//            // 获取方法参数类型列表（适配 MyBatis 3.5.13 参数解析）
//            Class<?>[] paramTypes = getMethodParamTypes(mappedStatement, parameterObject);
//
//            // 精准匹配方法（方法名 + 参数类型）
//            Method targetMethod = mapperClazz.getMethod(methodName, paramTypes);
//
//            // 检查是否有 @DataPermission 注解
//            return targetMethod.isAnnotationPresent(DataPermission.class);
//        } catch (Exception e) {
//            // 反射失败（如方法不存在、参数不匹配）视为不需要过滤
//            return false;
//        }
//    }
//
//    /**
//     * 获取 Mapper 方法的参数类型列表（MyBatis 3.5.13 适配版）
//     */
//    private Class<?>[] getMethodParamTypes(MappedStatement mappedStatement, Object parameterObject) {
//        List<Class<?>> paramTypes = new ArrayList<>();
//
//        // 1. 处理无参数场景
//        if (parameterObject == null) {
//            return paramTypes.toArray(new Class[0]);
//        }
//
//        // 2. 获取 BoundSql（传入参数，MyBatis 3.5.13 必须）
//        BoundSql boundSql = mappedStatement.getBoundSql(parameterObject);
//        ParameterMap parameterMap = mappedStatement.getParameterMap();
//
//        // 3. 处理多参数场景（MyBatis 会封装为 Map 或 ParamMap）
//        if (parameterObject instanceof Map || parameterObject.getClass().getName().contains("ParamMap")) {
//            // 遍历 ParameterMap 中的参数，获取每个参数的 Java 类型
//            for (ParameterMapping parameter : parameterMap.getParameterMappings()) {
//                // 排除 MyBatis 内置参数（RowBounds、ResultHandler）
//                if (parameter.getJavaType() != RowBounds.class && parameter.getJavaType() != ResultHandler.class) {
//                    paramTypes.add(parameter.getJavaType());
//                }
//            }
//        }
//        // 4. 处理单个参数场景（实体类、基本类型包装类、String 等）
//        else {
//            // 排除 MyBatis 内置参数类型
//            if (parameterObject.getClass() != RowBounds.class && parameterObject.getClass() != ResultHandler.class) {
//                paramTypes.add(parameterObject.getClass());
//            }
//        }
//
//        // 5. 兜底方案：遍历 Mapper 接口方法匹配（应对特殊场景）
//        if (paramTypes.isEmpty()) {
//            try {
//                String mapperClass = mappedStatement.getId().substring(0, mappedStatement.getId().lastIndexOf("."));
//                String methodName = mappedStatement.getId().substring(mappedStatement.getId().lastIndexOf(".") + 1);
//                Class<?> clazz = Class.forName(mapperClass);
//
//                // 遍历所有方法，通过方法名匹配
//                for (Method method : clazz.getDeclaredMethods()) {
//                    if (method.getName().equals(methodName)) {
//                        paramTypes.addAll(Arrays.asList(method.getParameterTypes()));
//                        break;
//                    }
//                }
//            } catch (Exception e) {
//                e.printStackTrace();
//            }
//        }
//        return paramTypes.toArray(new Class[0]);
//    }
//
//    /**
//     * 为SQL添加部门权限过滤条件（college_id IN (...)）
//     */
//    /**
//     * 为 SQL 添加数据权限条件（college_id IN (...)）
//     */
//    /**
//     * 修复：在含 LIMIT 的 SQL 中添加 WHERE 条件，保留分页子句
//     */
//    private String addDataPermissionCondition(String originalSql, List<String> collegeIds, MappedStatement ms, Object parameterObject) throws JSQLParserException, ClassNotFoundException, NoSuchMethodException {
//        DataPermission annotation = getAnnotation(ms, parameterObject);
//        String filterColumn = annotation.column();
//
//        // 构建权限条件（直接拼接常量，不新增参数）
//        String inCondition = filterColumn + " IN (" +
//                collegeIds.stream()
//                        .map(id -> "'" + id.replace("'", "''") + "'")
//                        .collect(Collectors.joining(",")) +
//                ")";
//        // 解析 SQL（包含 PageHelper 添加的 LIMIT 子句）
//        Select select = (Select) CCJSqlParserUtil.parse(originalSql);
//        PlainSelect plainSelect = (PlainSelect) select.getSelectBody();
//
//        // 合并 WHERE 条件
//        if (plainSelect.getWhere() == null) {
//            // 原始 SQL 无 WHERE（PageHelper 处理后为：SELECT ... LIMIT ? OFFSET ?）
//            plainSelect.setWhere(CCJSqlParserUtil.parseCondExpression(inCondition));
//        } else {
//            // 原始 SQL 有 WHERE（PageHelper 处理后为：SELECT ... WHERE ... LIMIT ? OFFSET ?）
//            String newWhere = plainSelect.getWhere().toString() + " AND " + inCondition;
//            plainSelect.setWhere(CCJSqlParserUtil.parseCondExpression(newWhere));
//        }
//
//        // 关键：保留 PageHelper 添加的 LIMIT 子句（JSqlParser 自动保留 plainSelect 的 limit 属性）
//        return select.toString();
//    }
//
//    /**
//     * 获取Mapper方法上的@DataPermission注解
//     */
//    /**
//     * 获取 Mapper 方法上的 @DataPermission 注解
//     */
//    private DataPermission getAnnotation(MappedStatement ms, Object parameterObject) throws ClassNotFoundException, NoSuchMethodException {
//        String mapperId = ms.getId();
//        String mapperClass = mapperId.substring(0, mapperId.lastIndexOf("."));
//        String methodName = mapperId.substring(mapperId.lastIndexOf(".") + 1);
//        Class<?> clazz = Class.forName(mapperClass);
//        // 获取参数类型列表，精准匹配方法
//        Class<?>[] paramTypes = getMethodParamTypes(ms, parameterObject);
//        Method method = clazz.getMethod(methodName, paramTypes);
//        return method.getAnnotation(DataPermission.class);
//    }
//
//    @Override
//    public Object plugin(Object target) {
//        // 只对StatementHandler进行代理
//        if (target instanceof StatementHandler) {
//            return Plugin.wrap(target, this);
//        }
//        return target;
//    }
//
//    @Override
//    public void setProperties(Properties properties) {
//        // 可通过配置文件传递参数（如默认过滤字段）
//    }
//}
