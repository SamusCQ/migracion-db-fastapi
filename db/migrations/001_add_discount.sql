ALTER TABLE product
ADD COLUMN IF NOT EXISTS discount_percent NUMERIC(5,2) NOT NULL DEFAULT 0;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'chk_discount_range'
          AND conrelid = 'product'::regclass
    ) THEN
        ALTER TABLE product ADD CONSTRAINT chk_discount_range
        CHECK (discount_percent >= 0 AND discount_percent <= 100);
    END IF;
END
$$;
