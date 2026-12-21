-- +goose Up
-- +goose StatementBegin
DO $$
BEGIN
    IF to_regtype('cars.card_status') IS NULL THEN
        CREATE TYPE cars.card_status AS ENUM ('active', 'sold', 'archived');
    END IF;
END $$;
-- +goose StatementEnd
ALTER TABLE cars.car ADD COLUMN IF NOT EXISTS card_status cars.card_status NOT NULL DEFAULT 'active';

-- +goose Down
ALTER TABLE cars.car DROP COLUMN card_status;
DROP TYPE cars.card_status;
