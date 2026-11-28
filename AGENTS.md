# Project Architecture Rules

- Keep AI prompts and gateway calls inside Supabase Edge Functions; the browser should invoke those functions so gateway credentials stay server-side.
- Keep borrowing contact details as separate columns on `book_borrows` so each request retains its own delivery information and access rules.
- Keep feedback readable publicly while restricting review and comment changes to authenticated users through row-level security, so visitors can browse without being able to write anonymously.