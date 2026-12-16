ALTER TABLE public.bookings
ADD COLUMN IF NOT EXISTS paid_at timestamptz;

NOTIFY pgrst, 'reload schema';
