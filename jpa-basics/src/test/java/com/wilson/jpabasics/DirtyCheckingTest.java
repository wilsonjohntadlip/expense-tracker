package com.wilson.jpabasics;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.hibernate.SessionFactory;
import org.hibernate.stat.Statistics;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.assertEquals;

class DirtyCheckingTest {

    private static EntityManagerFactory emf;
    private static Statistics stats;
    private Long accountId;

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
        }
        stats.clear();
    }

    @Test
    void changeManagedEntity_commit_sendsOneUpdate() {
        try (EntityManager em = emf.createEntityManager()) {
            em.getTransaction().begin();
            Account account = em.find(Account.class, accountId);
            account.setName("GCash");
            em.getTransaction().commit();
        }
        assertEquals(1, stats.getEntityUpdateCount());

        try (EntityManager em2 = emf.createEntityManager()) {
            Account reloaded = em2.find(Account.class, accountId);
            assertEquals("GCash", reloaded.getName());
        }
    }

    @Test
    void noChange_commit_sendsNoUpdate() {
        try (EntityManager em = emf.createEntityManager()) {
            em.getTransaction().begin();
            em.find(Account.class, accountId);
            em.getTransaction().commit();
        }
        assertEquals(0, stats.getEntityUpdateCount());
    }

}
