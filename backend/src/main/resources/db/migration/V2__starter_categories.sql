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

-- 2) Sub-categories (parent_id = the main category's id). No id: AUTO_INCREMENT gives 17, 18, ...
INSERT INTO category_templates (parent_id, name, kind) VALUES
    -- Food
    (1, 'Groceries',                'EXPENSE'),
    (1, 'Dining Out',               'EXPENSE'),
    (1, 'Food Delivery',            'EXPENSE'),
    (1, 'Coffee & Snacks',          'EXPENSE'),
    -- Transportation
    (2, 'Grab/Taxi',                'EXPENSE'),
    (2, 'Commute',                  'EXPENSE'),
    (2, 'Fuel',                     'EXPENSE'),
    (2, 'Parking & Toll',           'EXPENSE'),
    (2, 'Car Maintenance',          'EXPENSE'),
    -- Bills & Utilities
    (3, 'Electricity',              'EXPENSE'),
    (3, 'Water',                    'EXPENSE'),
    (3, 'Internet',                 'EXPENSE'),
    (3, 'Mobile Load/Postpaid',     'EXPENSE'),
    (3, 'Subscriptions',            'EXPENSE'),
    -- Housing
    (4, 'Rent/Amortization',        'EXPENSE'),
    (4, 'Association Dues',         'EXPENSE'),
    (4, 'Repairs & Maintenance',    'EXPENSE'),
    -- Household
    (5, 'Household Supplies',       'EXPENSE'),
    (5, 'Furniture & Appliances',   'EXPENSE'),
    -- Health
    (6, 'Medicine',                 'EXPENSE'),
    (6, 'Check-ups & Labs',         'EXPENSE'),
    (6, 'HMO/Insurance',            'EXPENSE'),
    -- Personal Care
    (7, 'Haircut & Grooming',       'EXPENSE'),
    (7, 'Toiletries',               'EXPENSE'),
    -- Shopping
    (8, 'Clothing',                 'EXPENSE'),
    (8, 'Gadgets',                  'EXPENSE'),
    (8, 'Online Shopping',          'EXPENSE'),
    -- Family & Giving
    (9, 'Padala/Family Support',    'EXPENSE'),
    (9, 'Gifts',                    'EXPENSE'),
    (9, 'Church/Donations',         'EXPENSE'),
    -- Education
    (10, 'Tuition',                 'EXPENSE'),
    (10, 'School Supplies',         'EXPENSE'),
    (10, 'Courses/Books',           'EXPENSE'),
    -- Leisure
    (11, 'Travel',                  'EXPENSE'),
    (11, 'Entertainment',           'EXPENSE'),
    (11, 'Hobbies',                 'EXPENSE'),
    -- Gov't & Fees
    (12, 'SSS/PhilHealth/Pag-IBIG', 'EXPENSE'),
    (12, 'Taxes',                   'EXPENSE'),
    (12, 'Bank & Transfer Fees',    'EXPENSE'),
    -- Miscellaneous
    (13, 'Uncategorized cash',      'EXPENSE'),
    -- Salary
    (14, 'Salary',                  'INCOME'),
    (14, '13th Month',              'INCOME'),
    (14, 'Bonus',                   'INCOME'),
    -- Side Income
    (15, 'Freelance',               'INCOME'),
    (15, 'Business',                'INCOME'),
    (15, 'Selling Items',           'INCOME'),
    -- Other Income
    (16, 'Interest',                'INCOME'),
    (16, 'Refunds/Cashback',        'INCOME'),
    (16, 'Gifts Received',          'INCOME');


