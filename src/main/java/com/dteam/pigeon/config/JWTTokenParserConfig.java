package com.dteam.pigeon.config;

import com.dteam.pigeon.model.pojo.security.User;
import java.util.Set;
import javax.servlet.http.HttpServletRequest;
import org.keycloak.KeycloakPrincipal;
import org.keycloak.adapters.springsecurity.token.KeycloakAuthenticationToken;
import org.keycloak.representations.AccessToken;
import org.keycloak.representations.AccessToken.Access;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Scope;
import org.springframework.context.annotation.ScopedProxyMode;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

@Configuration
public class JWTTokenParserConfig {

    @Value("${keycloak.resource}")
    private String resourceName;

    @Bean
    @Scope(scopeName = WebApplicationContext.SCOPE_REQUEST, proxyMode = ScopedProxyMode.TARGET_CLASS)
    public User getKeycloakUser() {

        try {
            HttpServletRequest request = ((ServletRequestAttributes) RequestContextHolder.currentRequestAttributes()).getRequest();
            KeycloakAuthenticationToken authToken = ((KeycloakAuthenticationToken) request.getUserPrincipal());

            KeycloakPrincipal principal = (KeycloakPrincipal) authToken.getPrincipal();

            if (principal == null) {
                // FIXME should throw an exception instead
                User user = new User();
                user.setUsername("anonymous");
                return user;
            }

            AccessToken token = principal.getKeycloakSecurityContext().getToken();

            String username = token.getPreferredUsername();
            String email = token.getEmail();
            String lastName = token.getFamilyName();
            String firstName = token.getGivenName();
            String realmName = token.getIssuer();

            Access resourceAccess = token.getRealmAccess();
            Set<String> roles = resourceAccess.getRoles();

            User user = new User();
            user.setUsername(username);
            user.setFirstName(firstName);
            user.setLastName(lastName);
            user.setEmail(email);
            user.setRealmName(realmName);
            user.setRealmRoles(roles);
            return user;
        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

}
