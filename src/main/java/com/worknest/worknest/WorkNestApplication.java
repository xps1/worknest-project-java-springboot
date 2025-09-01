package com.worknest.worknest;

import com.worknest.model.Role;
import com.worknest.model.RoleType;
import com.worknest.repository.RoleRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.context.annotation.Bean;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication(scanBasePackages = "com.worknest")
@EnableJpaRepositories(basePackages = "com.worknest.repository")
@EntityScan(basePackages = "com.worknest.model")
public class WorkNestApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
        return builder.sources(WorkNestApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(WorkNestApplication.class, args);
    }

    @Bean
    CommandLineRunner initRoles(RoleRepository roleRepo) {
        return args -> {
            if (roleRepo.findByRoleName(RoleType.ADMIN).isEmpty()) {
                roleRepo.save(new Role(null, RoleType.ADMIN, null));
            }
            if (roleRepo.findByRoleName(RoleType.USER).isEmpty()) {
                roleRepo.save(new Role(null, RoleType.USER, null));
            }
        };
    }
}