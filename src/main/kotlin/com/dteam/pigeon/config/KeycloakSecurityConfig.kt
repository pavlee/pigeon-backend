package com.dteam.pigeon.config.security

import com.dteam.pigeon.enums.SecurityRole
import org.keycloak.adapters.KeycloakConfigResolver
import org.keycloak.adapters.springboot.KeycloakSpringBootConfigResolver
import org.keycloak.adapters.springsecurity.config.KeycloakWebSecurityConfigurerAdapter
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.context.annotation.Bean
import org.springframework.context.annotation.Configuration
import org.springframework.http.HttpMethod
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder
import org.springframework.security.config.annotation.method.configuration.EnableGlobalMethodSecurity
import org.springframework.security.config.annotation.web.builders.HttpSecurity
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity
import org.springframework.security.core.authority.mapping.SimpleAuthorityMapper
import org.springframework.security.web.authentication.session.NullAuthenticatedSessionStrategy
import org.springframework.security.web.authentication.session.SessionAuthenticationStrategy
import kotlin.jvm.Throws

@Configuration
@EnableWebSecurity
@EnableGlobalMethodSecurity(jsr250Enabled = true)
open class KeycloakSecurityConfig : KeycloakWebSecurityConfigurerAdapter() {
    @Throws(Exception::class)
    override fun configure(http: HttpSecurity) {
        super.configure(http)
        http.authorizeRequests()
                .antMatchers(HttpMethod.POST, "/deliveries/*").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .antMatchers(HttpMethod.DELETE, "/deliveries/*").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .antMatchers(HttpMethod.POST, "/reviews/*").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .antMatchers(HttpMethod.DELETE, "/reviews/*").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .antMatchers(HttpMethod.POST, "/images/*").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .antMatchers(HttpMethod.DELETE, "/images/*").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .antMatchers(HttpMethod.GET, "/settings").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .antMatchers(HttpMethod.POST, "/settings").hasAnyRole(SecurityRole.USER.name, SecurityRole.DELIVERER.name)
                .anyRequest()
                .permitAll()
        http.csrf().disable()
    }

    @Autowired
    @Throws(Exception::class)
    fun configureGlobal(auth: AuthenticationManagerBuilder) {
        val keycloakAuthenticationProvider = keycloakAuthenticationProvider()
        keycloakAuthenticationProvider.setGrantedAuthoritiesMapper(SimpleAuthorityMapper())
        auth.authenticationProvider(keycloakAuthenticationProvider)
    }

    @Bean
    override fun sessionAuthenticationStrategy(): SessionAuthenticationStrategy {
        return NullAuthenticatedSessionStrategy()
    }

    @Bean
    open fun KeycloakConfigResolver(): KeycloakConfigResolver {
        return KeycloakSpringBootConfigResolver()
    }
}