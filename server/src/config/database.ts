import pg from "pg";
import { env } from "./env.js";
export const pool = new pg.Pool({ connectionString: env.DATABASE_URL, max: 15, idleTimeoutMillis: 30000, connectionTimeoutMillis: 5000 });
pool.on("error", (error) => console.error("Unexpected PostgreSQL pool error", error));
