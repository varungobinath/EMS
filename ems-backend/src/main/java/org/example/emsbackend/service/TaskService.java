package org.example.emsbackend.service;

import java.util.List;

import org.example.emsbackend.dto.TaskDTO;
import org.example.emsbackend.model.Task;
import org.example.emsbackend.model.TaskStatus;

public interface TaskService {
    Task addTask(Long id, String title, String description);

    void deleteTask(Long taskId);

    Task updateTaskDescription(Long taskId, String description);

    List<TaskDTO> getAllTasks(Long empId);

    Task updateTaskStatus(Long taskId, TaskStatus status);
}
