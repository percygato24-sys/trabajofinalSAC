package com.sac.dao;

import com.mongodb.client.MongoCollection;
import com.sac.model.Encuesta;
import com.sac.util.MongoDBUtil;
import org.bson.Document;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class EncuestaDAO {

    private MongoCollection<Document> col() {
        return MongoDBUtil.getDatabase().getCollection("encuestas");
    }

    public void guardar(Encuesta e) {
        e.setFecha(new Date());
        Document doc = new Document()
            .append("solicitudId",       e.getSolicitudId())
            .append("codigoSeguimiento", e.getCodigoSeguimiento())
            .append("puntajeAtencion",   e.getPuntajeAtencion())
            .append("puntajeTiempo",     e.getPuntajeTiempo())
            .append("puntajeResolucion", e.getPuntajeResolucion())
            .append("comentario",        e.getComentario())
            .append("fecha",             e.getFecha());
        col().insertOne(doc);
    }

    public double promedioGeneral() {
        List<Document> docs = new ArrayList<>();
        col().find().into(docs);
        if (docs.isEmpty()) return 0;
        double suma = 0;
        for (Document d : docs) {
            int a = d.getInteger("puntajeAtencion", 0);
            int t = d.getInteger("puntajeTiempo",   0);
            int r = d.getInteger("puntajeResolucion", 0);
            suma += (a + t + r) / 3.0;
        }
        return suma / docs.size();
    }
}
