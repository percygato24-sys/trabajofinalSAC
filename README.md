# SAC — Sistema de Atención Ciudadana
Municipalidad Distrital de San Agustín de Cajas

## Requisitos
| Herramienta | Versión mínima |
|-------------|----------------|
| Java JDK    | 11             |
| Maven       | 3.6+           |
| Apache Tomcat | 9 o 10       |
| MongoDB     | 5+             |

## Pasos para ejecutar

### 1. Iniciar MongoDB
```
mongod --dbpath <ruta-de-datos>
```
La base de datos `sac_municipalidad` se crea sola al primer uso.

### 2. Compilar y empaquetar
```
cd SAC
mvn clean package
```
Genera `target/SAC.war`.

### 3. Desplegar en Tomcat
Copia `target/SAC.war` a la carpeta `webapps/` de Tomcat y arranca Tomcat.

### 4. Acceder
- **Inicio ciudadano:** http://localhost:8080/SAC/
- **Login personal/admin:** http://localhost:8080/SAC/login.jsp

### Credenciales por defecto (admin)
| Campo  | Valor            |
|--------|------------------|
| Correo | admin@sac.gob.pe |
| Clave  | admin123         |

> Cambia la contraseña desde la base de datos en producción.

## Estructura del proyecto
```
SAC/
├── pom.xml
└── src/main/
    ├── java/com/sac/
    │   ├── util/        MongoDBUtil.java
    │   ├── model/       Usuario, Solicitud, Encuesta
    │   ├── dao/         UsuarioDAO, SolicitudDAO, EncuestaDAO
    │   └── servlet/     Auth, Solicitud, Seguimiento, Reporte, Encuesta + AuthFilter
    └── webapp/
        ├── WEB-INF/     web.xml
        ├── index.jsp
        ├── login.jsp
        └── views/
            ├── dashboard_admin.jsp
            ├── personal.jsp
            ├── registrar_solicitud.jsp
            ├── seguimiento.jsp
            ├── detalle_solicitud.jsp
            ├── reporte.jsp
            └── encuesta.jsp
```

<!-- Deploy: 2026-12-16 14:18 -->
