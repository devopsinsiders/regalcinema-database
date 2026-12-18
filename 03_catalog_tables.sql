-- Catalog Service Schema
CREATE TABLE IF NOT EXISTS catalog.movies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    tagline VARCHAR(255),
    synopsis TEXT NOT NULL,
    genre VARCHAR(100) NOT NULL,
    language VARCHAR(60) NOT NULL,
    duration_minutes INT NOT NULL,
    certification VARCHAR(10) NOT NULL DEFAULT 'UA',
    rating NUMERIC(2,1) DEFAULT 8.5,
    poster_url TEXT NOT NULL,
    backdrop_url TEXT,
    trailer_url TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'NOW_SHOWING', -- NOW_SHOWING | COMING_SOON
    release_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS catalog.seats (
    id SERIAL PRIMARY KEY,
    row_label CHAR(1) NOT NULL,
    seat_number INT NOT NULL,
    seat_label VARCHAR(5) UNIQUE NOT NULL, -- e.g. A1, G12, J16
    tier VARCHAR(20) NOT NULL,             -- SILVER | GOLD | PLATINUM
    price_inr NUMERIC(10,2) NOT NULL,
    wing VARCHAR(10) NOT NULL,             -- LEFT | RIGHT
    row_order INT NOT NULL,
    col_order INT NOT NULL
);

CREATE TABLE IF NOT EXISTS catalog.showtimes (
    id SERIAL PRIMARY KEY,
    movie_id INT NOT NULL REFERENCES catalog.movies(id) ON DELETE CASCADE,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    format VARCHAR(20) NOT NULL DEFAULT '2D',
    language VARCHAR(60) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_catalog_showtimes_date ON catalog.showtimes(show_date, show_time);
CREATE INDEX IF NOT EXISTS idx_catalog_showtimes_movie ON catalog.showtimes(movie_id);
