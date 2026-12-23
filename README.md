# ATF Team Warm-Up – To-Do List Web App

A responsive, account-based task manager built for the **African Technology Forum (ATF) Team Warm-Up** challenge. The project demonstrates practical web development, task organisation, authentication, database integration, and deployment.

Users can create an account, organise work into named lists, and add, search, filter, edit, complete, and delete tasks.

## Project purpose

The aim of this warm-up project is to practise building and deploying a useful web application while strengthening practical skills in:

- Frontend development with HTML, CSS, and JavaScript.
- User authentication and account-based access.
- Database design and persistent data storage.
- Secure access to user-owned records.
- GitHub collaboration, version control, and deployment.
- Testing and documenting a working application.

## Live application

**Deployment URL:** https://kswisskanopoly.github.io/ATF-Todo-List/

## Source repository

**GitHub:** https://github.com/kswisskanopoly/ATF-Todo-List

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

- **HTML5** for page structure.
- **CSS3** for styling and responsive breakpoints.
- **Vanilla JavaScript** for application logic and browser interactions.
- **Supabase JavaScript client v2** (loaded from jsDelivr) for authentication and PostgreSQL data storage.
- **Supabase Row Level Security (RLS)** policies to restrict task-list records to their owner.
- **GitHub Pages** for static hosting and deployment.

## How the app works

1. A user registers or signs in with an email address and password.
2. The app loads the task lists and tasks belonging to that authenticated account.
3. The user creates task lists to organise different activities or projects.
4. Tasks can be added, assigned due dates and priorities, searched, filtered, edited, completed, or deleted.
5. Supabase stores the data so it remains available when the user signs in again.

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

## Security and privacy

- Users should only be able to access their own task records.
- Supabase Row Level Security policies are an essential part of the application's data protection.
- Never commit passwords, service-role keys, private API keys, or other privileged credentials to this public repository.
- The frontend publishable/anon key is intended for client-side use; it must be protected by correctly configured database permissions and RLS.
- Use test accounts and non-sensitive sample tasks when demonstrating the application.

## Known issues and limitations

- A Supabase project and the SQL migration are required; the app does not provide offline or local-only storage.
- Email confirmation and password policies depend on the Supabase project's Auth settings.
- The app uses browser prompt/confirm dialogs for renaming, creating, and confirming deletion of lists/tasks.
- GitHub Pages serves a static frontend; database operations require an internet connection.
- If the database migration has not been applied, list loading and list operations will fail until it is run.

## Possible future improvements

These are ideas for future development, not claims that the features are already implemented:

- Improve form validation and replace browser prompt/confirm dialogs with in-app dialogs.
- Add task sorting and clearer overdue-task indicators.
- Add optional task categories and reminders.
- Improve accessibility, keyboard navigation, and screen-reader support.
- Add automated tests for important task and authentication workflows.
- Improve user-facing error messages and loading states.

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

No license has been specified for this repository. All rights and reuse permissions should be clarified by the repository owner before redistribution.

---

**Project:** ATF Team Warm-Up – To-Do List Web App  
**Deployment:** https://kswisskanopoly.github.io/ATF-Todo-List/  
**Source:** https://github.com/kswisskanopoly/ATF-Todo-List
