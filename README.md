# Gmail Intelligence Assistant

An AI-powered email and task management automation system built with n8n, Ollama, PostgreSQL, Gmail API, and Telegram.

The system reads incoming emails, understands their content using a local AI model, extracts actionable tasks, stores them in PostgreSQL, and sends reminders through Telegram.

## Features

- **AI Email Classification:** Automatically classifies emails by category and priority.
- **Task Extraction:** Identifies actionable tasks and their deadlines.
- **Database Storage:** Stores processed emails and extracted tasks in PostgreSQL.
- **Automatic Reminders:** Sends Telegram notifications for upcoming and overdue tasks.
- **Telegram Task Assistant:** Allows users to view and manage tasks through Telegram commands.
- **Local AI Processing:** Uses Ollama with Qwen 2.5 7B for email analysis.

## Tech Stack

| Technology | Purpose |
|---|---|
| n8n | Workflow automation |
| Ollama | Local AI inference |
| Qwen 2.5 7B | Email classification and task extraction |
| PostgreSQL | Data storage |
| Gmail API | Email access |
| Telegram Bot API | Notifications and task management |
| Docker | Local service environment |

## System Architecture

![System Architecture](documentation/architecture/mermaid-diagram.png)

The system consists of three independent but connected automation workflows.

## Automation Workflows

### 1. Gmail Intelligence Workflow

![Gmail Workflow](documentation/workflows/gmail_intelligence_system.png)

This workflow monitors incoming Gmail messages and processes them automatically.

**Process:**

1. Gmail Trigger detects a new email.
2. Email information is extracted and normalized.
3. Ollama analyzes the email using Qwen 2.5 7B.
4. The AI identifies its category, priority, reason, and actionable tasks.
5. Extracted tasks and email details are stored in PostgreSQL.

**Email Classification**

![Email Classification](documentation/screenshots/email-classification.png)

**Extracted Tasks**

![Extracted Tasks](documentation/screenshots/task-extraction.png)

### 2. Automatic Task Reminder Workflow

![Reminder Workflow](documentation/workflows/automatic_task_reminder_system.png)

This workflow checks pending tasks according to their deadlines.

**Process:**

1. A scheduled trigger starts the workflow.
2. PostgreSQL retrieves pending tasks.
3. Tasks are checked for upcoming or overdue deadlines.
4. Telegram sends the appropriate reminder.
5. Reminder history is stored to prevent duplicate notifications.

**Reminder Example**

![Task Reminders](documentation/screenshots/task-reminder.png)

### 3. Telegram Task Assistant Workflow

![Telegram Workflow](documentation/workflows/telegram_task_assistant.png)

This workflow allows users to interact with their tasks through a Telegram bot.

**Available Commands**

| Command | Description |
|---|---|
| `/help` | Display available commands |
| `/tasks` | View all pending tasks |
| `/today` | View tasks due today |
| `/tomorrow` | View tasks due tomorrow |
| `/urgent` | View high-priority tasks |
| `/completed` | View completed tasks |
| `/done ID` | Mark a task as completed |

The bot uses Telegram long polling to receive commands and PostgreSQL to retrieve or update task information.

**Telegram Assistant**

![Telegram Assistant](documentation/screenshots/telegram-assistant.png)

## Database Structure

The system uses PostgreSQL with the following main tables:

| Table | Purpose |
|---|---|
| `processed_emails` | Stores email information and AI classification |
| `extracted_tasks` | Stores extracted tasks, deadlines, priorities, and statuses |
| `task_reminders` | Tracks sent reminders and prevents duplicates |
| `telegram_updates` | Tracks processed Telegram commands |

## Project Structure

```text
gmail-intelligence-assistant/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── workflows/
│   ├── gmail-intelligence.json
│   ├── task-reminder.json
│   └── telegram-task-assistant.json
│
├── database/
│   ├── schema.sql
│   └── sample_queries.sql
│
├── documentation/
│   ├── architecture/
│   │   └── system-architecture.png
│   ├── workflows/
│   │   ├── gmail-workflow.png
│   │   ├── reminder-workflow.png
│   │   └── telegram-workflow.png
│   └── screenshots/
│       ├── email-classification.png
│       ├── extracted-tasks.png
│       ├── telegram-assistant.png
│       ├── task-reminders.png
│       └── executions.png
│
├── config/
│   └── .env.example
│
├── tests/
│   └── test-cases.md
│
└── demo/
    └── demo-link.md
```

## Setup and Configuration

### Requirements

- Docker Desktop
- n8n
- PostgreSQL
- Ollama
- Gmail API credentials
- Telegram Bot Token

### Basic Setup

1. Start Docker Desktop and run n8n.
2. Install and start Ollama.
3. Download the required model:

   ```bash
   ollama pull qwen2.5:7b
   ```

4. Create the PostgreSQL database and tables using `database/schema.sql`.
5. Configure Gmail OAuth2 credentials in n8n.
6. Configure the Telegram Bot API credentials.
7. Import the three workflow JSON files into n8n.
8. Update database connections and other required settings.
9. Activate the workflows.

**Note:** This project runs locally. Scheduled workflows and Telegram polling require the computer, Docker, and n8n to remain running.

## Workflow Execution

![Workflow Executions](documentation/screenshots/executions.png)

Successful workflow executions can be monitored through the n8n Executions interface.

## Demo

Project demonstration video:

[Watch the Gmail Intelligence Assistant Demo](demo/demo-link.md)

## Security

- Never commit Gmail OAuth tokens or client secrets.
- Never expose Telegram bot tokens.
- Keep database credentials private.
- Use `.env.example` for configuration documentation.
- Review exported n8n workflows before publishing.

## Future Improvements

- Better task extraction and deadline detection.
- Retry handling for failed workflow executions.
- Web-based task management dashboard.
- Calendar integration.
- Improved AI-based email understanding.

---

**Gmail Intelligence Assistant** — Turning emails into organized, actionable tasks.
