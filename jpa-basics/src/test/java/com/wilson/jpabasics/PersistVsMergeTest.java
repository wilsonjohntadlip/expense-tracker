package com.wilson.jpabasics;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceException;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class PersistVsMergeTest extends JpaTestBase {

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

