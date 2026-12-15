package com.sac.servlet;

import com.sac.model.Usuario;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {
        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        String uri = req.getRequestURI();

        // Rutas públicas dentro de /views
        if (uri.contains("index") || uri.contains("seguimiento")
                || uri.contains("encuesta") || uri.contains("registrar_solicitud")) {
            chain.doFilter(request, response);
            return;
        }

        if (usuario == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Control por rol para rutas de admin
        if (uri.contains("dashboard_admin") && !"ADMIN".equals(usuario.getRol())) {
            resp.sendRedirect(req.getContextPath() + "/views/personal.jsp");
            return;
        }

        chain.doFilter(request, response);
    }
}
