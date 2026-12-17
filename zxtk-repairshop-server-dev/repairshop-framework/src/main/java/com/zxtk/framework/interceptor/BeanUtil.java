package com.zxtk.framework.interceptor;
import org.springframework.beans.BeansException;
import org.springframework.context.ApplicationContext;
import org.springframework.context.ApplicationContextAware;
import org.springframework.stereotype.Component;

@Component
public class BeanUtil implements ApplicationContextAware {
    private static ApplicationContext applicationContext;
    /**
     * 重写接口方法，保存Spring应用上下文
     */
    @Override
    public void setApplicationContext(ApplicationContext context) throws BeansException {
        if (applicationContext == null) {
            applicationContext = context;
        }
    }

    /**
     * 通过Bean名称获取对象
     * @param beanName Spring容器中Bean的名称
     * @return 对应的Bean实例
     * @throws BeansException 如果Bean不存在或获取失败时抛出
     */
    public static Object getBeanByName(String beanName) throws BeansException {
        if (applicationContext == null) {
            throw new IllegalStateException("Spring ApplicationContext 尚未初始化完成");
        }
        return applicationContext.getBean(beanName);
    }

    /**
     * 通过Bean名称和类型获取对象（带类型转换）
     * @param beanName Spring容器中Bean的名称
     * @param clazz 期望的Bean类型
     * @return 对应的Bean实例（已转换为指定类型）
     * @throws BeansException 如果Bean不存在、类型不匹配或获取失败时抛出
     */
    public static <T> T getBeanByName(String beanName, Class<T> clazz) throws BeansException {
        if (applicationContext == null) {
            throw new IllegalStateException("Spring ApplicationContext 尚未初始化完成");
        }
        return applicationContext.getBean(beanName, clazz);
    }
}
