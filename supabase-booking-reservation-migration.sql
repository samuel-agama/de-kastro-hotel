ALTER TABLE public.bookings
ADD COLUMN IF NOT EXISTS is_reservation boolean NOT NULL DEFAULT false,
ADD COLUMN IF NOT EXISTS reserved_at timestamptz,
ADD COLUMN IF NOT EXISTS paid_at timestamptz;

-- Backfill legacy paid upcoming reservations from the former payment-only flow.
UPDATE public.bookings
SET is_reservation = true,
    reserved_at = COALESCE(reserved_at, paid_at)
WHERE is_reservation IS NOT TRUE
  AND payment_status = 'Paid'
  AND (stay_status IS NULL OR stay_status = 'Upcoming')
  AND paid_at IS NOT NULL
  AND room_number IS NULL
  AND COALESCE(message, '') NOT LIKE 'Walk-in / Phone Booking%';

NOTIFY pgrst, 'reload schema';
