# ATF Team Warm-Up – To-Do List Web App

A responsive, account-based task manager built for the ATF Team Warm-Up challenge. Users can create an account, organise work into named lists, and add, search, filter, edit, complete, and delete tasks.

## Features

- Email/password sign-up and sign-in with Supabase Auth.
- Private task data scoped to the authenticated user.
- Create, rename, select, and delete custom task lists.
- Confirmation before deleting a list; deleting a list also deletes its tasks.
- Add tasks with a due date and priority (low, medium, high).
- Mark tasks complete or pending; edit and delete individual tasks.
- Search tasks and filter by all, pending, or completed.
- Responsive layout for desktop and mobile screens.

## Technology stack

- HTML5 for page structure.
- CSS3 for styling and responsive breakpoints.
- Vanilla JavaScript for application logic and browser interactions.
- Supabase JavaScript client v2 (loaded from jsDelivr) for authentication and PostgreSQL data storage.
- Supabase Row Level Security (RLS) policies to restrict task-list records to their owner.
- GitHub Pages for static hosting and deployment.

## Live application

https://kswisskanopoly.github.io/ATF-Todo-List/

## Repository

https://github.com/kswisskanopoly/ATF-Todo-List

## Hosting and deployment

The application is hosted as a static GitHub Pages site from the repository's `main` branch. The entry point is `index.html`; no build step or server-side runtime is required.

To publish changes:
1. Commit or merge the updated files to `main`.
2. In GitHub, open **Settings → Pages** and confirm the source is the `main` branch and `/(root)` folder.
3. Wait for the Pages deployment to complete.
4. Open the live URL above and test sign-in and list/task operations.

## Local setup

1. Clone or download this repository.
2. In the Supabase project, open **SQL Editor**.
3. Run the complete migration in `supabase/migrations/001_task_lists.sql`. This creates the `task_lists` table, enables owner-only RLS policies, adds `list_id` to the existing `tasks` table, and assigns existing tasks to a default list.
4. Confirm the Supabase project URL and publishable (or anon) key in the constants near the top of the script in `index.html`. Never put a Supabase service-role key in browser code.
5. Serve the repository root with any static HTTP server (for example, `python -m http.server 8000`) and open `http://localhost:8000`.
6. Register with an email address and password. If email confirmation is enabled in Supabase, confirm the email before signing in.

## Database expectations

The existing `public.tasks` table is expected to contain the columns used by the app: `id`, `user_id`, `title`, `completed`, `due_date`, `priority`, and `created_at`. Its existing owner-based RLS policies must allow authenticated users to select, insert, update, and delete only their own rows. The migration adds `list_id` and creates the `public.task_lists` table with owner-based RLS policies.

The Supabase project URL and publishable key in the frontend are public client configuration, not privileged secrets. Database security must be enforced by RLS, not by hiding the publishable key.

## Known issues and limitations

- A Supabase project and the SQL migration are required; the app does not provide offline or local-only storage.
- Email confirmation and password policies depend on the Supabase project's Auth settings.
- The app uses browser prompt/confirm dialogs for renaming, creating, and confirming deletion of lists/tasks.
- GitHub Pages serves a static frontend; database operations require an internet connection.
- If the database migration has not been applied, list loading and list operations will fail until it is run.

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

No license has been specified for this repository.
