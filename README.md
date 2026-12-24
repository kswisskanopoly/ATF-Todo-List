# ATF Team Warm-Up – To-Do List Web App

A responsive task-management web app created for the **African Technology Forum (ATF) Team Warm-Up** challenge. It demonstrates frontend development, Supabase authentication, account-scoped database access, task and list management, and static deployment.

Users can create an account, organise work into named lists, and add, search, filter, edit, complete, and delete tasks.

## Project purpose and learning outcomes

This project practises:

- HTML, CSS, and vanilla JavaScript frontend development.
- Email/password authentication and session handling.
- Relational database use and persistent storage.
- Account-scoped queries and Row Level Security (RLS).
- GitHub version control and GitHub Pages deployment.
- Testing, troubleshooting, and technical documentation.

## Live application and source code

- **Live application:** https://kswisskanopoly.github.io/ATF-Todo-List/
- **Source repository:** https://github.com/kswisskanopoly/ATF-Todo-List

## Quick walkthrough

1. Open the live application over HTTPS.
2. Create an account or sign in with an existing account.
3. If email confirmation is enabled, confirm the address using the email sent by Supabase.
4. Select **＋ New list** and create a named list.
5. Select the list, enter a task, and optionally choose a due date and priority.
6. Mark a task complete or pending, or edit or delete it.
7. Search tasks and switch between **All tasks**, **Pending**, and **Completed**.
8. Refresh the page and confirm that your lists and tasks are still available.

Use a test account and non-sensitive sample data when demonstrating the app.

## Features

- Email/password sign-up, sign-in, sign-out, and session persistence through Supabase Auth.
- User-scoped list and task queries.
- Create, rename, select, and delete custom task lists.
- Confirmation before deleting a list; the app deletes that list's tasks first.
- Add tasks with optional due dates and low, medium, or high priority.
- Mark tasks complete or pending, edit task titles, and delete tasks.
- Search tasks and filter by all, pending, or completed status.
- Total, pending, and completed task counters.
- Responsive desktop and mobile layout.
- Status and error messages for account and database operations.

## Technology stack

- **HTML5** – page structure.
- **CSS3** – styling and responsive layout.
- **Vanilla JavaScript** – application and interface logic.
- **Supabase JavaScript client v2** – authentication and PostgreSQL access.
- **Supabase Auth** – user accounts and sessions.
- **Supabase PostgreSQL** – persistent lists and tasks.
- **Supabase Row Level Security (RLS)** – database access control.
- **GitHub Pages** – static HTTPS hosting.

## Database schema and security

The application expects these Supabase tables:

- `public.lists`: `id` (UUID), `user_id` (UUID referencing `auth.users.id`), `name` (text), and `created_at` (timestamp).
- `public.tasks`: `id`, `user_id`, `title`, `completed`, `due_date`, `priority`, `created_at`, and `list_id` (UUID referencing `public.lists.id`).

The application filters list and task queries by the signed-in user's ID. **RLS must also be enabled and correctly configured on both tables.** Frontend filters are not a security boundary. Verify that a user cannot read, insert, update, or delete another user's records by using two separate test accounts.

The SQL file at `supabase/migrations/001_task_lists.sql` creates/configures the current `public.lists` table, adds `list_id` to the existing `public.tasks` table, adds the list relationship, and creates the list RLS policy. It assumes that `public.tasks` already exists with the columns used by the application. Review the SQL and back up important data before running it. It does not replace the need to verify the task-table RLS policies.

**Important:** The current application uses `public.lists`, not the older `public.task_lists` table name. Do not run an obsolete schema script that creates or targets `public.task_lists`.

The Supabase project URL and publishable/anon key in `index.html` are public browser configuration. A publishable/anon key is designed for client use only when database access is protected by RLS. **Never put a Supabase service-role key, database password, access token, or other privileged secret in `index.html` or this public repository.**

## Local setup and development

### Prerequisites

- A GitHub account and Git.
- A Supabase project.
- A modern browser.
- Python 3 (for the simple local static server), or another static HTTP server.

### 1. Get the source code

Clone the repository and enter its folder:

```bash
git clone https://github.com/kswisskanopoly/ATF-Todo-List.git
cd ATF-Todo-List
```

Alternatively, use **Code → Download ZIP** on the GitHub repository page and extract the archive.

### 2. Prepare the Supabase project

1. Create or open a Supabase project at https://supabase.com/dashboard.
2. Confirm that the project has the `public.tasks` table and the columns used by the application: `id`, `user_id`, `title`, `completed`, `due_date`, `priority`, and `created_at`.
3. Open the Supabase SQL Editor and review `supabase/migrations/001_task_lists.sql` from this repository.
4. Back up any important database data, then run the migration if your database needs the current `public.lists` table and `tasks.list_id` relationship.
5. In **Authentication → URL Configuration**, configure the site and redirect URLs for the local address you use and the deployed GitHub Pages address.
6. In **Authentication → Providers**, confirm that Email authentication is enabled. Decide whether email confirmation is required for your project.
7. In **Table Editor / Policies**, verify that RLS is enabled and that suitable policies restrict both `public.lists` and `public.tasks` to their owning authenticated user. Test with two accounts before using real data.

Do not assume that creating the tables alone makes them secure. Confirm the policies in the Supabase dashboard.

### 3. Configure the browser client

1. In the Supabase dashboard, open **Project Settings → API** (or the project's API keys page).
2. Copy the project URL and the publishable key (or legacy anon key).
3. In `index.html`, locate `SUPABASE_URL` and `SUPABASE_KEY` near the start of the script.
4. Set those two constants to your own project's URL and publishable/anon key.
5. Do not use the service-role key in the browser.

The current repository contains the configuration for its connected Supabase project. Replace it only when intentionally connecting a different Supabase project.

### 4. Run the app locally

From the repository root, start Python's built-in static server:

```bash
python -m http.server 8000
```

Then open:

```text
http://localhost:8000
```

If your system uses the `python3` command, run `python3 -m http.server 8000` instead. Stop the server with **Ctrl+C** in the terminal.

No package installation, compilation, bundler, or application server is required. The Supabase JavaScript client is loaded from jsDelivr, so an internet connection is required.

### 5. Verify the local app

1. Create a test account or sign in.
2. Create a list and add a sample task.
3. Edit the task, toggle its completed state, and delete a disposable test task.
4. Create, rename, and delete a disposable test list.
5. Test search, status filters, and the task counters.
6. Refresh the page and confirm that data persists.
7. Sign out, then sign in with a second test account and confirm that the first account's records are not visible.

## Testing and current project status

The published ATF evaluation reported **96.7%**. It awarded full marks for HTTPS deployment, authentication and sessions, list management, item management, server storage/account separation, and password/secret handling. The evaluator identified documentation completeness as the improvement area.

The project has previously been checked for list creation, renaming, deletion, task creation, and Supabase persistence. Re-run the local verification steps above after changing the database, client configuration, or application code. Do not treat a successful page load alone as proof that authentication, RLS, and every database operation work.

## Hosting and deployment

The app is deployed on GitHub Pages over HTTPS:

https://kswisskanopoly.github.io/ATF-Todo-List/

The current deployment uses the repository's `main` branch and the root `index.html` entry point.

To publish a change:

1. Commit or merge the change into `main`.
2. In GitHub, open **Settings → Pages** and confirm the publishing source is the `main` branch and `/(root)` folder.
3. Wait for the Pages deployment workflow to finish successfully.
4. Open the live URL and test sign-in, list operations, and task operations.

GitHub Pages serves the static frontend; Supabase provides authentication and database services.

## Known issues, limitations, and troubleshooting

These are known dependencies and limitations to check; they are not a claim that every deployment currently has a fault.

| Symptom or limitation | What to check |
|---|---|
| The app cannot connect to Supabase | Confirm the project URL and publishable/anon key in `index.html`, check your internet connection, and confirm the Supabase project is active. |
| Sign-up succeeds but sign-in is not available yet | If email confirmation is enabled, open the confirmation email and verify the address before signing in. Check Supabase Auth settings and email delivery. |
| A list or task operation returns a database error | Confirm the expected table and column names, the `tasks.list_id` relationship, and the relevant RLS policies. Read the status message shown by the app. |
| A user sees no lists or tasks | Confirm that the user is signed into the intended account and that records have the matching `user_id`. Check the RLS policies and selected list. |
| The page does not load the Supabase client | Check the browser's internet connection and whether the jsDelivr script can load. The client library is loaded from a CDN. |
| Local testing works but the published site does not | Check GitHub Pages deployment status, the published branch/folder, and the Supabase Auth site/redirect URL configuration. |
| Native browser dialogs appear | The app currently uses `prompt()` and `confirm()` for editing and destructive actions. These are functional but could be replaced with accessible in-app dialogs. |

Additional limitations:

- A Supabase project and internet connection are required; this is not an offline application.
- Email confirmation, password rules, and email delivery depend on the Supabase project configuration.
- The app is a static frontend and does not include a custom backend server.
- The app depends on the Supabase JavaScript client being available from jsDelivr.
- Database schema or RLS misconfiguration can prevent data operations or expose data if policies are too permissive; test account separation before real use.
- No automated test suite is currently documented in this repository.

## Possible future improvements

These are proposed enhancements, not features claimed to be implemented:

- Replace browser prompt/confirm dialogs with accessible in-app dialogs.
- Add task sorting and clearer overdue indicators.
- Improve keyboard navigation, screen-reader support, validation, and error handling.
- Add automated tests for authentication, list management, task workflows, and account isolation.

## Project structure

```text
.
├── index.html
├── README.md
└── supabase/
    └── migrations/
        └── 001_task_lists.sql
```

## License

No license has been specified for this repository. Reuse and redistribution permissions should be clarified by the repository owner before reuse.
