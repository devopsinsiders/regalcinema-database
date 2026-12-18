-- Seed 150 Seats for RegalCinema (Single Screen, Top to Bottom)
-- Silver (Stall): Rows A, B, C -> 14 seats/row (7 Left + 7 Right) = 42 seats @ Rs 80
-- Gold (Dress Circle): Rows D, E -> 14 seats/row (28) + Rows F, G -> 16 seats/row (32) = 60 seats @ Rs 120
-- Platinum (Balcony): Rows H, I, J -> 16 seats/row (8 Left + 8 Right) = 48 seats @ Rs 160
-- Total = 42 + 60 + 48 = 150 seats

DO $$
DECLARE
    rows_arr CHAR[] := ARRAY['A','B','C','D','E','F','G','H','I','J'];
    r CHAR;
    r_idx INT;
    max_cols INT;
    c INT;
    v_tier VARCHAR(20);
    v_price NUMERIC(10,2);
    v_wing VARCHAR(10);
BEGIN
    IF NOT EXISTS (SELECT 1 FROM catalog.seats) THEN
        FOR r_idx IN 1..array_length(rows_arr, 1) LOOP
            r := rows_arr[r_idx];
            IF r IN ('A','B','C') THEN
                max_cols := 14;
                v_tier := 'SILVER';
                v_price := 80.00;
            ELSIF r IN ('D','E') THEN
                max_cols := 14;
                v_tier := 'GOLD';
                v_price := 120.00;
            ELSIF r IN ('F','G') THEN
                max_cols := 16;
                v_tier := 'GOLD';
                v_price := 120.00;
            ELSE
                max_cols := 16;
                v_tier := 'PLATINUM';
                v_price := 160.00;
            END IF;

            FOR c IN 1..max_cols LOOP
                IF c <= (max_cols / 2) THEN
                    v_wing := 'LEFT';
                ELSE
                    v_wing := 'RIGHT';
                END IF;

                INSERT INTO catalog.seats (row_label, seat_number, seat_label, tier, price_inr, wing, row_order, col_order)
                VALUES (r, c, r || c::TEXT, v_tier, v_price, v_wing, r_idx, c);
            END LOOP;
        END LOOP;
    END IF;
END $$;

-- Seed Single Movie running at RegalCinema
INSERT INTO catalog.movies (title, tagline, synopsis, genre, language, duration_minutes, certification, rating, poster_url, backdrop_url, trailer_url, status, release_date)
SELECT * FROM (VALUES
    (
        'Sher-e-Bombay',
        'One Man. One City. Zero Mercy.',
        'In 1978 Bombay, an honest dockyard mechanic named Vikram is framed by the underworld syndicate ruling Marine Drive. Armed with nothing but grit, loyalty, and a score to settle, he rises from the shadows to reclaim the city.',
        'Action / Vintage Drama',
        'Hindi',
        156,
        'UA',
        9.2,
        '/sher-e-bombay-poster.jpg',
        'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80',
        'https://www.youtube.com/watch?v=iFkoP8y9648',
        'NOW_SHOWING',
        CURRENT_DATE - 3
    )
) AS v(title, tagline, synopsis, genre, language, duration_minutes, certification, rating, poster_url, backdrop_url, trailer_url, status, release_date)
WHERE NOT EXISTS (SELECT 1 FROM catalog.movies);

-- Seed 5 Daily Showtimes: 9 AM, 12 PM, 3 PM, 6 PM, 9 PM (Today + next 2 days)
DO $$
DECLARE
    d_offset INT;
    m_id INT;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM catalog.showtimes) THEN
        SELECT id INTO m_id FROM catalog.movies LIMIT 1;

        FOR d_offset IN 0..2 LOOP
            INSERT INTO catalog.showtimes (movie_id, show_date, show_time, format, language) VALUES
                (m_id, CURRENT_DATE + d_offset, '09:00:00', '2D', 'Hindi'),
                (m_id, CURRENT_DATE + d_offset, '12:00:00', '2D', 'Hindi'),
                (m_id, CURRENT_DATE + d_offset, '15:00:00', '2D', 'Hindi'),
                (m_id, CURRENT_DATE + d_offset, '18:00:00', '2D', 'Hindi'),
                (m_id, CURRENT_DATE + d_offset, '21:00:00', '2D', 'Hindi');
        END LOOP;
    END IF;
END $$;
