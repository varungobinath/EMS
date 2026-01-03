package org.example.emsbackend.controller;

import org.example.emsbackend.exception.ResourceNotFoundException;
import org.example.emsbackend.service.LoginService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

//@CrossOrigin("*")
@RestController
@RequestMapping("/api/ems/login")
public class LoginController {

    private final LoginService loginService;

    private LoginController(LoginService loginService){
        this.loginService = loginService;
    }

    @PostMapping
    public ResponseEntity<?> login(@RequestBody Map<String, String> loginCredentials){
        try{
            String email = loginCredentials.get("email");
            String password = loginCredentials.get("password");
            Long employeeId = loginService.login(email, password);
            return ResponseEntity.ok(employeeId);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(e.getMessage());
        } catch (ResourceNotFoundException e){
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(e.getMessage());
        } catch (Exception e){
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Something went wrong");
        }
    }
}
