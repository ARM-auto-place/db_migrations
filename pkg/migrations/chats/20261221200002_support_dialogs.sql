-- +goose Up
-- Support has one persistent chat per owner. Car-specific chats stay separate.
CREATE UNIQUE INDEX support_chat_owner_unique ON chats.support_chat (user_id);
ALTER TABLE chats.support_chat ADD COLUMN dialog_started_at timestamptz;
ALTER TABLE chats.messages_support ADD COLUMN is_system boolean NOT NULL DEFAULT false;
CREATE TABLE chats.support_participants (
    chat_id uuid NOT NULL REFERENCES chats.support_chat(id) ON DELETE CASCADE,
    user_id uuid NOT NULL,
    last_read_at timestamptz,
    PRIMARY KEY (chat_id, user_id)
);

CREATE VIEW chats.support_history AS
SELECT m.id, l.support_chat_id AS chat_id, m.sender_id, m.client_msg_id,
       m.text, m.sent_at, m.is_system
FROM chats.support_chat_messages l
JOIN chats.messages_support m ON m.id = l.message_id
WHERE m.deleted_at IS NULL;

-- +goose Down
DROP VIEW chats.support_history;
DROP TABLE chats.support_participants;
ALTER TABLE chats.messages_support DROP COLUMN is_system;
ALTER TABLE chats.support_chat DROP COLUMN dialog_started_at;
DROP INDEX chats.support_chat_owner_unique;
