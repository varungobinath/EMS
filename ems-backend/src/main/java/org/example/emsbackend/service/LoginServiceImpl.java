package org.example.emsbackend.service;

import org.example.emsbackend.exception.ResourceNotFoundException;
import org.example.emsbackend.model.Employee;
import org.example.emsbackend.repository.EmployeeRepository;
import org.springframework.stereotype.Service;

@Service
public class LoginServiceImpl implements LoginService {
    private EmployeeRepository employeeRepository;

    public LoginServiceImpl(EmployeeRepository employeeRepository) {
        this.employeeRepository = employeeRepository;
    }

    @Override
    public Long login(String email, String password) {
        Employee employee = employeeRepository.getEmployeeByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("Employee not found"));
        // TODO: Implement password hashing and comparison instead of plain text
        if (employee.getPassword().equals(password)) {
            return employee.getId();
        }
        throw new IllegalArgumentException("Invalid password");
    }
}
