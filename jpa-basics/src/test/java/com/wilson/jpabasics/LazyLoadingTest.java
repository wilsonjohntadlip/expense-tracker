package com.wilson.jpabasics;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.hibernate.LazyInitializationException;
import org.hibernate.SessionFactory;
import org.hibernate.stat.Statistics;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class LazyLoadingTest {

    private static EntityManagerFactory emf;
    private static Statistics stats;
    private Long accountId;
    private Long householdId;

    @BeforeAll
    static void openFactory() {
        emf = Persistence.createEntityManagerFactory("jpa-basics");
        stats = emf.unwrap(SessionFactory.class).getStatistics();
    }

    @AfterAll
    static void closeFactory() {
        emf.close();
    }

    @BeforeEach
    void saveAccount() {
        try (EntityManager em = emf.createEntityManager()) {
            em.getTransaction().begin();
            Household household = new Household("Wilson Household");
            Account account = new Account(household, "Wilson's Cash", AccountType.CASH, new BigDecimal("1000.00"), LocalDate.of(2026, 11, 1));
            em.persist(household);
            em.persist(account);
            em.getTransaction().commit();
            accountId = account.getId();
            householdId = household.getId();
        }
        stats.clear();
    }

    @Test
    void lazyHousehold_afterClose_throwsLazyInitializationException() {
        Account account;
        try (EntityManager em = emf.createEntityManager()) {
            account = em.find(Account.class, accountId);
        }
        assertThrows(LazyInitializationException.class, () -> account.getHousehold().getName());
        assertEquals(1, stats.getPrepareStatementCount());
    }

    @Test
    void lazyHousehold_afterClose_getIdStillWorks() {
        Account account;
        try (EntityManager em = emf.createEntityManager()) {
            account = em.find(Account.class, accountId);
        }
        assertEquals(householdId, account.getHousehold().getId());
        assertEquals(1, stats.getPrepareStatementCount());
    }
}
