
-- ==========================================
-- Gmail Intelligence Assistant
-- PostgreSQL Database Schema
-- ==========================================

-- 1. Processed Emails
CREATE TABLE IF NOT EXISTS processed_emails (
    id SERIAL PRIMARY KEY,
    email_id VARCHAR(255) UNIQUE NOT NULL,
    sender TEXT,
    subject TEXT,
    body TEXT,
    received_at TIMESTAMP,
    category VARCHAR(50),
    priority VARCHAR(20),
    reason TEXT,
    has_task BOOLEAN DEFAULT FALSE,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 2. Extracted Tasks
CREATE TABLE IF NOT EXISTS extracted_tasks (
    id SERIAL PRIMARY KEY,
    email_id VARCHAR(255)
        REFERENCES processed_emails(email_id),
    task TEXT NOT NULL,
    deadline DATE,
    priority VARCHAR(20),
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (email_id, task)
);


-- 3. Task Reminders
CREATE TABLE IF NOT EXISTS task_reminders (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL
        REFERENCES extracted_tasks(id),
    reminder_type VARCHAR(30) NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (task_id, reminder_type)
);


-- 4. Telegram Updates
CREATE TABLE IF NOT EXISTS telegram_updates (
    update_id BIGINT PRIMARY KEY,
    chat_id BIGINT,
    command TEXT,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================
-- Indexes for faster queries
-- ==========================================

CREATE INDEX IF NOT EXISTS idx_extracted_tasks_status
ON extracted_tasks(status);

CREATE INDEX IF NOT EXISTS idx_extracted_tasks_deadline
ON extracted_tasks(deadline);

CREATE INDEX IF NOT EXISTS idx_extracted_tasks_priority
ON extracted_tasks(priority);

CREATE INDEX IF NOT EXISTS idx_task_reminders_task_id
ON task_reminders(task_id);

CREATE INDEX IF NOT EXISTS idx_processed_emails_received_at
ON processed_emails(received_at);

-- ==========================================
-- End of Schema
-- ==========================================
