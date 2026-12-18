-- Wallet Service Schema
CREATE TABLE IF NOT EXISTS wallet.accounts (
    user_id INT PRIMARY KEY,
    balance_inr NUMERIC(10,2) NOT NULL DEFAULT 0.00 CHECK (balance_inr >= 0),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS wallet.transactions (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    amount_inr NUMERIC(10,2) NOT NULL,
    tx_type VARCHAR(30) NOT NULL,       -- TOPUP | BOOKING_DEBIT | REFUND
    method VARCHAR(40) NOT NULL,        -- MOCK_UPI | MOCK_CARD | WALLET
    reference_id VARCHAR(100),
    description TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_wallet_tx_user ON wallet.transactions(user_id, created_at DESC);
