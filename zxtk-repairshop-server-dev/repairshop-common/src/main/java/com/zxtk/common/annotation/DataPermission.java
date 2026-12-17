package com.zxtk.common.annotation;
import java.lang.annotation.*;
@Target({ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface DataPermission {
    // 可指定过滤的字段名（默认是filter_user_id）
    String column() default "filter_user_id";
}
