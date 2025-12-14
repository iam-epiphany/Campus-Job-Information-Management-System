package cn.jia.config;

import com.github.pagehelper.Dialect;
import com.github.pagehelper.PageHelper;
import org.apache.ibatis.plugin.Interceptor;
import org.mybatis.spring.SqlSessionFactoryBean;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.support.PropertySourcesPlaceholderConfigurer;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.jdbc.datasource.DataSourceTransactionManager;
import org.springframework.transaction.annotation.EnableTransactionManagement;
import tk.mybatis.spring.annotation.MapperScan;

import javax.sql.DataSource;
import java.util.Properties;


/**
 * 数据库和事务管理的配置类。
 * 用于配置数据源、事务管理器以及MyBatis的相关设置。
 */
@Configuration
@EnableTransactionManagement(proxyTargetClass = true) //启动事务管理器
@MapperScan(basePackages = "cn.jia.mapper",sqlSessionFactoryRef = "sqlSessionFactory")
public class DaoConfig {
    @Autowired
    private DataSource dataSource; // 自动注入数据源

    /**
     * 配置属性占位符解析器。
     * @return 返回一个PropertySourcesPlaceholderConfigurer实例。
     */
    @Bean
    public static PropertySourcesPlaceholderConfigurer
                          propertySourcesPlaceholderConfigurer() {
        return new PropertySourcesPlaceholderConfigurer();
    }

    /**
     * 配置SQLSessionFactory。
     * @return 返回一个配置好的SqlSessionFactoryBean实例。
     */
    @Bean(name = "sqlSessionFactory")
    public SqlSessionFactoryBean sqlSessionFactoryBean(){
        SqlSessionFactoryBean sessionFactoryBean = new SqlSessionFactoryBean();
        sessionFactoryBean.setDataSource(dataSource); // 设置数据源
        Resource resource = new ClassPathResource("mappers/mybatisConfig.xml"); // 设置配置文件位置
        sessionFactoryBean.setConfigLocation(resource);

        // 配置PageHelper分页插件
        PageHelper pageHelper = new PageHelper();
        Properties properties = new Properties();
        properties.setProperty("dialect", Dialect.mysql.toString());
        pageHelper.setProperties(properties);

        // 设置拦截器插件
        Interceptor[] plugins =  new Interceptor[]{pageHelper};
        sessionFactoryBean.setPlugins(plugins);

        return  sessionFactoryBean;
    }

    /**
     * 配置事务管理器。
     * @return 返回一个配置好的DataSourceTransactionManager实例。
     */
    @Bean(name = "transactionManager")
    public DataSourceTransactionManager dataSourceTransactionManager(){
        DataSourceTransactionManager dataSourceTransactionManager =
                new DataSourceTransactionManager();
        dataSourceTransactionManager.setDataSource(dataSource); // 设置数据源
        dataSourceTransactionManager.setRollbackOnCommitFailure(true); // 设置事务回滚策略
        return dataSourceTransactionManager;
    }
}

