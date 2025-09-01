package com.worknest.service;

import com.worknest.model.User;
import com.worknest.model.Role;
import com.worknest.model.RoleType;
import com.worknest.repository.UserRepository;
import com.worknest.repository.RoleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Optional;
import java.util.Set;
import java.util.HashSet;
import java.util.List;


@Service
@RequiredArgsConstructor
public class UserService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;

    public User registerUser(String username, String password, RoleType roleType) {
        Role role = roleRepository.findByRoleName(roleType)
                .orElseThrow(() -> new RuntimeException("Role not found"));

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setRoles(Set.of(role));

        return userRepository.save(user);
    }

    public Optional<User> login(String username, String password) {
        return userRepository.findByUsername(username)
                .filter(user -> user.getPassword().equals(password));
    }

    public Optional<User> findById(Long userId) {
        return userRepository.findById(userId);
    }

    public void deleteUser(Long userId) {
        userRepository.deleteById(userId);
    }

    public User save(User user) {
        return userRepository.save(user);
    }

    public boolean isAdmin(User user) {
        return user.getRoles().stream()
                .anyMatch(role -> role.getRoleName() == RoleType.ADMIN);
    }
    
    public List<User> findAll() {
        return userRepository.findAll();
    }

    public Set<User> findAllByIds(List<Long> userIds) {
        return new HashSet<>(userRepository.findAllById(userIds));
    }

    
}