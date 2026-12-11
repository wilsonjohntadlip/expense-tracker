package com.wilson.expensetracker.common.time;

import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.Clock;

@Component
public class HouseholdClock {

    private static final ZoneId ZONE = ZoneId.of("Asia/Manila");
    private final Clock clock;

    public HouseholdClock(Clock clock) {
        this.clock = clock;
    }

    public LocalDate today() {
        return LocalDate.now(clock.withZone(ZONE));
    }
}
