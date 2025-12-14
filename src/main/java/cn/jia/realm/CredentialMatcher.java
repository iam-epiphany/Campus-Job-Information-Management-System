package cn.jia.realm;

import org.apache.shiro.authc.AuthenticationInfo;
import org.apache.shiro.authc.AuthenticationToken;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.authc.credential.SimpleCredentialsMatcher;
import org.apache.shiro.crypto.hash.Md5Hash;
import org.apache.shiro.crypto.hash.SimpleHash;
/**
 * CredentialMatcher类扩展自SimpleCredentialsMatcher，用于认证token和info是否匹配。
 */
public class CredentialMatcher extends SimpleCredentialsMatcher {

    /**
     * 检查提供的认证token和认证信息中的密码是否匹配。
     *
     * @param token 包含用户认证信息的token，例如用户名和密码。
     * @param info 从数据库或其它存储中获取的认证信息，包含用户名和加密后的密码。
     * @return 如果提供的密码和存储的密码匹配，则返回true；否则返回false。
     */
    @Override
    public boolean doCredentialsMatch(AuthenticationToken token, AuthenticationInfo info) {
        // 将token转换为UsernamePasswordToken类型，以便获取用户名和密码
        UsernamePasswordToken usernamePasswordToken = (UsernamePasswordToken) token;
        // 获取用户输入的密码，并将其转换为字符串形式
        String password = new String(usernamePasswordToken.getPassword());
        // 从info中获取数据库存储的加密密码
        String dbPassword = (String) info.getCredentials();
        // 使用MD5算法对用户输入的密码进行加密，不使用盐值
        Md5Hash simpleHash = new Md5Hash(password,"",1);

        // 打印比较结果，用于调试（应避免在生产环境中输出敏感信息）
        System.out.println("----"+this.equals(dbPassword,simpleHash.toString()));

        // 检查加密后的用户密码和数据库中存储的密码是否匹配
        return this.equals(simpleHash.toString(), dbPassword);
    }

}
