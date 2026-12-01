package com.wilson.jpabasics;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.PersistenceException;
import org.hibernate.SessionFactory;
import org.hibernate.stat.Statistics;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.*;

class PersistVsMergeTest {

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
    void persistDetached_throws() {
        Account detached;
        try (EntityManager em = emf.createEntityManager()) {
            detached = em.find(Account.class, accountId);
        }

        try (EntityManager em2 = emf.createEntityManager()) {
            em2.getTransaction().begin();
            PersistenceException e = assertThrows(PersistenceException.class, () -> em2.persist(detached));
            System.out.println("Exception: " + e.getClass().getName());
            System.out.println("Message: " + e.getMessage());
            em2.getTransaction().rollback();
        }
    }

    @Test
    void mergeDetached_returnsManagedCopy() {
        Account detached;
        try (EntityManager em = emf.createEntityManager()) {
            detached = em.find(Account.class, accountId);
        }
        detached.setName("GCash Wallet");
        try (EntityManager em2 = emf.createEntityManager()) {
            em2.getTransaction().begin();
            Account merged = em2.merge(detached);
            assertNotSame(detached, merged);
            assertTrue(em2.contains(merged));
            assertFalse(em2.contains(detached));
            em2.getTransaction().commit();
        }
        assertEquals(1, stats.getEntityUpdateCount());
    }
}

