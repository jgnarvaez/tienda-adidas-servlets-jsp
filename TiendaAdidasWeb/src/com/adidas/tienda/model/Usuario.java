package com.adidas.tienda.model;

import java.sql.Timestamp;

public class Usuario {
    private int id;
    private String nombreCompleto;
    private String email;
    private String contrasena;
    private String telefono;
    private String ciudad;
    private Timestamp fechaRegistro;

    // Constructor vacío
    public Usuario() {
    }

    // Constructor con parámetros básicos (sin ID ni fecha)
    public Usuario(String nombreCompleto, String email, String contrasena, String telefono, String ciudad) {
        this.nombreCompleto = nombreCompleto;
        this.email = email;
        this.contrasena = contrasena;
        this.telefono = telefono;
        this.ciudad = ciudad;
    }

    // Constructor completo
    public Usuario(int id, String nombreCompleto, String email, String contrasena, String telefono, String ciudad, Timestamp fechaRegistro) {
        this.id = id;
        this.nombreCompleto = nombreCompleto;
        this.email = email;
        this.contrasena = contrasena;
        this.telefono = telefono;
        this.ciudad = ciudad;
        this.fechaRegistro = fechaRegistro;
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombreCompleto() {
        return nombreCompleto;
    }

    public void setNombreCompleto(String nombreCompleto) {
        this.nombreCompleto = nombreCompleto;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getContrasena() {
        return contrasena;
    }

    public void setContrasena(String contrasena) {
        this.contrasena = contrasena;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getCiudad() {
        return ciudad;
    }

    public void setCiudad(String ciudad) {
        this.ciudad = ciudad;
    }

    public Timestamp getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(Timestamp fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    @Override
    public String toString() {
        return "Usuario{" +
                "id=" + id +
                ", nombreCompleto='" + nombreCompleto + '\'' +
                ", email='" + email + '\'' +
                ", telefono='" + telefono + '\'' +
                ", ciudad='" + ciudad + '\'' +
                ", fechaRegistro=" + fechaRegistro +
                '}';
    }
}
