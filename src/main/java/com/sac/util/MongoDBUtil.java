package com.sac.util;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;

/**
 * Utilidad de conexión a MongoDB (singleton).
 * Cambiar MONGO_URI si la base está en otro host/puerto.
 */
public class MongoDBUtil {

    private static final String MONGO_URI = System.getenv("MONGO_URI") != null
        ? System.getenv("MONGO_URI")
        : "mongodb+srv://percygato24_db_user:Cv8TYrdBYXS3rtlN@cluster0.ha6hkwq.mongodb.net/sac_municipalidad?retryWrites=true&w=majority";
    private static final String DB_NAME   = "sac_municipalidad";

    private static MongoClient mongoClient;

    private MongoDBUtil() {}

    public static synchronized MongoDatabase getDatabase() {
        if (mongoClient == null) {
            mongoClient = MongoClients.create(MONGO_URI);
        }
        return mongoClient.getDatabase(DB_NAME);
    }

    public static void close() {
        if (mongoClient != null) {
            mongoClient.close();
            mongoClient = null;
        }
    }
}
