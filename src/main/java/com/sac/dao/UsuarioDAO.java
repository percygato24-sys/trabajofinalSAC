package com.sac.dao;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.sac.model.Usuario;
import com.sac.util.MongoDBUtil;
import org.bson.Document;
import org.bson.types.ObjectId;
import org.mindrot.jbcrypt.BCrypt;

import java.util.ArrayList;
import java.util.List;

import static com.mongodb.client.model.Filters.eq;

public class UsuarioDAO {

    private MongoCollection<Document> col() {
        MongoDatabase db = MongoDBUtil.getDatabase();
        return db.getCollection("usuarios");
    }

    // ---- Registrar usuario ----
    public void registrar(Usuario u) {
        String hash = BCrypt.hashpw(u.getPassword(), BCrypt.gensalt());
        Document doc = new Document()
            .append("nombre",    u.getNombre())
            .append("apellido",  u.getApellido())
            .append("dni",       u.getDni())
            .append("correo",    u.getCorreo())
            .append("telefono",  u.getTelefono())
            .append("password",  hash)
            .append("rol",       u.getRol())
            .append("activo",    true);
        col().insertOne(doc);
    }

    // ---- Login: retorna null si falla ----
    public Usuario login(String correo, String password) {
        Document doc = col().find(eq("correo", correo)).first();
        if (doc == null) return null;
        if (!BCrypt.checkpw(password, doc.getString("password"))) return null;
        if (!doc.getBoolean("activo", true)) return null;
        return docToUsuario(doc);
    }

    // ---- Buscar por ID ----
    public Usuario buscarPorId(String id) {
        Document doc = col().find(eq("_id", new ObjectId(id))).first();
        return doc != null ? docToUsuario(doc) : null;
    }

    // ---- Listar personal (PERSONAL + ADMIN) ----
    public List<Usuario> listarPersonal() {
        List<Usuario> lista = new ArrayList<>();
        for (Document doc : col().find(new Document("rol",
                new Document("$in", List.of("PERSONAL", "ADMIN"))))) {
            lista.add(docToUsuario(doc));
        }
        return lista;
    }

    // ---- Listar todos ----
    public List<Usuario> listarTodos() {
        List<Usuario> lista = new ArrayList<>();
        for (Document doc : col().find()) {
            lista.add(docToUsuario(doc));
        }
        return lista;
    }

    // ---- Crear admin inicial si no existe ----
    public void crearAdminSiNoExiste() {
        if (col().find(eq("correo", "admin@sac.gob.pe")).first() == null) {
            Usuario admin = new Usuario();
            admin.setNombre("Administrador");
            admin.setApellido("SAC");
            admin.setDni("00000000");
            admin.setCorreo("admin@sac.gob.pe");
            admin.setTelefono("000000000");
            admin.setPassword("admin123");
            admin.setRol("ADMIN");
            registrar(admin);
        }
    }

    // ---- Mapeo Document → Usuario ----
    private Usuario docToUsuario(Document doc) {
        Usuario u = new Usuario();
        u.setId(doc.getObjectId("_id").toHexString());
        u.setNombre(doc.getString("nombre"));
        u.setApellido(doc.getString("apellido"));
        u.setDni(doc.getString("dni"));
        u.setCorreo(doc.getString("correo"));
        u.setTelefono(doc.getString("telefono"));
        u.setPassword(doc.getString("password"));
        u.setRol(doc.getString("rol"));
        u.setActivo(doc.getBoolean("activo", true));
        return u;
    }
}
