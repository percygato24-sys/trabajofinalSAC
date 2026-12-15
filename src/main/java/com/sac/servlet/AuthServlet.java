package com.sac.servlet;

import com.sac.dao.UsuarioDAO;
import com.sac.model.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    public void init() {
        // Crea admin por defecto al iniciar
        usuarioDAO.crearAdminSiNoExiste();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getPathInfo();

        if ("/login".equals(path)) {
            handleLogin(req, resp);
        } else if ("/logout".equals(path)) {
            handleLogout(req, resp);
        } else if ("/registro".equals(path)) {
            handleRegistro(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if ("/logout".equals(path)) {
            handleLogout(req, resp);
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        String correo   = req.getParameter("correo");
        String password = req.getParameter("password");

        Usuario usuario = usuarioDAO.login(correo, password);

        if (usuario == null) {
            req.setAttribute("error", "Correo o contraseña incorrectos.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("usuario", usuario);

        switch (usuario.getRol()) {
            case "ADMIN":
                resp.sendRedirect(req.getContextPath() + "/views/dashboard_admin.jsp");
                break;
            case "PERSONAL":
                resp.sendRedirect(req.getContextPath() + "/views/personal.jsp");
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
        }
    }

    private void handleLogout(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) session.invalidate();
        resp.sendRedirect(req.getContextPath() + "/index.jsp");
    }

    private void handleRegistro(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        Usuario u = new Usuario();
        u.setNombre(req.getParameter("nombre"));
        u.setApellido(req.getParameter("apellido"));
        u.setDni(req.getParameter("dni"));
        u.setCorreo(req.getParameter("correo"));
        u.setTelefono(req.getParameter("telefono"));
        u.setPassword(req.getParameter("password"));
        u.setRol("PERSONAL"); // solo admin registra personal

        try {
            usuarioDAO.registrar(u);
            resp.sendRedirect(req.getContextPath() + "/views/dashboard_admin.jsp?msg=PersonalCreado");
        } catch (Exception e) {
            req.setAttribute("error", "Error al registrar: " + e.getMessage());
            req.getRequestDispatcher("/views/dashboard_admin.jsp").forward(req, resp);
        }
    }
}
