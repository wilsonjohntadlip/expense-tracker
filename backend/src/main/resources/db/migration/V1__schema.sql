CREATE TABLE households (
    id            BIGINT       NOT NULL AUTO_INCREMENT,
    name          VARCHAR(100) NOT NULL,
    time_zone     VARCHAR(50)  NOT NULL DEFAULT 'Asia/Manila',
    currency      VARCHAR(3)   NOT NULL DEFAULT 'PHP',
    due_soon_days INT          NOT NULL DEFAULT 7,
    version       INT          NOT NULL DEFAULT 0,
    created_at    DATETIME(6)  NOT NULL,
    updated_at    DATETIME(6)  NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE household_members (
    id           BIGINT       NOT NULL AUTO_INCREMENT,
    household_id BIGINT       NOT NULL,
    name         VARCHAR(100) NOT NULL,
    color        VARCHAR(7)   NOT NULL,
    archived     BOOLEAN      NOT NULL DEFAULT FALSE,
    version      INT          NOT NULL DEFAULT 0,
    created_at   DATETIME(6)  NOT NULL,
    updated_at   DATETIME(6)  NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_household_members_household
    FOREIGN KEY (household_id) REFERENCES households (id)
);

CREATE TABLE users (
    id                  BIGINT       NOT NULL AUTO_INCREMENT,
    household_id        BIGINT       NOT NULL,
    member_id           BIGINT       NOT NULL,
    email               VARCHAR(255) NOT NULL,
    password_hash       VARCHAR(100) NOT NULL,
    recovery_code_hash  VARCHAR(100) NOT NULL,
    version             INT          NOT NULL DEFAULT 0,
    created_at          DATETIME(6)  NOT NULL,
    updated_at          DATETIME(6)  NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_users_household
    FOREIGN KEY (household_id) REFERENCES households (id),
    CONSTRAINT fk_users_member
    FOREIGN KEY (member_id) REFERENCES household_members (id),
    CONSTRAINT uk_users_email UNIQUE (email),
    CONSTRAINT uk_users_member UNIQUE (member_id)
);

CREATE TABLE accounts (
    id                      BIGINT          NOT NULL AUTO_INCREMENT,
    household_id            BIGINT          NOT NULL,
    owner_member_id         BIGINT          NULL,
    name                    VARCHAR(100)    NOT NULL,
    type                    VARCHAR(20)     NOT NULL,
    opening_balance         DECIMAL(15,2)   NOT NULL,
    opening_balance_date    DATE            NOT NULL,
    archived                BOOLEAN         NOT NULL DEFAULT FALSE,
    version                 INT             NOT NULL DEFAULT 0,
    created_at              DATETIME(6)     NOT NULL,
    updated_at              DATETIME(6)     NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_accounts_household
    FOREIGN KEY (household_id) REFERENCES households (id),
    CONSTRAINT fk_accounts_owner
    FOREIGN KEY (owner_member_id) REFERENCES household_members (id)
);

CREATE TABLE categories (
    id           BIGINT       NOT NULL AUTO_INCREMENT,
    household_id BIGINT       NOT NULL,
    parent_id    BIGINT       NULL,
    name         VARCHAR(100) NOT NULL,
    kind         VARCHAR(20)  NOT NULL,
    archived     BOOLEAN      NOT NULL DEFAULT FALSE,
    version      INT          NOT NULL DEFAULT 0,
    created_at   DATETIME(6)  NOT NULL,
    updated_at   DATETIME(6)  NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_categories_household
    FOREIGN KEY (household_id) REFERENCES households (id),
    CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_id) REFERENCES categories (id)
);

CREATE TABLE category_templates (
    id           BIGINT       NOT NULL AUTO_INCREMENT,
    parent_id    BIGINT       NULL,
    name         VARCHAR(100) NOT NULL,
    kind         VARCHAR(20)  NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_category_templates_parent
    FOREIGN KEY (parent_id) REFERENCES category_templates (id)
);

CREATE TABLE transactions (
    id              BIGINT          NOT NULL AUTO_INCREMENT,
    household_id    BIGINT          NOT NULL,
    account_id      BIGINT          NOT NULL,
    to_account_id   BIGINT          NULL,
    category_id     BIGINT          NULL,
    type            VARCHAR(20)     NOT NULL,
    amount          DECIMAL(15,2)   NOT NULL,
    txn_date        DATE            NOT NULL,
    note            VARCHAR(255)    NULL,
    created_by      BIGINT          NOT NULL,
    updated_by      BIGINT          NOT NULL,
    created_at      DATETIME(6)     NOT NULL,
    updated_at      DATETIME(6)     NOT NULL,
    version         INT             NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    CONSTRAINT fk_transactions_household
    FOREIGN KEY (household_id) REFERENCES households (id),
    CONSTRAINT fk_transactions_account
    FOREIGN KEY (account_id) REFERENCES accounts (id),
    CONSTRAINT fk_transactions_to_account
    FOREIGN KEY (to_account_id) REFERENCES accounts (id),
    CONSTRAINT fk_transactions_category
    FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT fk_transactions_created_by
    FOREIGN KEY (created_by) REFERENCES users (id),
    CONSTRAINT fk_transactions_updated_by
    FOREIGN KEY (updated_by) REFERENCES users (id),
    CONSTRAINT ck_transactions_amount CHECK (amount > 0),
    INDEX idx_transactions_household_date (household_id, txn_date)
);

CREATE TABLE budgets (
    id              BIGINT          NOT NULL AUTO_INCREMENT,
    household_id    BIGINT          NOT NULL,
    category_id     BIGINT          NOT NULL,
    monthly_limit   DECIMAL(15,2)   NULL,
    from_month      DATE            NOT NULL,
    version         INT             NOT NULL DEFAULT 0,
    created_at      DATETIME(6)     NOT NULL,
    updated_at      DATETIME(6)     NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_budgets_household
    FOREIGN KEY (household_id) REFERENCES households (id),
    CONSTRAINT fk_budgets_category
    FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT uk_budgets_category_month
    UNIQUE (category_id, from_month)
);

CREATE TABLE transaction_attachments (
    id              BIGINT          NOT NULL AUTO_INCREMENT,
    household_id    BIGINT          NOT NULL,
    transaction_id  BIGINT          NOT NULL,
    size_bytes      BIGINT          NOT NULL,
    created_at      DATETIME(6)     NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_transaction_attachments_household
    FOREIGN KEY (household_id) REFERENCES households (id),
    CONSTRAINT fk_transaction_attachments_transaction
    FOREIGN KEY (transaction_id) REFERENCES transactions (id),
    CONSTRAINT uk_transaction_attachments_transaction
    UNIQUE (transaction_id)
);