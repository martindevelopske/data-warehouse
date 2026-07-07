-- ── Schema ──────────────────────────────────────────────────────────

CREATE TABLE clients (
  client_id      SERIAL PRIMARY KEY,
  name           VARCHAR(100) NOT NULL,
  email          VARCHAR(100) NOT NULL,
  phone          VARCHAR(20),
  created_at     TIMESTAMP DEFAULT NOW()
);

CREATE TABLE policies (
  policy_id      SERIAL PRIMARY KEY,
  client_id      INT REFERENCES clients(client_id),
  status         VARCHAR(50) NOT NULL,
  premium        NUMERIC(10, 2) NOT NULL,
  effective_date DATE NOT NULL,
  created_at     TIMESTAMP DEFAULT NOW()
);

CREATE TABLE claims (
  claim_id       SERIAL PRIMARY KEY,
  policy_id      INT REFERENCES policies(policy_id),
  amount         NUMERIC(10, 2) NOT NULL,
  status         VARCHAR(50) NOT NULL,
  created_at     TIMESTAMP DEFAULT NOW()
);

-- ── Dummy Data ───────────────────────────────────────────────────────

INSERT INTO clients (name, email, phone) VALUES
  ('Martin Ndungu',  'martin@caava.com',   '+254700000001'),
  ('Jane Wanjiku',   'jane@caava.com',     '+254700000002'),
  ('Peter Kamau',    'peter@caava.com',    '+254700000003'),
  ('Alice Muthoni',  'alice@caava.com',    '+254700000004'),
  ('James Ochieng',  'james@caava.com',    '+254700000005');

INSERT INTO policies (client_id, status, premium, effective_date) VALUES
  (1, 'unauthorized', 5000.00, '2026-01-01'),
  (2, 'authorized',   7500.00, '2026-01-15'),
  (3, 'unauthorized', 3000.00, '2026-02-01'),
  (4, 'authorized',   9000.00, '2026-02-15'),
  (5, 'lapsed',       4500.00, '2026-03-01');

INSERT INTO claims (policy_id, amount, status) VALUES
  (2, 1500.00, 'pending'),
  (2,  800.00, 'approved'),
  (4, 3000.00, 'pending'),
  (4, 1200.00, 'rejected'),
  (5,  500.00, 'approved');
