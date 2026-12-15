package com.sac.dao;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.Sorts;
import com.sac.model.Solicitud;
import com.sac.util.MongoDBUtil;
import org.bson.Document;
import org.bson.types.ObjectId;

import java.text.SimpleDateFormat;
import java.util.*;

import static com.mongodb.client.model.Filters.eq;

public class SolicitudDAO {

    private MongoCollection<Document> col() {
        return MongoDBUtil.getDatabase().getCollection("solicitudes");
    }

    // ---- Generar código único ----
    public String generarCodigo() {
        String fecha = new SimpleDateFormat("yyyyMMdd").format(new Date());
        long count   = col().countDocuments() + 1;
        return String.format("SAC-%s-%04d", fecha, count);
    }

    // ---- Registrar nueva solicitud ----
    public String registrar(Solicitud s) {
        s.setCodigoSeguimiento(generarCodigo());
        s.setEstado("PENDIENTE");
        s.setFechaRegistro(new Date());
        s.setFechaActualizacion(new Date());
        s.setEncuestaCompletada(false);

        List<Document> historial = new ArrayList<>();
        historial.add(new Document()
            .append("estado",      "PENDIENTE")
            .append("observacion", "Solicitud registrada")
            .append("usuarioId",   "SISTEMA")
            .append("fecha",       new Date()));

        Document doc = new Document()
            .append("codigoSeguimiento",   s.getCodigoSeguimiento())
            .append("tipo",                s.getTipo())
            .append("asunto",              s.getAsunto())
            .append("descripcion",         s.getDescripcion())
            .append("estado",              s.getEstado())
            .append("ciudadanoNombre",     s.getCiudadanoNombre())
            .append("ciudadanoDni",        s.getCiudadanoDni())
            .append("ciudadanoCorreo",     s.getCiudadanoCorreo())
            .append("ciudadanoTelefono",   s.getCiudadanoTelefono())
            .append("fechaRegistro",       s.getFechaRegistro())
            .append("fechaActualizacion",  s.getFechaActualizacion())
            .append("historial",           historial)
            .append("encuestaCompletada",  false);

        col().insertOne(doc);
        return s.getCodigoSeguimiento();
    }

    // ---- Buscar por código de seguimiento ----
    public Solicitud buscarPorCodigo(String codigo) {
        Document doc = col().find(eq("codigoSeguimiento", codigo)).first();
        return doc != null ? docToSolicitud(doc) : null;
    }

    // ---- Buscar por ID ----
    public Solicitud buscarPorId(String id) {
        Document doc = col().find(eq("_id", new ObjectId(id))).first();
        return doc != null ? docToSolicitud(doc) : null;
    }

    // ---- Listar todas (más recientes primero) ----
    public List<Solicitud> listarTodas() {
        List<Solicitud> lista = new ArrayList<>();
        for (Document doc : col().find().sort(Sorts.descending("fechaRegistro"))) {
            lista.add(docToSolicitud(doc));
        }
        return lista;
    }

    // ---- Listar por estado ----
    public List<Solicitud> listarPorEstado(String estado) {
        List<Solicitud> lista = new ArrayList<>();
        for (Document doc : col().find(eq("estado", estado))
                .sort(Sorts.ascending("fechaRegistro"))) {
            lista.add(docToSolicitud(doc));
        }
        return lista;
    }

    // ---- Listar asignadas a un personal ----
    public List<Solicitud> listarPorPersonal(String personalId) {
        List<Solicitud> lista = new ArrayList<>();
        for (Document doc : col().find(eq("personalAsignadoId", personalId))
                .sort(Sorts.descending("fechaRegistro"))) {
            lista.add(docToSolicitud(doc));
        }
        return lista;
    }

    // ---- Cambiar estado ----
    public void cambiarEstado(String id, String nuevoEstado,
                               String observacion, String usuarioId) {
        Document entrada = new Document()
            .append("estado",      nuevoEstado)
            .append("observacion", observacion)
            .append("usuarioId",   usuarioId)
            .append("fecha",       new Date());

        Document update = new Document("$set",
            new Document("estado", nuevoEstado)
                .append("fechaActualizacion", new Date())
                .append("fechaResolucion",
                    nuevoEstado.equals("RESUELTO") ? new Date() : null))
            .append("$push", new Document("historial", entrada));

        col().updateOne(eq("_id", new ObjectId(id)), update);
    }

    // ---- Derivar a área / personal ----
    public void derivar(String id, String area,
                        String personalId, String personalNombre,
                        String observacion, String usuarioId) {
        Document entrada = new Document()
            .append("estado",      "DERIVADO")
            .append("observacion", "Derivado a: " + area + ". " + observacion)
            .append("usuarioId",   usuarioId)
            .append("fecha",       new Date());

        Document update = new Document("$set",
            new Document("estado",                 "DERIVADO")
                .append("areaDerivaion",            area)
                .append("personalAsignadoId",       personalId)
                .append("personalAsignadoNombre",   personalNombre)
                .append("fechaActualizacion",       new Date()))
            .append("$push", new Document("historial", entrada));

        col().updateOne(eq("_id", new ObjectId(id)), update);
    }

    // ---- Marcar encuesta completada ----
    public void marcarEncuesta(String id) {
        col().updateOne(eq("_id", new ObjectId(id)),
            new Document("$set", new Document("encuestaCompletada", true)));
    }

    // ---- Conteos para reportes ----
    public long contarPorEstado(String estado) {
        return col().countDocuments(eq("estado", estado));
    }

    public long contarTotal() {
        return col().countDocuments();
    }

    // ---- Tiempo promedio de resolución en horas ----
    public double tiempoPromedioResolucion() {
        List<Document> resueltas = new ArrayList<>();
        col().find(eq("estado", "RESUELTO")).into(resueltas);
        if (resueltas.isEmpty()) return 0;

        long totalMs = 0;
        int  count   = 0;
        for (Document d : resueltas) {
            Date reg = d.getDate("fechaRegistro");
            Date res = d.getDate("fechaResolucion");
            if (reg != null && res != null) {
                totalMs += res.getTime() - reg.getTime();
                count++;
            }
        }
        return count == 0 ? 0 : (totalMs / count / 3_600_000.0);
    }

    // ---- Mapeo Document → Solicitud ----
    @SuppressWarnings("unchecked")
    private Solicitud docToSolicitud(Document doc) {
        Solicitud s = new Solicitud();
        s.setId(doc.getObjectId("_id").toHexString());
        s.setCodigoSeguimiento(doc.getString("codigoSeguimiento"));
        s.setTipo(doc.getString("tipo"));
        s.setAsunto(doc.getString("asunto"));
        s.setDescripcion(doc.getString("descripcion"));
        s.setEstado(doc.getString("estado"));
        s.setCiudadanoNombre(doc.getString("ciudadanoNombre"));
        s.setCiudadanoDni(doc.getString("ciudadanoDni"));
        s.setCiudadanoCorreo(doc.getString("ciudadanoCorreo"));
        s.setCiudadanoTelefono(doc.getString("ciudadanoTelefono"));
        s.setPersonalAsignadoId(doc.getString("personalAsignadoId"));
        s.setPersonalAsignadoNombre(doc.getString("personalAsignadoNombre"));
        s.setAreaDerivaion(doc.getString("areaDerivaion"));
        s.setFechaRegistro(doc.getDate("fechaRegistro"));
        s.setFechaActualizacion(doc.getDate("fechaActualizacion"));
        s.setFechaResolucion(doc.getDate("fechaResolucion"));
        s.setEncuestaCompletada(doc.getBoolean("encuestaCompletada", false));

        List<Document> histDocs = (List<Document>) doc.get("historial");
        if (histDocs != null) {
            List<Solicitud.HistorialEstado> hist = new ArrayList<>();
            for (Document h : histDocs) {
                hist.add(new Solicitud.HistorialEstado(
                    h.getString("estado"),
                    h.getString("observacion"),
                    h.getString("usuarioId"),
                    h.getDate("fecha")));
            }
            s.setHistorial(hist);
        }
        return s;
    }
}
