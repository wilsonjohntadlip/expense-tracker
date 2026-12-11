package com.wilson.expensetracker.common.time;

import org.junit.jupiter.api.Test;

import java.time.Clock;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;

import static org.junit.jupiter.api.Assertions.*;

class HouseholdClockTest {

    @Test
    void lateUtcEveningIsAlreadyTomorrowInManila_rule27() {
        // Arrange
        Clock fixedClock = Clock.fixed(Instant.parse("2026-12-10T23:30:00Z"), ZoneId.of("UTC"));
        HouseholdClock householdClock = new HouseholdClock(fixedClock);

        // Act
        LocalDate today = householdClock.today();

        // Assert
        assertEquals(LocalDate.of(2026, 12, 11), today);
    }
}
