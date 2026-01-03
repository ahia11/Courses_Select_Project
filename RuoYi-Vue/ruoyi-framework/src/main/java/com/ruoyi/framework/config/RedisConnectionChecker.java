package com.ruoyi.framework.config;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;

/**
 * Redis连接检查器
 * 在应用启动时检查Redis连接状态
 * 
 * @author ruoyi
 */
@Component
@Order(1) // 设置执行顺序，数字越小越先执行
public class RedisConnectionChecker implements ApplicationRunner
{
    private static final Logger log = LoggerFactory.getLogger(RedisConnectionChecker.class);

    @Autowired(required = false)
    private RedisTemplate<Object, Object> redisTemplate;

    @Override
    public void run(ApplicationArguments args) throws Exception
    {
        log.info("========================================");
        log.info("开始检查Redis连接状态...");
        log.info("========================================");
        
        if (redisTemplate == null)
        {
            log.error("❌ RedisTemplate未注入，Redis功能将无法使用！");
            log.error("请检查Redis配置和依赖是否正确。");
            return;
        }

        try
        {
            // 测试Redis连接
            org.springframework.data.redis.connection.RedisConnection connection = null;
            try
            {
                connection = redisTemplate.getConnectionFactory().getConnection();
                String result = connection.ping();
                
                if ("PONG".equals(result))
                {
                    log.info("✅ Redis连接成功！");
                    log.info("Redis服务器: localhost:6379");
                    
                    // 测试写入和读取
                    String testKey = "ruoyi:startup:test";
                    String testValue = "test_" + System.currentTimeMillis();
                    redisTemplate.opsForValue().set(testKey, testValue, 10, java.util.concurrent.TimeUnit.SECONDS);
                    String readValue = (String) redisTemplate.opsForValue().get(testKey);
                    
                    if (testValue.equals(readValue))
                    {
                        log.info("✅ Redis读写测试成功！");
                        redisTemplate.delete(testKey);
                        log.info("Redis功能正常，验证码、缓存等功能可以使用");
                    }
                    else
                    {
                        log.warn("⚠️  Redis读写测试失败：写入值与读取值不匹配");
                    }
                }
                else
                {
                    log.error("❌ Redis连接异常：返回结果不是PONG，实际返回: {}", result);
                }
            }
            finally
            {
                if (connection != null)
                {
                    connection.close();
                }
            }
        }
        catch (Exception e)
        {
            log.error("❌ Redis连接失败！");
            log.error("错误信息: {}", e.getMessage());
            log.error("异常类型: {}", e.getClass().getName());
            log.error("========================================");
            log.error("⚠️  重要提示：");
            log.error("1. 请确认Redis服务已启动");
            log.error("2. 请检查application.yml中的Redis配置");
            log.error("3. 验证码、缓存等功能将无法正常使用");
            log.error("4. 可以使用以下命令检查Redis：");
            log.error("   redis-cli ping");
            log.error("========================================");
            
            // 打印堆栈信息（仅在debug模式下）
            if (log.isDebugEnabled())
            {
                e.printStackTrace();
            }
        }
        
        log.info("========================================");
    }
}

