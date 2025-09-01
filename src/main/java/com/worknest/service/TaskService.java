package com.worknest.service;

import com.worknest.model.Task;
import com.worknest.model.TaskStatus;
import com.worknest.model.User;
import com.worknest.repository.TaskRepository;
import com.worknest.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.*;

@Service
@RequiredArgsConstructor
public class TaskService {

    private final TaskRepository taskRepository;
    private final UserRepository userRepository;

    public Task createTask(Task task, Set<User> assignedUsers) {
        task.setUsers(assignedUsers);
        task.setStatus(TaskStatus.PENDING);

        // Save task first
        Task savedTask = taskRepository.save(task);

        // Update each user's task list
        for (User user : assignedUsers) {
            user.getTasks().add(savedTask);
            userRepository.save(user); // persist the update
        }

        return savedTask;
    }

    public List<Task> getTasksByStatus(TaskStatus status) {
        return taskRepository.findByStatus(status);
    }

    public List<Task> getAllTasks() {
        return taskRepository.findAll();
    }

    public Optional<Task> findById(Long taskId) {
        return taskRepository.findById(taskId);
    }

    public Task updateStatus(Task task, TaskStatus newStatus) {
        task.setStatus(newStatus);
        return taskRepository.save(task);
    }

    public void enforceDelayLogic(Task task) {
        if (task.getDueDate() != null &&
            task.getDueDate().isBefore(LocalDate.now()) &&
            task.getStatus() != TaskStatus.COMPLETED) {
            task.setStatus(TaskStatus.DELAYED);
            taskRepository.save(task);
        }
    }
}