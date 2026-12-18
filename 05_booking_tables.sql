-- Booking Service Schema
CREATE TABLE IF NOT EXISTS booking.seat_locks (
    id SERIAL PRIMARY KEY,
    showtime_id INT NOT NULL,
    seat_id INT NOT NULL,
    user_id INT NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (showtime_id, seat_id)
);

CREATE INDEX IF NOT EXISTS idx_booking_locks_expiry ON booking.seat_locks(expires_at);

CREATE TABLE IF NOT EXISTS booking.bookings (
    id SERIAL PRIMARY KEY,
    booking_code VARCHAR(24) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    showtime_id INT NOT NULL,
    movie_title VARCHAR(200) NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    total_amount_inr NUMERIC(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'CONFIRMED', -- CONFIRMED | CANCELLED
    qr_payload TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    cancelled_at TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS booking.booking_seats (
    id SERIAL PRIMARY KEY,
    booking_id INT NOT NULL REFERENCES booking.bookings(id) ON DELETE CASCADE,
    showtime_id INT NOT NULL,
    seat_id INT NOT NULL,
    seat_label VARCHAR(5) NOT NULL,
    tier VARCHAR(20) NOT NULL,
    price_inr NUMERIC(10,2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

-- Ensures a seat cannot be double-booked for an active booking, while allowing re-booking if cancelled
CREATE UNIQUE INDEX IF NOT EXISTS uq_active_booking_seat
    ON booking.booking_seats(showtime_id, seat_id)
    WHERE is_active = TRUE;

CREATE INDEX IF NOT EXISTS idx_booking_user ON booking.bookings(user_id, created_at DESC);
