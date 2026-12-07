import dotenv from "dotenv";
dotenv.config();
import { z } from "zod";
const schema = z.object({ PORT: z.coerce.number().default(4000), CLIENT_ORIGIN: z.string().default("http://localhost:5173"), DATABASE_URL: z.string().min(1), JWT_SECRET: z.string().min(32), JWT_EXPIRES_IN: z.string().default("7d"), UPLOAD_DIR: z.string().default("uploads"), MAX_FILE_MB: z.coerce.number().default(12), OLLAMA_URL: z.string().default("http://localhost:11434"), OLLAMA_CHAT_MODEL: z.string().default("llama3.2"), OLLAMA_EMBED_MODEL: z.string().default("nomic-embed-text"), VECTOR_DIMENSIONS: z.coerce.number().default(768) });
export const env = schema.parse(process.env);
