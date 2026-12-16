
package com.company.app;

import org.junit.jupiter.api.Test;

import java.io.ByteArrayOutputStream;
import java.io.PrintStream;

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

    @Test
    void shouldPrintExpectedMessage() {
        PrintStream originalOut = System.out;
        ByteArrayOutputStream output = new ByteArrayOutputStream();

        try {
            System.setOut(new PrintStream(output));

            App.main(new String[]{});

            assertEquals(
                "Hello from our Enterprise CI/CD Pipeline!",
                output.toString().trim()
            );

        } finally {
            System.setOut(originalOut);
        }
    }
}
