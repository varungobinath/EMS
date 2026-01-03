package org.example.emsbackend.service;

import java.util.List;

import org.example.emsbackend.dto.EmployeeDTO;
import org.example.emsbackend.dto.EmployeeTaskDTO;
import org.example.emsbackend.model.Employee;
import org.example.emsbackend.model.Role;

public interface EmployeeService {
    Employee getEmployeeById(Long id);

    EmployeeTaskDTO getEmployeeWithTasks(Long employeeId);

    Employee updateEmployee(Long id, EmployeeDTO updatedEmployeeDTO);

    Employee addEmployee(Employee employee);

    List<Employee> getEmployees(Role role);

    List<Employee> searchEmployees(String keyword, Role role);

    Boolean changePassword(Long id, String oldPassword, String newPassword);

    boolean deleteEmployee(Long id);
}
