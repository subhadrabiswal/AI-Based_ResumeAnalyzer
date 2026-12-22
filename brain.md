# Manual Steps — AI Resume Analyzer Database Setup

## Exact Environment Variable Name

```text
DATABASE_URL
```

---

## Step 1: Create your `.env` file (on your computer)

1. In your project folder, make a copy of `.env.example` and rename the copy to `.env`.
2. Open `.env` and replace the placeholder with your **new Supabase Session pooler connection string**:

```env
DATABASE_URL=postgresql://USER:PASSWORD@HOST:5432/postgres?sslmode=require
```

*(Where to find it: Supabase Dashboard → **Connect** button at the top → **Session pooler** tab → copy the URI.)*

> Never share `.env` or upload it to GitHub. Your `.gitignore` file already ignores `.env`.

---

## Step 2: Run and test on your computer

1. (Only if needed on a new computer or virtual environment) install the packages:

```bash
pip install -r requirements.txt
```

2. Test the database connection:

```bash
python db_connect.py
```

You should see: `Connected to PostgreSQL successfully!`

3. Start the app:

```bash
streamlit run main.py
```

4. Try analyzing a resume and then open the **HISTORY** tab to confirm it saves and loads from your new Supabase database.

*(Note: The `analysis_results` table has already been created and tested in your new Supabase database.)*

---

## Step 3: Check Git before pushing

Run this command before you commit or push:

```bash
git status
```

Make sure `.env` does **NOT** appear in the list of files to commit. Only commit code files like `main.py`, `db_connect.py`, `requirements.txt`, `.gitignore`, `.env.example`, and `brain.md`.

---

## Step 4: Add the variable in your hosting platform

When deploying your app, add this environment variable in your host's settings (for example, Project Settings → Environment Variables or Secrets):

- **Name:** `DATABASE_URL`
- **Value:** Your Supabase Session pooler connection string (same one from `.env`)

Then redeploy or restart your app so it reads the new variable.

---

## Step 5: Important Security Reminders

1. **Change your Supabase password later:** Because the new Supabase password was pasted into chat, it is safer to reset it in **Supabase Dashboard → Project Settings → Database → Reset database password**, then update `DATABASE_URL` in your `.env` and hosting settings.
2. **Old local passwords in Git:** Your earlier backup commit (`1e58d0a`) still contains old local passwords in git history, and `.vscode/settings.json` still has your old local MySQL password (it was left unchanged as requested). If this GitHub repository is public, make it private or remove/rotate those old local passwords.

