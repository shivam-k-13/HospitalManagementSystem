package com.hms.config;

import com.hms.entity.User;
import com.hms.enums.Role;
import com.hms.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.*;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class DataInitializer {

    @Bean
    CommandLineRunner initUsers(
            UserRepository repository,
            PasswordEncoder encoder
    ) {

        return args -> {

            if(repository.count() == 0) {

                repository.save(
                        User.builder()
                                .username("admin")
                                .password(
                                        encoder.encode("admin123")
                                )
                                .role(Role.ADMIN)
                                .build()
                );

                repository.save(
                        User.builder()
                                .username("doctor")
                                .password(
                                        encoder.encode("doctor123")
                                )
                                .role(Role.DOCTOR)
                                .build()
                );

                repository.save(
                        User.builder()
                                .username("patient")
                                .password(
                                        encoder.encode("patient123")
                                )
                                .role(Role.PATIENT)
                                .build()
                );

                repository.save(
                        User.builder()
                                .username("reception")
                                .password(
                                        encoder.encode("reception123")
                                )
                                .role(Role.RECEPTIONIST)
                                .build()
                );

            }

        };
    }
}