-- +goose Up
-- Existing profiles (including the system bot) have no login credentials.
ALTER TABLE users."user" ADD COLUMN password_hash text;
CREATE UNIQUE INDEX users_email_unique ON users."user" (lower(email)) WHERE password_hash IS NOT NULL;

-- +goose Down
DROP INDEX users.users_email_unique;
ALTER TABLE users."user" DROP COLUMN password_hash;
