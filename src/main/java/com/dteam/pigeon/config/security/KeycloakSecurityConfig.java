package com.dteam.pigeon.config.security;

import com.dteam.pigeon.enums.SecurityRole;
import org.keycloak.adapters.KeycloakConfigResolver;
import org.keycloak.adapters.springboot.KeycloakSpringBootConfigResolver;
import org.keycloak.adapters.springsecurity.authentication.KeycloakAuthenticationProvider;
import org.keycloak.adapters.springsecurity.config.KeycloakWebSecurityConfigurerAdapter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.method.configuration.EnableGlobalMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.core.authority.mapping.SimpleAuthorityMapper;
import org.springframework.security.web.authentication.session.NullAuthenticatedSessionStrategy;
import org.springframework.security.web.authentication.session.SessionAuthenticationStrategy;

@Configuration
@EnableWebSecurity
@EnableGlobalMethodSecurity(jsr250Enabled = true)
public class KeycloakSecurityConfig extends KeycloakWebSecurityConfigurerAdapter {

    @Override
    protected void configure(HttpSecurity http) throws Exception {
        super.configure(http);
        http.authorizeRequests()
                .antMatchers(HttpMethod.POST, "/deliveries/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.DELETE, "/deliveries/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.POST, "/reviews/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.DELETE, "/reviews/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.POST, "/profile/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.DELETE, "/profile/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.POST, "/takeRequest/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.DELETE, "/takeRequest/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.POST, "/images/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.DELETE, "/images/*").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.GET, "/settings").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .antMatchers(HttpMethod.POST, "/settings").hasAnyRole(SecurityRole.USER.getName(), SecurityRole.DELIVERER.getName())
                .anyRequest()
                .permitAll();
        http.csrf().disable();
    }

    @Autowired
    public void configureGlobal(AuthenticationManagerBuilder auth) throws Exception {
        KeycloakAuthenticationProvider keycloakAuthenticationProvider = keycloakAuthenticationProvider();
        keycloakAuthenticationProvider.setGrantedAuthoritiesMapper(new SimpleAuthorityMapper());
        auth.authenticationProvider(keycloakAuthenticationProvider);
    }

    @Bean
    @Override
    protected SessionAuthenticationStrategy sessionAuthenticationStrategy() {
        return new NullAuthenticatedSessionStrategy();
    }

    @Bean
    public KeycloakConfigResolver KeycloakConfigResolver() {
        return new KeycloakSpringBootConfigResolver();
    }

}