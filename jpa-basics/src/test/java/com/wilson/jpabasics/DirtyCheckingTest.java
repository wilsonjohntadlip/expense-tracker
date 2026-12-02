package com.wilson.jpabasics;

import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class DirtyCheckingTest extends JpaTestBase {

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
