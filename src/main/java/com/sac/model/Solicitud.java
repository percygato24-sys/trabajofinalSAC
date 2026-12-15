package com.sac.model;

import java.util.Date;
import java.util.List;
import java.util.ArrayList;

/**
 * Tipos: TRAMITE, CONSULTA, PAGO, RECLAMO
 * Estados: PENDIENTE, EN_PROCESO, DERIVADO, RESUELTO, CERRADO
 */
public class Solicitud {
    private String id;
    private String codigoSeguimiento;   // Ej: SAC-20241207-0001
    private String tipo;                // TRAMITE | CONSULTA | PAGO | RECLAMO
    private String asunto;
    private String descripcion;
    private String estado;              // PENDIENTE | EN_PROCESO | DERIVADO | RESUELTO | CERRADO
    private String ciudadanoNombre;
    private String ciudadanoDni;
    private String ciudadanoCorreo;
    private String ciudadanoTelefono;
    private String personalAsignadoId;
    private String personalAsignadoNombre;
    private String areaDerivaion;
    private Date fechaRegistro;
    private Date fechaActualizacion;
    private Date fechaResolucion;
    private List<HistorialEstado> historial = new ArrayList<>();
    private boolean encuestaCompletada;

    public Solicitud() {}

    // ---- getters y setters ----
    public String getId()                           { return id; }
    public void setId(String id)                    { this.id = id; }

    public String getCodigoSeguimiento()            { return codigoSeguimiento; }
    public void setCodigoSeguimiento(String c)      { this.codigoSeguimiento = c; }

    public String getTipo()                         { return tipo; }
    public void setTipo(String t)                   { this.tipo = t; }

    public String getAsunto()                       { return asunto; }
    public void setAsunto(String a)                 { this.asunto = a; }

    public String getDescripcion()                  { return descripcion; }
    public void setDescripcion(String d)            { this.descripcion = d; }

    public String getEstado()                       { return estado; }
    public void setEstado(String e)                 { this.estado = e; }

    public String getCiudadanoNombre()              { return ciudadanoNombre; }
    public void setCiudadanoNombre(String n)        { this.ciudadanoNombre = n; }

    public String getCiudadanoDni()                 { return ciudadanoDni; }
    public void setCiudadanoDni(String d)           { this.ciudadanoDni = d; }

    public String getCiudadanoCorreo()              { return ciudadanoCorreo; }
    public void setCiudadanoCorreo(String c)        { this.ciudadanoCorreo = c; }

    public String getCiudadanoTelefono()            { return ciudadanoTelefono; }
    public void setCiudadanoTelefono(String t)      { this.ciudadanoTelefono = t; }

    public String getPersonalAsignadoId()           { return personalAsignadoId; }
    public void setPersonalAsignadoId(String p)     { this.personalAsignadoId = p; }

    public String getPersonalAsignadoNombre()       { return personalAsignadoNombre; }
    public void setPersonalAsignadoNombre(String p) { this.personalAsignadoNombre = p; }

    public String getAreaDerivaion()                { return areaDerivaion; }
    public void setAreaDerivaion(String a)          { this.areaDerivaion = a; }

    public Date getFechaRegistro()                  { return fechaRegistro; }
    public void setFechaRegistro(Date f)            { this.fechaRegistro = f; }

    public Date getFechaActualizacion()             { return fechaActualizacion; }
    public void setFechaActualizacion(Date f)       { this.fechaActualizacion = f; }

    public Date getFechaResolucion()                { return fechaResolucion; }
    public void setFechaResolucion(Date f)          { this.fechaResolucion = f; }

    public List<HistorialEstado> getHistorial()     { return historial; }
    public void setHistorial(List<HistorialEstado> h){ this.historial = h; }

    public boolean isEncuestaCompletada()           { return encuestaCompletada; }
    public void setEncuestaCompletada(boolean e)    { this.encuestaCompletada = e; }

    // ---- clase interna de historial ----
    public static class HistorialEstado {
        private String estado;
        private String observacion;
        private String usuarioId;
        private Date fecha;

        public HistorialEstado(String estado, String observacion, String usuarioId, Date fecha) {
            this.estado      = estado;
            this.observacion = observacion;
            this.usuarioId   = usuarioId;
            this.fecha       = fecha;
        }

        public String getEstado()       { return estado; }
        public String getObservacion()  { return observacion; }
        public String getUsuarioId()    { return usuarioId; }
        public Date getFecha()          { return fecha; }
    }
}
