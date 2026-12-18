ALTER TABLE public.event_bookings
ADD COLUMN IF NOT EXISTS start_time time,
ADD COLUMN IF NOT EXISTS end_time time,
ADD COLUMN IF NOT EXISTS discount_amount numeric(12, 2) NOT NULL DEFAULT 0
CHECK (discount_amount >= 0),
ADD COLUMN IF NOT EXISTS event_notes text;

NOTIFY pgrst, 'reload schema';
