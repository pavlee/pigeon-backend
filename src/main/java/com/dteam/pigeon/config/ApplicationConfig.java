package com.dteam.pigeon.config;

import com.dteam.pigeon.controller.exception.RestResponseEntityExceptionHandler;
import com.dteam.pigeon.model.pojo.security.User;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.hibernate5.Hibernate5Module;
import org.keycloak.KeycloakPrincipal;
import org.keycloak.adapters.springsecurity.token.KeycloakAuthenticationToken;
import org.keycloak.representations.AccessToken;
import org.keycloak.representations.AccessToken.Access;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.context.annotation.Scope;
import org.springframework.context.annotation.ScopedProxyMode;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;
import java.util.Set;

@Configuration
public class ApplicationConfig {


//    @Bean
//    public ObjectMapper includeTransientObjectMapper() {
//        Hibernate5Module hibernate5Module = new Hibernate5Module();
//        hibernate5Module.disable(Hibernate5Module.Feature.USE_TRANSIENT_ANNOTATION);
//        ObjectMapper mapper = new ObjectMapper();
//        mapper.registerModule(hibernate5Module);
//        return mapper;
//    }

}
