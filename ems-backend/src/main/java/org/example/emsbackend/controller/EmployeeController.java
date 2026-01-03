package org.example.emsbackend.controller;

import java.util.List;
import java.util.Map;

import org.example.emsbackend.dto.EmployeeDTO;
import org.example.emsbackend.dto.EmployeeTaskDTO;
import org.example.emsbackend.model.Employee;
import org.example.emsbackend.model.Role;
import org.example.emsbackend.service.EmployeeService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;




@RestController
@RequestMapping("/api/ems")
public class EmployeeController {

    private EmployeeService employeeService;

    private EmployeeController(EmployeeService employeeService){
        this.employeeService = employeeService;
    }

    @GetMapping("/{id}")
    public ResponseEntity<EmployeeDTO> employeeById(@PathVariable Long id){
        Employee employee = employeeService.getEmployeeById(id);
        EmployeeDTO employeeDTO = new EmployeeDTO(
                employee.getId(),
                employee.getName(),
                employee.getEmail(),
                employee.getPhone(),
                employee.getRole()
        );
        return ResponseEntity.ok(employeeDTO);
    }

    @GetMapping("/{id}/tasks")
    public ResponseEntity<EmployeeTaskDTO> getEmployeeWithTasks(@PathVariable Long id) {
        EmployeeTaskDTO employeeTaskDTO = employeeService.getEmployeeWithTasks(id);
        return ResponseEntity.ok(employeeTaskDTO);
    }

    @PutMapping("/{id}")
    public ResponseEntity<EmployeeDTO> updateEmployee(
            @PathVariable Long id,
            @RequestBody EmployeeDTO updatedEmployeeDTO) {

        Employee updatedEmployee = employeeService.updateEmployee(id, updatedEmployeeDTO);

        EmployeeDTO responseDTO = new EmployeeDTO(
                updatedEmployee.getId(),
                updatedEmployee.getName(),
                updatedEmployee.getEmail(),
                updatedEmployee.getPhone(),
                updatedEmployee.getRole()
        );

        return ResponseEntity.ok(responseDTO);
    }

    @PostMapping("/add")
    public ResponseEntity<?> addEmployee(@RequestBody Employee employee) {
        Employee savedEmployee = employeeService.addEmployee(employee);
        return ResponseEntity.status(HttpStatus.CREATED).body(savedEmployee);
    }


    @GetMapping("/")
    public ResponseEntity<?> getEmployees(@RequestParam(required = false) String keyword) {
        List<Employee> employees = employeeService.searchEmployees(keyword, Role.EMPLOYEE);

        // Convert Entity List → DTO List
        List<EmployeeDTO> employeeDTOs = employees.stream()
                .map(emp -> new EmployeeDTO(
                        emp.getId(),
                        emp.getName(),
                        emp.getEmail(),
                        emp.getPhone(),
                        emp.getRole()
                ))
                .toList();

        return ResponseEntity.ok(employeeDTOs);
    }


    @PatchMapping("/change-password")
    public ResponseEntity<?> changePassword(@RequestParam Long id, @RequestBody Map<String,String> passwords){
        String oldPassword = passwords.get("oldPassword");
        String newPassword = passwords.get("newPassword");
        if(oldPassword==null || newPassword==null){
                return ResponseEntity.badRequest().body("missing Required Field");
        }
        boolean changed = employeeService.changePassword(id, oldPassword, newPassword);
        return changed ? ResponseEntity.ok("Password Updated Successful") : ResponseEntity.badRequest().body("Old Password is Incorrect");
    }
    
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteEmployee(@PathVariable Long id) {
        boolean deleted = employeeService.deleteEmployee(id);

        if (deleted) {
            return ResponseEntity.ok("Employee deleted successfully");
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body("Employee not found");
        }
    }

}
