-- Database design for the attendance report (Cloudflare D1 / SQLite).
-- Today the pages keep this same data in the browser (localStorage). When you
-- add a Worker and a D1 database, create the tables with:
--   npx wrangler d1 execute attendance --remote --file=schema.sql
CREATE TABLE IF NOT EXISTS users (
  id TEXT PRIMARY KEY,
  role TEXT NOT NULL CHECK (role IN ('teacher','student')),
  name TEXT NOT NULL,
  username TEXT NOT NULL UNIQUE,
  pw TEXT NOT NULL
);
-- One row per attendance table (the "School Attendance Report" form).
CREATE TABLE IF NOT EXISTS sheets (
  id TEXT PRIMARY KEY,
  teacher_id TEXT NOT NULL,
  teacher TEXT,
  classroom TEXT,
  course TEXT,
  week TEXT                         -- Monday of the week, YYYY-MM-DD
);
-- The numbered rows (NO / Name) of a table.
CREATE TABLE IF NOT EXISTS sheet_rows (
  id TEXT PRIMARY KEY,
  sheet_id TEXT NOT NULL,
  position INTEGER NOT NULL,
  name TEXT NOT NULL DEFAULT ''
);
-- One mark per row per day: P = present, A = absent.
CREATE TABLE IF NOT EXISTS marks (
  row_id TEXT NOT NULL,
  day TEXT NOT NULL CHECK (day IN ('mon','tue','wed','thu','fri','sat')),
  status TEXT NOT NULL CHECK (status IN ('P','A')),
  PRIMARY KEY (row_id, day)
);
CREATE INDEX IF NOT EXISTS idx_sheets_teacher ON sheets(teacher_id);
CREATE INDEX IF NOT EXISTS idx_rows_sheet ON sheet_rows(sheet_id);
