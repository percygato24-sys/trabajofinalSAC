package com.sac.model;

/**
 * Roles posibles: CIUDADANO, PERSONAL, ADMIN
 */
public class Usuario {
    private String id;
    private String nombre;
    private String apellido;
    private String dni;
    private String correo;
    private String telefono;
    private String password;   // hash BCrypt
    private String rol;        // CIUDADANO | PERSONAL | ADMIN
    private boolean activo;

    public Usuario() {}

    // ---- getters y setters ----
    public String getId()               { return id; }
    public void setId(String id)        { this.id = id; }

    public String getNombre()           { return nombre; }
    public void setNombre(String n)     { this.nombre = n; }

    public String getApellido()         { return apellido; }
    public void setApellido(String a)   { this.apellido = a; }

    public String getDni()              { return dni; }
    public void setDni(String dni)      { this.dni = dni; }

    public String getCorreo()           { return correo; }
    public void setCorreo(String c)     { this.correo = c; }

    public String getTelefono()         { return telefono; }
    public void setTelefono(String t)   { this.telefono = t; }

    public String getPassword()         { return password; }
    public void setPassword(String p)   { this.password = p; }

    public String getRol()              { return rol; }
    public void setRol(String r)        { this.rol = r; }

    public boolean isActivo()           { return activo; }
    public void setActivo(boolean a)    { this.activo = a; }

    public String getNombreCompleto()   { return nombre + " " + apellido; }
}
