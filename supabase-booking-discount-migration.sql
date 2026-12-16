ALTER TABLE public.bookings
ADD COLUMN IF NOT EXISTS discount_amount numeric(12, 2) NOT NULL DEFAULT 0
CHECK (discount_amount >= 0);
