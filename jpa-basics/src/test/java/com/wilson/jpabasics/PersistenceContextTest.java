package com.wilson.jpabasics;

import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class PersistenceContextTest extends JpaTestBase {

    @Test
    void sameRowTwice_oneEntityManager_runsOneSelect() {
        try (EntityManager em = emf.createEntityManager()) {
            Account first = em.find(Account.class, accountId);
            Account second = em.find(Account.class, accountId);
            assertSame(first, second);
        }
        assertEquals(1, stats.getPrepareStatementCount());
    }

    @Test
    void sameRow_twoEntityManagers_runsTwoSelects() {
        Account first;
        Account second;
        try (EntityManager em1 = emf.createEntityManager()) {
            first = em1.find(Account.class, accountId);
        }
        try (EntityManager em2 = emf.createEntityManager()) {
            second = em2.find(Account.class, accountId);
        }
        assertNotSame(first, second);
        assertEquals(2, stats.getPrepareStatementCount());
    }
}
