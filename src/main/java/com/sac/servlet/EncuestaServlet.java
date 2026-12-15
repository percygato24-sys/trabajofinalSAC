package com.sac.servlet;

import com.sac.dao.EncuestaDAO;
import com.sac.dao.SolicitudDAO;
import com.sac.model.Encuesta;
import com.sac.model.Solicitud;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

public class EncuestaServlet extends HttpServlet {

    private final EncuestaDAO  encuestaDAO  = new EncuestaDAO();
    private final SolicitudDAO solicitudDAO = new SolicitudDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String codigo = req.getParameter("codigo");
        if (codigo == null || codigo.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        Solicitud s = solicitudDAO.buscarPorCodigo(codigo.trim().toUpperCase());
        if (s == null || s.isEncuestaCompletada()) {
            req.setAttribute("error", s == null
                ? "Código inválido."
                : "Ya completaste la encuesta para esta solicitud.");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        req.setAttribute("solicitud", s);
        req.getRequestDispatcher("/views/encuesta.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String solicitudId       = req.getParameter("solicitudId");
        String codigoSeguimiento = req.getParameter("codigoSeguimiento");

        Encuesta e = new Encuesta();
        e.setSolicitudId(solicitudId);
        e.setCodigoSeguimiento(codigoSeguimiento);
        e.setPuntajeAtencion(  parseIntSafe(req.getParameter("puntajeAtencion")));
        e.setPuntajeTiempo(    parseIntSafe(req.getParameter("puntajeTiempo")));
        e.setPuntajeResolucion(parseIntSafe(req.getParameter("puntajeResolucion")));
        e.setComentario(req.getParameter("comentario"));

        encuestaDAO.guardar(e);
        solicitudDAO.marcarEncuesta(solicitudId);

        req.setAttribute("mensaje", "¡Gracias por tu opinión! Tu encuesta fue registrada.");
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    private int parseIntSafe(String val) {
        try { return Integer.parseInt(val); } catch (Exception e) { return 0; }
    }
}
