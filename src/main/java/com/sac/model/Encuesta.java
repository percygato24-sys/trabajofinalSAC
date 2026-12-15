package com.sac.model;

import java.util.Date;

public class Encuesta {
    private String id;
    private String solicitudId;
    private String codigoSeguimiento;
    private int puntajeAtencion;    // 1-5
    private int puntajeTiempo;      // 1-5
    private int puntajeResolucion;  // 1-5
    private String comentario;
    private Date fecha;

    public Encuesta() {}

    public String getId()                       { return id; }
    public void setId(String id)                { this.id = id; }

    public String getSolicitudId()              { return solicitudId; }
    public void setSolicitudId(String s)        { this.solicitudId = s; }

    public String getCodigoSeguimiento()        { return codigoSeguimiento; }
    public void setCodigoSeguimiento(String c)  { this.codigoSeguimiento = c; }

    public int getPuntajeAtencion()             { return puntajeAtencion; }
    public void setPuntajeAtencion(int p)       { this.puntajeAtencion = p; }

    public int getPuntajeTiempo()               { return puntajeTiempo; }
    public void setPuntajeTiempo(int p)         { this.puntajeTiempo = p; }

    public int getPuntajeResolucion()           { return puntajeResolucion; }
    public void setPuntajeResolucion(int p)     { this.puntajeResolucion = p; }

    public String getComentario()               { return comentario; }
    public void setComentario(String c)         { this.comentario = c; }

    public Date getFecha()                      { return fecha; }
    public void setFecha(Date f)                { this.fecha = f; }

    public double getPromedioGeneral() {
        return (puntajeAtencion + puntajeTiempo + puntajeResolucion) / 3.0;
    }
}
