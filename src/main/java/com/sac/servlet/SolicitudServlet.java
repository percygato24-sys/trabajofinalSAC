package com.sac.servlet;

import com.sac.dao.SolicitudDAO;
import com.sac.dao.UsuarioDAO;
import com.sac.model.Solicitud;
import com.sac.model.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class SolicitudServlet extends HttpServlet {

    private final SolicitudDAO solicitudDAO = new SolicitudDAO();
    private final UsuarioDAO   usuarioDAO   = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getPathInfo();
        if (path == null) path = "/";

        switch (path) {
            case "/listar":
                listarTodas(req, resp);
                break;
            case "/detalle":
                verDetalle(req, resp);
                break;
            case "/mis":
                listarMias(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getPathInfo();
        if (path == null) path = "/";

        switch (path) {
            case "/registrar":
                registrar(req, resp);
                break;
            case "/cambiarEstado":
                cambiarEstado(req, resp);
                break;
            case "/derivar":
                derivar(req, resp);
                break;
        }
    }

    // ---- Registrar nueva solicitud ----
    private void registrar(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {

        req.setCharacterEncoding("UTF-8");

        Solicitud s = new Solicitud();
        s.setTipo(req.getParameter("tipo"));
        s.setAsunto(req.getParameter("asunto"));
        s.setDescripcion(req.getParameter("descripcion"));
        s.setCiudadanoNombre(req.getParameter("ciudadanoNombre"));
        s.setCiudadanoDni(req.getParameter("ciudadanoDni"));
        s.setCiudadanoCorreo(req.getParameter("ciudadanoCorreo"));
        s.setCiudadanoTelefono(req.getParameter("ciudadanoTelefono"));

        try {
            String codigo = solicitudDAO.registrar(s);
            resp.sendRedirect(req.getContextPath()
                + "/seguimiento/buscar?codigo=" + codigo + "&nuevo=true");
        } catch (Exception e) {
            req.setAttribute("error", "No se pudo registrar: " + e.getMessage());
            req.getRequestDispatcher("/views/registrar_solicitud.jsp").forward(req, resp);
        }
    }

    // ---- Cambiar estado (PERSONAL / ADMIN) ----
    private void cambiarEstado(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        Usuario usr = (session != null) ? (Usuario) session.getAttribute("usuario") : null;
        if (usr == null) { resp.sendRedirect(req.getContextPath() + "/login.jsp"); return; }

        String id          = req.getParameter("id");
        String nuevoEstado = req.getParameter("estado");
        String observacion = req.getParameter("observacion");

        solicitudDAO.cambiarEstado(id, nuevoEstado, observacion, usr.getId());

        String retorno = "ADMIN".equals(usr.getRol())
            ? "/views/dashboard_admin.jsp"
            : "/views/personal.jsp";
        resp.sendRedirect(req.getContextPath() + retorno + "?msg=EstadoActualizado");
    }

    // ---- Derivar solicitud ----
    private void derivar(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        Usuario usr = (session != null) ? (Usuario) session.getAttribute("usuario") : null;
        if (usr == null) { resp.sendRedirect(req.getContextPath() + "/login.jsp"); return; }

        String id           = req.getParameter("id");
        String area         = req.getParameter("area");
        String personalId   = req.getParameter("personalId");
        String observacion  = req.getParameter("observacion");

        String personalNombre = "";
        if (personalId != null && !personalId.isEmpty()) {
            Usuario p = usuarioDAO.buscarPorId(personalId);
            if (p != null) personalNombre = p.getNombreCompleto();
        }

        solicitudDAO.derivar(id, area, personalId, personalNombre, observacion, usr.getId());
        resp.sendRedirect(req.getContextPath() + "/views/dashboard_admin.jsp?msg=Derivado");
    }

    // ---- Listar todas (ADMIN) ----
    private void listarTodas(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        Usuario usr = (session != null) ? (Usuario) session.getAttribute("usuario") : null;
        if (usr == null || !"ADMIN".equals(usr.getRol())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp"); return;
        }

        List<Solicitud> lista = solicitudDAO.listarTodas();
        req.setAttribute("solicitudes", lista);
        req.getRequestDispatcher("/views/dashboard_admin.jsp").forward(req, resp);
    }

    // ---- Listar asignadas al personal logueado ----
    private void listarMias(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        Usuario usr = (session != null) ? (Usuario) session.getAttribute("usuario") : null;
        if (usr == null) { resp.sendRedirect(req.getContextPath() + "/login.jsp"); return; }

        List<Solicitud> lista = solicitudDAO.listarPorPersonal(usr.getId());
        req.setAttribute("solicitudes", lista);
        req.getRequestDispatcher("/views/personal.jsp").forward(req, resp);
    }

    // ---- Ver detalle ----
    private void verDetalle(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String id = req.getParameter("id");
        Solicitud s = solicitudDAO.buscarPorId(id);
        List<Usuario> personal = usuarioDAO.listarPersonal();

        req.setAttribute("solicitud", s);
        req.setAttribute("listaPersonal", personal);
        req.getRequestDispatcher("/views/detalle_solicitud.jsp").forward(req, resp);
    }
}
