package org.example.emsbackend.dto;

import org.example.emsbackend.model.Role;

public class EmployeeDTO {
    private Long id;
    private String name;
    private String email;
    private String phone;
    private Role role;

    public EmployeeDTO(Long id, String name, String email, String phone, Role role) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.role = role;
    }

    // Getters
    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getEmail() {
        return email;
    }

    public String getPhone() {
        return phone;
    }

    public Role getRole() {
        return role;
    }
}
