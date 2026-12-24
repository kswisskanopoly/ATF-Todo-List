# ATF Team Warm-Up – To-Do List Web App

A responsive task-management web app created for the **African Technology Forum (ATF) Team Warm-Up** challenge. The project demonstrates building, connecting, testing, and deploying a useful web application.

Users can create an account, organise work into named lists, and add, search, filter, edit, complete, and delete tasks.

## Project purpose and learning outcomes

This warm-up project practises:

- Frontend development with HTML, CSS, and JavaScript.
- User authentication and account-based access.
- Database design and persistent data storage.
- Secure access to user-owned records.
- GitHub version control and GitHub Pages deployment.
- Testing, troubleshooting, and technical documentation.

## Live application and source

- **Deployment:** https://kswisskanopoly.github.io/ATF-Todo-List/
- **Source repository:** https://github.com/kswisskanopoly/ATF-Todo-List

## Quick walkthrough

1. Open the live application.
2. Create an account or sign in.
3. Create a named task list using **＋ New list**.
4. Select a list, add a task, and optionally set its due date and priority.
5. Mark tasks complete or pending; edit or delete tasks.
6. Use search and status filters.
7. Refresh the page and confirm saved lists and tasks load again.

Use a test account and non-sensitive sample data when demonstrating the app.

## Features

- Email/password sign-up and sign-in with Supabase Auth.
- User-scoped task and list queries.
- Create, rename, select, and delete custom task lists.
- Confirmation before deleting a list; its associated tasks are deleted with it.
- Add tasks with due date and low, medium, or high priority.
- Mark tasks complete or pending; edit and delete tasks.
- Search tasks and filter by all, pending, or completed.
- Responsive desktop and mobile layout.

## Technology stack

- **HTML5** for page structure.
- **CSS3** for styling and responsive layout.
- **Vanilla JavaScript** for application logic.
- **Supabase JavaScript client v2** for authentication and PostgreSQL access.
- **Supabase Row Level Security (RLS)** for database access control.
- **GitHub Pages** for static hosting.

## Database schema and security

The current application uses these existing Supabase tables:

- `public.lists`: `id` (UUID), `user_id` (UUID), `name` (text), and `created_at`.
- `public.tasks`: includes `id`, `user_id`, `title`, `completed`, `due_date`, `priority`, `created_at`, and `list_id` (UUID referencing `public.lists.id`).

The app filters list and task operations by the authenticated user's ID. Configure and test RLS policies so users can only read and modify their own lists and tasks. RLS—not the frontend—is the security boundary.

**Important:** The older `supabase/migrations/001_task_lists.sql` file used a separate `task_lists` table and is obsolete. Do not run that old version against the current database. The current app uses `public.lists`. The migration file has been updated to match the current table name.

The Supabase project URL and publishable/anon key in the frontend are public client configuration. Never put a Supabase service-role key, password, or other privileged credential in browser code or this public repository.

## Local setup

1. Clone or download this repository.
2. Use a Supabase project with the schema described above.
3. Review `supabase/migrations/001_task_lists.sql` before applying it. It is an idempotent list-table setup for the current `public.lists` schema; back up your database before making schema changes.
4. Confirm the Supabase project URL and publishable/anon key in the constants near the top of `index.html`. Never use a service-role key in the browser.
5. Serve the repository root with a static HTTP server, for example `python -m http.server 8000`, and open `http://localhost:8000`.
6. Register or sign in. If email confirmation is enabled in Supabase, confirm the email before signing in.

No build step or server-side runtime is required.

## Testing and current status

The public GitHub Pages deployment is available. The following list-management behaviours have been manually checked in the live app:

- Creating a named list and confirming it remains visible after a page refresh.
- Renaming a list and confirming the new name remains after refresh.
- Deleting a test list and confirming it stays deleted after refresh while the original list remains.

Task creation and Supabase database storage have also been tested. Further useful checks include adding a task to a selected list, switching between lists, and verifying task completion, editing, deletion, search, filters, and account separation.

## Hosting and deployment

The app is hosted on GitHub Pages from the repository's `main` branch, with `index.html` as the entry point.

To publish changes:

1. Commit or merge the updated files to `main`.
2. In GitHub, open **Settings → Pages** and confirm the source is the `main` branch and `/(root)` folder.
3. Wait for the Pages deployment to complete.
4. Open the live URL and test authentication, list operations, and task operations.

## Known limitations

- A configured Supabase project and internet connection are required.
- Email confirmation and password policies depend on Supabase Auth settings.
- The app uses browser prompt/confirm dialogs for list and task actions.
- GitHub Pages hosts only the static frontend; Supabase handles authentication and database operations.
- Database schema or RLS misconfiguration can prevent list and task operations.

## Possible future improvements

These are ideas, not claims that they are already implemented:

- Replace browser prompt/confirm dialogs with accessible in-app dialogs.
- Add task sorting and clearer overdue indicators.
- Improve keyboard navigation, screen-reader support, validation, and error handling.
- Add automated tests for authentication, list management, and task workflows.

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

No license has been specified for this repository. Reuse permissions should be clarified by the repository owner before redistribution.
