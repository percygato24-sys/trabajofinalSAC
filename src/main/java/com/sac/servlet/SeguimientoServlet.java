package com.sac.servlet;

import com.sac.dao.SolicitudDAO;
import com.sac.model.Solicitud;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

public class SeguimientoServlet extends HttpServlet {

    private final SolicitudDAO solicitudDAO = new SolicitudDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String codigo = req.getParameter("codigo");
        String nuevo  = req.getParameter("nuevo");

        if (codigo == null || codigo.trim().isEmpty()) {
            req.setAttribute("error", "Ingrese un código de seguimiento válido.");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        Solicitud s = solicitudDAO.buscarPorCodigo(codigo.trim().toUpperCase());

        if (s == null) {
            req.setAttribute("error", "No se encontró la solicitud con código: " + codigo);
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        req.setAttribute("solicitud", s);
        req.setAttribute("nuevo", nuevo);
        req.getRequestDispatcher("/views/seguimiento.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }
}
