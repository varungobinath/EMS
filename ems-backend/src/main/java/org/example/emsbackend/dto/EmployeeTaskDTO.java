package org.example.emsbackend.dto;

import java.util.ArrayList;
import java.util.List;

import org.example.emsbackend.model.Role;

public class EmployeeTaskDTO {
    private Long empId;
    private String name;
    private String email;
    private String phone;
    private Role role;
    
    private List<TaskDTO> tasks = new ArrayList<>();

    public EmployeeTaskDTO() {
    }

    public EmployeeTaskDTO(Long empId, String name, String email, String phone, Role role, List<TaskDTO> tasks) {
        this.empId = empId;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.role = role;
        this.tasks = tasks;
    }

    public Long getEmpId() {
        return empId;
    }

    public void setEmpId(Long empId) {
        this.empId = empId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    public List<TaskDTO> getTasks() {
        return tasks;
    }

    public void setTasks(List<TaskDTO> tasks) {
        this.tasks = tasks;
    }

}
