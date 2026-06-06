package com.hms.security;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.Collection;

@Component
public class CustomAuthenticationSuccessHandler
        implements AuthenticationSuccessHandler {

    @Override
    public void onAuthenticationSuccess(
            HttpServletRequest request,
            HttpServletResponse response,
            Authentication authentication)
            throws IOException, ServletException {

        Collection<? extends GrantedAuthority> authorities =
                authentication.getAuthorities();

        String redirectUrl = "/login";

        for (GrantedAuthority authority : authorities) {

            String role = authority.getAuthority();

            if ("ROLE_ADMIN".equals(role)) {
                redirectUrl = "/admin/dashboard";
                break;
            }

            if ("ROLE_DOCTOR".equals(role)) {
                redirectUrl = "/doctor/dashboard";
                break;
            }

            if ("ROLE_PATIENT".equals(role)) {
                redirectUrl = "/patient/dashboard";
                break;
            }

            if ("ROLE_RECEPTIONIST".equals(role)) {
                redirectUrl = "/receptionist/dashboard";
                break;
            }
        }

        response.sendRedirect(redirectUrl);
    }
}