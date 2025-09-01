package com.worknest.controller;

import com.worknest.model.*;
import com.worknest.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminController {

    private final UserService userService;
    private final TaskService taskService;
    private final CommentService commentService;

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("tasks", taskService.getAllTasks());
        return "admin-dashboard";
    }

    @GetMapping("/users")
    public String listUsers(Model model) {
        model.addAttribute("users", userService.findAll());
        return "user-list";
    }

    @PostMapping("/users/delete")
    public String deleteUser(@RequestParam Long userId) {
        userService.deleteUser(userId);
        return "redirect:/admin/users";
    }

    @GetMapping("/tasks/new")
    public String showTaskForm(Model model) {
        model.addAttribute("users", userService.findAll());
        return "task-form";
    }

    @PostMapping("/tasks")
    public String createTask(@RequestParam String title,
                             @RequestParam String description,
                             @RequestParam String startDate,
                             @RequestParam String dueDate,
                             @RequestParam List<Long> userIds) {
        Set<User> assignedUsers = userService.findAllByIds(userIds);
        Task task = new Task();
        task.setTitle(title);
        task.setDescription(description);
        task.setStartDate(LocalDate.parse(startDate));
        task.setDueDate(LocalDate.parse(dueDate));
        taskService.createTask(task, assignedUsers);
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/comments")
    public String viewAllComments(Model model) {
        List<Task> tasks = taskService.getAllTasks();

        // Sort comments by createdAt for each task
        tasks.forEach(task -> {
            Set<Comment> sortedComments = task.getComments().stream()
                .sorted(Comparator.comparing(Comment::getCreatedAt))
                .collect(Collectors.toCollection(LinkedHashSet::new));
            task.setComments(sortedComments);
        });

        model.addAttribute("tasks", tasks);
        return "comment-view";
    }

    @PostMapping("/comments")
    public String addAdminComment(@RequestParam Long taskId,
                                  @RequestParam String message,
                                  @RequestParam String source,
                                  HttpSession session) {
        User admin = (User) session.getAttribute("user");
        Task task = taskService.findById(taskId).orElseThrow();
        commentService.addComment(message, task, admin);

        if ("dashboard".equals(source)) {
            return "redirect:/admin/comments";
        } else {
            return "redirect:/admin/comments";
        }
    }

}