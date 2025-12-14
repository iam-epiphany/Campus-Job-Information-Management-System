package cn.jia.config;

import cn.jia.realm.AuthRealm;
import cn.jia.realm.CredentialMatcher;
import org.apache.shiro.cache.MemoryConstrainedCacheManager;
import org.apache.shiro.codec.Base64;
import org.apache.shiro.mgt.DefaultSecurityManager;
import org.apache.shiro.mgt.SecurityManager;
import org.apache.shiro.spring.security.interceptor.AuthorizationAttributeSourceAdvisor;
import org.apache.shiro.spring.web.ShiroFilterFactoryBean;
import org.apache.shiro.web.filter.authc.FormAuthenticationFilter;
import org.apache.shiro.web.mgt.CookieRememberMeManager;
import org.apache.shiro.web.mgt.DefaultWebSecurityManager;
import org.apache.shiro.web.servlet.SimpleCookie;
import org.springframework.aop.framework.autoproxy.DefaultAdvisorAutoProxyCreator;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.LinkedHashMap;
/**
 * Shiro配置类，用于配置Shiro的各个组件。
 */
@Configuration
public class ShiroConfig {

    /**
     * 配置ShiroFilterFactoryBean，定义拦截器链和登录、成功、未授权等URL。
     *
     * @param securityManager 安全管理器
     * @return 返回配置好的ShiroFilterFactoryBean实例
     */
    @Bean
    public ShiroFilterFactoryBean shiroFilterFactoryBean(SecurityManager securityManager) {
        ShiroFilterFactoryBean shiroFilterFactoryBean = new ShiroFilterFactoryBean();
        shiroFilterFactoryBean.setSecurityManager(securityManager);
        // 设置登录、成功、未授权URL
        shiroFilterFactoryBean.setLoginUrl("/login1");
        shiroFilterFactoryBean.setSuccessUrl("/index1");
        shiroFilterFactoryBean.setUnauthorizedUrl("/error1");
        // 设置拦截器链
        LinkedHashMap<String, String> map = new LinkedHashMap<>();
        // 定义哪些URL需要匿名访问
        map.put("/static/**", "anon");
        map.put("/login/getVerify", "anon");
        map.put("/login1", "anon");
        map.put("/","anon");
        map.put("/loginCheck", "anon");
        map.put("/register", "anon");
        map.put("/registerCheck", "anon");
        map.put("/checkAnswer", "anon");
        map.put("/changePassword", "anon");
        map.put("/position/**", "anon");
        map.put("/school/**", "anon");
        map.put("/index1/**", "anon");
        // 定义需要认证才能访问的URL
        map.put("/admin/**", "authc");
        map.put("/**", "user");
        shiroFilterFactoryBean.setFilterChainDefinitionMap(map);
        return shiroFilterFactoryBean;
    }

    /**
     * 配置安全管理器，设置认证领域和记住我管理器。
     *
     * @param authRealm 认证领域
     * @param cookieRememberMeManager 记住我管理器
     * @return 返回配置好的DefaultWebSecurityManager实例
     */
    @Bean(name = "securityManager")
    public SecurityManager securityManager(AuthRealm authRealm,CookieRememberMeManager cookieRememberMeManager) {
        DefaultSecurityManager defaultSecurityManager = new DefaultWebSecurityManager();
        defaultSecurityManager.setRealm(authRealm);
        defaultSecurityManager.setRememberMeManager(cookieRememberMeManager);
        return defaultSecurityManager;
    }

    /**
     * 配置认证领域，设置缓存管理和凭证匹配器。
     *
     * @param credentialMatcher 凭证匹配器
     * @return 返回配置好的AuthRealm实例
     */
    @Bean(name = "authRealm")
    public AuthRealm authRealm(CredentialMatcher credentialMatcher) {
        AuthRealm authRealm = new AuthRealm();
        authRealm.setCacheManager(new MemoryConstrainedCacheManager());
        authRealm.setCredentialsMatcher(credentialMatcher);
        return authRealm;
    }

    /**
     * 配置凭证匹配器。
     *
     * @return 返回CredentialMatcher实例
     */
    @Bean(name = "credentialsMatcher")
    public CredentialMatcher credentialsMatcher() {
        return new CredentialMatcher();
    }

    /**
     * 配置授权属性源顾问，将SecurityManager绑定到Spring AOP。
     *
     * @param securityManager 安全管理器
     * @return 返回配置好的AuthorizationAttributeSourceAdvisor实例
     */
    @Bean
    public AuthorizationAttributeSourceAdvisor
    authorizationAttributeSourceAdvisor(SecurityManager securityManager) {
        AuthorizationAttributeSourceAdvisor sourceAdvisor = new AuthorizationAttributeSourceAdvisor();
        sourceAdvisor.setSecurityManager(securityManager);
        return sourceAdvisor;
    }

    /**
     * 配置自动代理创建器，启用CGLIB代理。
     *
     * @return 返回配置好的DefaultAdvisorAutoProxyCreator实例
     */
    @Bean
    public DefaultAdvisorAutoProxyCreator defaultAdvisorAutoProxyCreator() {
        DefaultAdvisorAutoProxyCreator creator = new DefaultAdvisorAutoProxyCreator();
        creator.setProxyTargetClass(true);
        return creator;
    }

    /**
     * 配置简单的Cookie对象，用于记住我功能。
     *
     * @return 返回配置好的SimpleCookie实例
     */
    @Bean(name =  "simpleCookie")
    public SimpleCookie simpleCookie() {
        SimpleCookie simpleCookie = new SimpleCookie();
        simpleCookie.setHttpOnly(true);
        simpleCookie.setName("helloWorld");
        simpleCookie.setMaxAge(2592000); // 设置Cookie最大存活时间（30天）
        return simpleCookie;
    }

    /**
     * 配置记住我管理器，设置Cookie参数和加密密钥。
     *
     * @param simpleCookie 简单Cookie
     * @return 返回配置好的CookieRememberMeManager实例
     */
    @Bean(name = "cookieRememberMeManager")
    public CookieRememberMeManager cookieRememberMeManager(SimpleCookie simpleCookie){
        CookieRememberMeManager manager = new CookieRememberMeManager();
        manager.setCookie(simpleCookie);
        manager.setCipherKey(Base64.decode("4AvVhmFLUs0KTA3Kprsdag=="));
        return manager;
    }

    /**
     * 配置表单认证过滤器，设置记住我参数。
     *
     * @return 返回配置好的FormAuthenticationFilter实例
     */
    @Bean
    public FormAuthenticationFilter  formAuthenticationFilter(){
        FormAuthenticationFilter formAuthenticationFilter = new FormAuthenticationFilter();
        formAuthenticationFilter.setRememberMeParam("rememberMe");
        return  formAuthenticationFilter;
    }


}
