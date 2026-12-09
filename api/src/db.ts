import pg from "pg";

export const primary = new pg.Pool({
  connectionString:
    process.env.DATABASE_URL ?? "postgres://chirp:chirp@localhost:5432/chirp",
  max: 10, // at most 10 open connections
});