import { env } from "../config/env.js";
export async function embed(text: string): Promise<number[]> {
 const response = await fetch(`${env.OLLAMA_URL}/api/embeddings`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ model: env.OLLAMA_EMBED_MODEL, prompt: text }) });
 if (!response.ok) throw new Error(`Ollama embedding error: ${response.status} ${await response.text()}`);
 const data = await response.json() as { embedding: number[] };
 if (!Array.isArray(data.embedding) || data.embedding.length !== env.VECTOR_DIMENSIONS) throw new Error(`Embedding dimension mismatch. Expected ${env.VECTOR_DIMENSIONS}; received ${data.embedding?.length}`);
 return data.embedding;
}
export async function generate(prompt: string): Promise<string> {
 const response = await fetch(`${env.OLLAMA_URL}/api/chat`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ model: env.OLLAMA_CHAT_MODEL, stream: false, messages: [{ role: "user", content: prompt }] }) });
 if (!response.ok) throw new Error(`Ollama chat error: ${response.status} ${await response.text()}`);
 const data = await response.json() as { message?: { content?: string } };
 return data.message?.content?.trim() || "The AI model returned an empty response.";
}
