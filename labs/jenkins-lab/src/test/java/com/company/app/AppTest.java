package com.company.app;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class AppTest {

    @Test
    void shouldReturnExpectedMessage() {
        String message = App.getMessage();

        assertEquals(
            "Hello from our Enterprise CI/CD Pipeline!",
            message
        );
    }
}
