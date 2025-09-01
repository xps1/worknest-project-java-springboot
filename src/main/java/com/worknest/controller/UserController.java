package com.worknest.controller;

import com.worknest.model.*;
import com.worknest.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/user")
@RequiredArgsConstructor
public class UserController {

    private final TaskService taskService;
    private final CommentService commentService;
    private final UserService userService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User sessionUser = (User) session.getAttribute("user");
        User freshUser = userService.findById(sessionUser.getUserId()).orElseThrow();

        // Sort comments by createdAt for each task
        Set<Task> sortedTasks = freshUser.getTasks().stream().peek(task -> {
            Set<Comment> sortedComments = task.getComments().stream()
                .sorted(Comparator.comparing(Comment::getCreatedAt))
                .collect(Collectors.toCollection(LinkedHashSet::new));
            task.setComments(sortedComments);
        }).collect(Collectors.toCollection(LinkedHashSet::new));

        model.addAttribute("tasks", sortedTasks);
        return "user-dashboard";
    }

    @PostMapping("/tasks/update")
    public String updateTaskStatus(@RequestParam Long taskId,
                                   @RequestParam TaskStatus status) {
        taskService.findById(taskId)
                   .ifPresent(task -> taskService.updateStatus(task, status));
        return "redirect:/user/dashboard";
    }

    @PostMapping("/comments")
    public String addComment(@RequestParam Long taskId,
                             @RequestParam String message,
                             HttpSession session) {
        User user = (User) session.getAttribute("user");
        Task task = taskService.findById(taskId).orElseThrow();
        commentService.addComment(message, task, user);
        return "redirect:/user/dashboard";
    }
}