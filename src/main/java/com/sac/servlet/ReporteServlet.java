package com.sac.servlet;

import com.sac.dao.EncuestaDAO;
import com.sac.dao.SolicitudDAO;
import com.sac.model.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

public class ReporteServlet extends HttpServlet {

    private final SolicitudDAO solicitudDAO = new SolicitudDAO();
    private final EncuestaDAO  encuestaDAO  = new EncuestaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        Usuario usr = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        if (usr == null || !"ADMIN".equals(usr.getRol())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Conteos
        req.setAttribute("total",        solicitudDAO.contarTotal());
        req.setAttribute("pendientes",   solicitudDAO.contarPorEstado("PENDIENTE"));
        req.setAttribute("enProceso",    solicitudDAO.contarPorEstado("EN_PROCESO"));
        req.setAttribute("derivadas",    solicitudDAO.contarPorEstado("DERIVADO"));
        req.setAttribute("resueltas",    solicitudDAO.contarPorEstado("RESUELTO"));
        req.setAttribute("cerradas",     solicitudDAO.contarPorEstado("CERRADO"));

        // Tiempos y satisfacción
        double tiempoPromedio = solicitudDAO.tiempoPromedioResolucion();
        double satisfaccion   = encuestaDAO.promedioGeneral();

        req.setAttribute("tiempoPromedio", String.format("%.1f", tiempoPromedio));
        req.setAttribute("satisfaccion",   String.format("%.2f", satisfaccion));

        req.getRequestDispatcher("/views/reporte.jsp").forward(req, resp);
    }
}
