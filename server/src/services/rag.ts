import { pool } from "../config/database.js";
import { embed, generate } from "./ollama.js";
export type Source = { materialId: string; filename: string; page: number; excerpt: string };
export async function answerFromCourse(courseId: string, question: string): Promise<{ answer: string; sources: Source[] }> {
 const vector = await embed(question); const vectorLiteral = `[${vector.join(",")}]`;
 const result = await pool.query(`SELECT dc.content, dc.page_number, m.id AS material_id, m.original_name, (dc.embedding <=> $2::vector) AS distance FROM document_chunks dc JOIN materials m ON m.id=dc.material_id WHERE dc.course_id=$1 AND dc.embedding IS NOT NULL ORDER BY dc.embedding <=> $2::vector LIMIT 5`, [courseId, vectorLiteral]);
 if (!result.rows.length) return { answer: "I couldn't find processed learning material for this course yet. Please ask your lecturer to upload course PDFs.", sources: [] };
 const sources: Source[] = result.rows.map((r: any) => ({ materialId: r.material_id, filename: r.original_name, page: r.page_number, excerpt: String(r.content).slice(0, 280) }));
 const context = result.rows.map((r: any, i: number) => `[Source ${i+1}: ${r.original_name}, page ${r.page_number}]\n${r.content}`).join("\n\n");
 const prompt = `You are an academic AI tutor. Answer the student's question using ONLY the course excerpts below. If the excerpts do not contain the answer, say that the uploaded materials do not provide enough information. Do not invent facts or citations. Cite supporting sources as [Source 1, page X]. Explain clearly and help the student learn.\n\nCOURSE EXCERPTS:\n${context}\n\nSTUDENT QUESTION: ${question}`;
 return { answer: await generate(prompt), sources };
}
