package com.universidade.studentapp.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

@Entity
@Table(name = "students")
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Nome é obrigatório")
    @Column(nullable = false)
    private String name;

    @NotBlank(message = "Endereço é obrigatório")
    private String address;

    @NotBlank(message = "Cidade é obrigatória")
    private String city;

    @NotBlank(message = "Estado é obrigatório")
    private String state;

    @Email(message = "E-mail inválido")
    @NotBlank(message = "E-mail é obrigatório")
    @Column(unique = true, nullable = false)
    private String email;

    @NotBlank(message = "Telefone é obrigatório")
    private String phone;

    // ── Construtores ──────────────────────────────
    public Student() {}

    public Student(String name, String address, String city,
                   String state, String email, String phone) {
        this.name    = name;
        this.address = address;
        this.city    = city;
        this.state   = state;
        this.email   = email;
        this.phone   = phone;
    }

    // ── Getters e Setters ────────────────────────
    public Long getId()                  { return id; }
    public void setId(Long id)           { this.id = id; }

    public String getName()              { return name; }
    public void setName(String name)     { this.name = name; }

    public String getAddress()           { return address; }
    public void setAddress(String a)     { this.address = a; }

    public String getCity()              { return city; }
    public void setCity(String city)     { this.city = city; }

    public String getState()             { return state; }
    public void setState(String state)   { this.state = state; }

    public String getEmail()             { return email; }
    public void setEmail(String email)   { this.email = email; }

    public String getPhone()             { return phone; }
    public void setPhone(String phone)   { this.phone = phone; }
}
