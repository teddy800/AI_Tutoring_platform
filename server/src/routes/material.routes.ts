import { Router } from "express";
import multer from "multer";
import path from "node:path";
import fs from "node:fs/promises";
import crypto from "node:crypto";
import pdf from "pdf-parse";
import { env } from "../config/env.js";
import { pool } from "../config/database.js";
import { authenticate, authorize } from "../middleware/auth.js";
import { embed } from "../services/ollama.js";
const router=Router();const uploadDir=path.resolve(env.UPLOAD_DIR);await fs.mkdir(uploadDir,{recursive:true});
const storage=multer.diskStorage({destination:(_req,_file,cb)=>cb(null,uploadDir),filename:(_req,_file,cb)=>cb(null,crypto.randomUUID()+".pdf")});
const upload=multer({storage,limits:{fileSize:env.MAX_FILE_MB*1024*1024},fileFilter:(_req,file,cb)=>cb(null,file.mimetype==="application/pdf"&&path.extname(file.originalname).toLowerCase()===".pdf")});
function splitText(text:string,max=1100,overlap=160){const clean=text.replace(/\s+/g," ").trim();const out:string[]=[];for(let i=0;i<clean.length;i+=max-overlap){const s=clean.slice(i,i+max).trim();if(s)out.push(s);if(i+max>=clean.length)break;}return out;}
router.post("/:courseId",authenticate,authorize("lecturer","admin"),upload.single("file"),async(req,res,next)=>{let savedPath:string|undefined;try{if(!req.file)return res.status(400).json({message:"Upload one PDF file in field 'file'"});savedPath=req.file.path;const course=await pool.query("SELECT lecturer_id FROM courses WHERE id=$1",[req.params.courseId]);if(!course.rows[0]){await fs.unlink(savedPath);return res.status(404).json({message:"Course not found"});}if(req.user!.role!=="admin"&&course.rows[0].lecturer_id!==req.user!.id){await fs.unlink(savedPath);return res.status(403).json({message:"Not your course"});}
const parsed=await pdf(await fs.readFile(savedPath));if(!parsed.text.trim()){await fs.unlink(savedPath);return res.status(422).json({message:"Could not extract text from PDF (scanned PDFs need OCR)"});}
const m=await pool.query("INSERT INTO materials(course_id,uploaded_by,filename,original_name,mime_type,file_size) VALUES($1,$2,$3,$4,'application/pdf',$5) RETURNING *",[req.params.courseId,req.user!.id,req.file.filename,req.file.originalname,req.file.size]);const material=m.rows[0];const pages=parsed.text.split(/\f/);let index=0;for(let p=0;p<pages.length;p++){const chunks=splitText(pages[p]);for(const content of chunks){const vector=await embed(content);await pool.query("INSERT INTO document_chunks(material_id,course_id,page_number,chunk_index,content,embedding) VALUES($1,$2,$3,$4,$5,$6::vector)",[material.id,req.params.courseId,p+1,index++,content,`[${vector.join(",")}]`]);}}
res.status(201).json({material,processed_chunks:index,message:"PDF uploaded and indexed"});}catch(e){if(savedPath)await fs.unlink(savedPath).catch(()=>{});next(e);}});
router.get("/course/:courseId",authenticate,async(req,res,next)=>{try{const r=await pool.query("SELECT id,course_id,original_name,file_size,created_at FROM materials WHERE course_id=$1 ORDER BY created_at DESC",[req.params.courseId]);res.json({materials:r.rows});}catch(e){next(e);}});
export default router;
