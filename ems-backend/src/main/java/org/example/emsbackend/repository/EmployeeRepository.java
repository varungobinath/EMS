package org.example.emsbackend.repository;

import org.example.emsbackend.model.Employee;
import org.example.emsbackend.model.Role;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

import java.util.List;


public interface EmployeeRepository extends JpaRepository<Employee,Long> {
    Optional<Employee> getEmployeeByEmail(String email);

    List<Employee> findByRole(Role employee);

    @Query("SELECT e FROM Employee e WHERE " +
           "(LOWER(e.name) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(e.email) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(e.phone) LIKE LOWER(CONCAT('%', :keyword, '%'))) " +
           "AND e.role = :role")
    List<Employee> searchEmployees(@Param("keyword") String keyword, @Param("role") Role role);
}
