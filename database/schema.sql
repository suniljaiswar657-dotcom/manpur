-- MANPUR AGRO PostgreSQL schema v1
-- Apply only after the owner approves and the MANPUR AGRO Neon project is provisioned.
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE TABLE IF NOT EXISTS farm_work (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(), work_date date NOT NULL, plot_name text, crop_name text,
 category text NOT NULL, status text NOT NULL CHECK (status IN ('Done','In progress','Pending')),
 workers integer NOT NULL DEFAULT 0 CHECK (workers >= 0), labour_cost numeric(14,2) NOT NULL DEFAULT 0 CHECK (labour_cost >= 0),
 other_cost numeric(14,2) NOT NULL DEFAULT 0 CHECK (other_cost >= 0), notes text, created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS inventory_items (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(), item_name text NOT NULL UNIQUE, unit text NOT NULL,
 quantity numeric(14,3) NOT NULL DEFAULT 0 CHECK (quantity >= 0), reorder_level numeric(14,3) NOT NULL DEFAULT 0 CHECK (reorder_level >= 0),
 unit_cost numeric(14,2) NOT NULL DEFAULT 0 CHECK (unit_cost >= 0), updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS stock_movements (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(), item_id uuid NOT NULL REFERENCES inventory_items(id),
 movement_type text NOT NULL CHECK (movement_type IN ('IN','OUT')), quantity numeric(14,3) NOT NULL CHECK (quantity > 0),
 movement_date date NOT NULL, unit_cost numeric(14,2) NOT NULL DEFAULT 0, supplier_or_reason text,
 created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS production_batches (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(), production_date date NOT NULL, crop_name text NOT NULL,
 plot_name text, quantity numeric(14,3) NOT NULL CHECK (quantity > 0), unit text NOT NULL, grade text, notes text,
 created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS customers (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(), customer_name text NOT NULL, phone text, address text,
 created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS sales (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(), sale_date date NOT NULL, customer_id uuid REFERENCES customers(id),
 customer_name text NOT NULL, product_name text NOT NULL, quantity numeric(14,3) NOT NULL CHECK (quantity > 0),
 unit text NOT NULL, rate numeric(14,2) NOT NULL CHECK (rate >= 0), received_amount numeric(14,2) NOT NULL DEFAULT 0 CHECK (received_amount >= 0),
 payment_mode text, notes text, created_at timestamptz NOT NULL DEFAULT now(),
 CHECK (received_amount <= quantity * rate)
);
CREATE TABLE IF NOT EXISTS expenses (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(), expense_date date NOT NULL, category text NOT NULL,
 description text NOT NULL, amount numeric(14,2) NOT NULL CHECK (amount > 0), paid_to text,
 payment_status text NOT NULL DEFAULT 'Paid' CHECK (payment_status IN ('Paid','Pending')),
 created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_farm_work_date ON farm_work(work_date);
CREATE INDEX IF NOT EXISTS idx_production_date ON production_batches(production_date);
CREATE INDEX IF NOT EXISTS idx_sales_date ON sales(sale_date);
CREATE INDEX IF NOT EXISTS idx_expenses_date ON expenses(expense_date);
CREATE INDEX IF NOT EXISTS idx_stock_movements_item_date ON stock_movements(item_id,movement_date);
