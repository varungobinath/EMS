package org.example.emsbackend.controller;

import org.example.emsbackend.dto.TaskDTO;
import org.example.emsbackend.model.Task;
import org.example.emsbackend.model.TaskStatus;
import org.example.emsbackend.service.TaskService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;


@RestController
@RequestMapping("/api/ems/task")
public class TaskController {

    private final TaskService taskService;

    public TaskController(TaskService taskService) {
        this.taskService = taskService;
    }

    @GetMapping("/{empId}")
    public ResponseEntity<?> getAllTasks(@PathVariable Long empId){
        List<TaskDTO> tasks = taskService.getAllTasks(empId);
        return ResponseEntity.ok(tasks);
    }
    

    @PostMapping("/{employeeId}")
    public ResponseEntity<Task> createTask(@PathVariable Long employeeId, @RequestBody TaskDTO taskDTO) {
        Task newTask = taskService.addTask(employeeId, taskDTO.getTitle(), taskDTO.getDescription());
        return new ResponseEntity<>(newTask, HttpStatus.CREATED);
    }

    @DeleteMapping("/{taskId}")
    public ResponseEntity<Void> deleteTask(@PathVariable Long taskId) {
        taskService.deleteTask(taskId);
        return new ResponseEntity<>(HttpStatus.NO_CONTENT);
    }

    @PatchMapping(value = "/{taskId}", params = "!status")
    public ResponseEntity<Task> updateTaskDescription(@PathVariable Long taskId, @RequestBody Map<String, String> payload) {
        String description = payload.get("description");
        // Basic validation
        if (description == null) {
            return ResponseEntity.badRequest().build();
        }
        Task updatedTask = taskService.updateTaskDescription(taskId, description);
        return ResponseEntity.ok(updatedTask);
    }


    @PatchMapping(value = "/{taskId}", params = "status")
    public ResponseEntity<Task> updateTaskStatus(
            @PathVariable Long taskId,
            @RequestParam TaskStatus status
    ) {
        Task updatedTask = taskService.updateTaskStatus(taskId, status);
        return ResponseEntity.ok(updatedTask);
    }

}
