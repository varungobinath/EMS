package org.example.emsbackend.service;

import java.util.List;

import org.example.emsbackend.dto.TaskDTO;
import org.example.emsbackend.exception.ResourceNotFoundException;
import org.example.emsbackend.model.Employee;
import org.example.emsbackend.model.Task;
import org.example.emsbackend.model.TaskStatus;
import org.example.emsbackend.repository.TaskRepository;
import org.springframework.stereotype.Service;

@Service
public class TaskServiceImpl implements TaskService {

    private final TaskRepository taskRepository;
    private final EmployeeService employeeService;

    public TaskServiceImpl(TaskRepository taskRepository, EmployeeService employeeService) {
        this.taskRepository = taskRepository;
        this.employeeService = employeeService;
    }

    @Override
    public Task addTask(Long id, String title, String description) {
        Employee employee = employeeService.getEmployeeById(id);
        Task task = new Task();
        task.setTitle(title);
        task.setDescription(description);
        task.setEmployee(employee); // Set the employee on the task

        return taskRepository.save(task);
    }

    @Override
    public void deleteTask(Long taskId) {
        if (!taskRepository.existsById(taskId)) {
            throw new ResourceNotFoundException("Task with id " + taskId + " not found");
        }
        taskRepository.deleteById(taskId);
    }

    @Override
    public Task updateTaskDescription(Long taskId, String description) {
        Task task = taskRepository.findById(taskId)
                .orElseThrow(() -> new ResourceNotFoundException("Task with id " + taskId + " not found"));

        task.setDescription(description);
        return taskRepository.save(task);
    }

    @Override
    public List<TaskDTO> getAllTasks(Long empId) {

        // Validate employee exists
        employeeService.getEmployeeById(empId);

        List<Task> tasks = taskRepository.findByEmployeeId(empId);

        return tasks.stream()
                .map(task -> new TaskDTO(
                        task.getId(),
                        task.getTitle(),
                        task.getDescription(),
                        task.getDateAssigned(),
                        task.getStatus()))
                .toList();
    }

    @Override
    public Task updateTaskStatus(Long taskId, TaskStatus status) {
        Task task = taskRepository.findById(taskId)
                .orElseThrow(() -> new ResourceNotFoundException("Task with id " + taskId + " not found"));

        task.setStatus(status);
        return taskRepository.save(task);
    }

}
