package com.wilson.jpabasics;

import jakarta.persistence.EntityManager;
import org.hibernate.LazyInitializationException;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class LazyLoadingTest extends JpaTestBase {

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
