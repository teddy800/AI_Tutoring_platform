import { Router } from "express";
import { pool } from "../config/database.js";
import { authenticate, authorize } from "../middleware/auth.js";
const router=Router();
router.post("/:courseId",authenticate,authorize("student"),async(req,res,next)=>{try{const c=await pool.query("SELECT id FROM courses WHERE id=$1 AND is_published=true",[req.params.courseId]);if(!c.rows[0])return res.status(404).json({message:"Published course not found"});const r=await pool.query("INSERT INTO enrollments(student_id,course_id) VALUES($1,$2) ON CONFLICT(student_id,course_id) DO UPDATE SET status='active' RETURNING *",[req.user!.id,req.params.courseId]);res.status(201).json({enrollment:r.rows[0]});}catch(e){next(e);}});
router.get("/mine",authenticate,authorize("student"),async(req,res,next)=>{try{const r=await pool.query("SELECT e.id enrollment_id,e.status,e.enrolled_at,c.id course_id,c.title,c.course_code,c.description,u.full_name lecturer_name FROM enrollments e JOIN courses c ON c.id=e.course_id JOIN users u ON u.id=c.lecturer_id WHERE e.student_id=$1 AND e.status='active' ORDER BY e.enrolled_at DESC",[req.user!.id]);res.json({enrollments:r.rows});}catch(e){next(e);}});
router.delete("/:courseId",authenticate,authorize("student"),async(req,res,next)=>{try{const r=await pool.query("UPDATE enrollments SET status='dropped' WHERE student_id=$1 AND course_id=$2 AND status='active' RETURNING id",[req.user!.id,req.params.courseId]);if(!r.rows[0])return res.status(404).json({message:"Active enrollment not found"});res.json({message:"Course dropped"});}catch(e){next(e);}});
export default router;
