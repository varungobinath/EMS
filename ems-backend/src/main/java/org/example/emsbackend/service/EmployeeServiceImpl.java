package org.example.emsbackend.service;

import java.util.List;
import java.util.stream.Collectors;

import org.example.emsbackend.dto.EmployeeDTO;
import org.example.emsbackend.dto.EmployeeTaskDTO;
import org.example.emsbackend.dto.TaskDTO;
import org.example.emsbackend.exception.ResourceNotFoundException;
import org.example.emsbackend.model.Employee;
import org.example.emsbackend.model.Role;
import org.example.emsbackend.model.Task;
import org.example.emsbackend.repository.EmployeeRepository;
import org.example.emsbackend.repository.TaskRepository;
import org.springframework.stereotype.Service;

@Service
public class EmployeeServiceImpl implements EmployeeService {
    private final EmployeeRepository employeeRepository;
    private final TaskRepository taskRepository;

    public EmployeeServiceImpl(EmployeeRepository employeeRepository, TaskRepository taskRepository) {
        this.employeeRepository = employeeRepository;
        this.taskRepository = taskRepository;
    }

    @Override
    public Employee getEmployeeById(Long id) {
        return employeeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("There is no Employee as ID : " + id));
    }

    @Override
    public EmployeeTaskDTO getEmployeeWithTasks(Long employeeId) {
        Employee employee = getEmployeeById(employeeId);
        List<Task> tasks = taskRepository.findByEmployeeId(employeeId);

        List<TaskDTO> taskDTOs = tasks.stream().map(task -> {
            TaskDTO dto = new TaskDTO();
            dto.setId(task.getId());
            dto.setTitle(task.getTitle());
            dto.setDescription(task.getDescription());
            dto.setDateAssigned(task.getDateAssigned());
            dto.setStatus(task.getStatus());
            if (task.getEmployee() != null) {
                dto.setEmployeeId(task.getEmployee().getId());
            }
            return dto;
        }).collect(Collectors.toList());

        EmployeeTaskDTO employeeTaskDTO = new EmployeeTaskDTO();
        employeeTaskDTO.setEmpId(employee.getId());
        employeeTaskDTO.setName(employee.getName());
        employeeTaskDTO.setEmail(employee.getEmail());
        employeeTaskDTO.setPhone(employee.getPhone());
        employeeTaskDTO.setRole(employee.getRole());
        employeeTaskDTO.setTasks(taskDTOs);

        return employeeTaskDTO;
    }

    @Override
    public Employee updateEmployee(Long id, EmployeeDTO updatedEmployeeDTO) {
        Employee employee = employeeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Employee not found with id: " + id));

        if (updatedEmployeeDTO.getName() != null) {
            employee.setName(updatedEmployeeDTO.getName());
        }
        if (updatedEmployeeDTO.getPhone() != null) {
            employee.setPhone(updatedEmployeeDTO.getPhone());
        }
        return employeeRepository.save(employee);
    }

    @Override
    public Employee addEmployee(Employee employee) {
        return employeeRepository.save(employee);
    }

    @Override
    public List<Employee> getEmployees(Role role) {
        return employeeRepository.findByRole(role);
    }

    @Override
    public List<Employee> searchEmployees(String keyword, Role role) {
        if (keyword == null || keyword.isEmpty()) {
            return getEmployees(role); // Return all if no keyword
        }
        return employeeRepository.searchEmployees(keyword, role);
    }

    @Override
    public Boolean changePassword(Long id, String oldPassword, String newPassword) {
        Employee employee = employeeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Employee not found with id: " + id));
        if (oldPassword.equals(employee.getPassword())) {
            employee.setPassword(newPassword);
            employeeRepository.save(employee);
            return true;
        }
        return false;
    }

    @Override
    public boolean deleteEmployee(Long id) {
        if (!employeeRepository.existsById(id)) {
            return false;
        }
        employeeRepository.deleteById(id);
        return true;
    }
}
