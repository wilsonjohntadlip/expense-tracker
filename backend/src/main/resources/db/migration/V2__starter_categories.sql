  -- Starter categories: the master list copied into each new household at registration.
  -- 1) Main categories (parent_id is NULL). Fixed ids so the sub-categories can point to them.
INSERT INTO category_templates (id, parent_id, name, kind) VALUES
    (1,  NULL, 'Food',              'EXPENSE'),
    (2,  NULL, 'Transportation',    'EXPENSE'),
    (3,  NULL, 'Bills & Utilities', 'EXPENSE'),
    (4,  NULL, 'Housing',           'EXPENSE'),
    (5,  NULL, 'Household',         'EXPENSE'),
    (6,  NULL, 'Health',            'EXPENSE'),
    (7,  NULL, 'Personal Care',     'EXPENSE'),
    (8,  NULL, 'Shopping',          'EXPENSE'),
    (9,  NULL, 'Family & Giving',   'EXPENSE'),
    (10, NULL, 'Education',         'EXPENSE'),
    (11, NULL, 'Leisure',           'EXPENSE'),
    (12, NULL, 'Gov''t & Fees',     'EXPENSE'),
    (13, NULL, 'Miscellaneous',     'EXPENSE'),
    (14, NULL, 'Salary',            'INCOME'),
    (15, NULL, 'Side Income',       'INCOME'),
    (16, NULL, 'Other Income',      'INCOME');

-- 2) Sub-categories (parent_id = the main category's id). No id: AUTO_INCREMENT gives 17, 18, ....
  INSERT INTO category_templates (parent_id, name, kind) VALUES
    -- Food
    (1, 'Groceries',       'EXPENSE'),
    (1, 'Dining Out',      'EXPENSE'),
    (1, 'Food Delivery',   'EXPENSE'),
    (1, 'Coffee & Snacks', 'EXPENSE'),
    -- Transportation
    (2, 'Grab/Taxi',       'EXPENSE'),
    (2, 'Commute',         'EXPENSE'),
    (2, 'Fuel',            'EXPENSE'),
    (2, 'Parking & Toll',  'EXPENSE'),
    (2, 'Car Maintenance', 'EXPENSE');


