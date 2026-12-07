import { Router } from "express";
import bcrypt from "bcryptjs";
import jwt from "jsonwebtoken";
import { z } from "zod";
import { pool } from "../config/database.js";
import { env } from "../config/env.js";
import { authenticate } from "../middleware/auth.js";
const router = Router();
const registerSchema = z.object({ full_name: z.string().trim().min(2).max(160), email: z.string().email().max(255), password: z.string().min(8).max(128) });
const loginSchema = z.object({ email: z.string().email(), password: z.string().min(1) });
function tokenFor(user: any) { return jwt.sign({ id: user.id, email: user.email, role: user.role }, env.JWT_SECRET, { expiresIn: env.JWT_EXPIRES_IN as jwt.SignOptions["expiresIn"] }); }
router.post("/register", async (req, res, next) => { try { const p = registerSchema.safeParse(req.body); if (!p.success) return res.status(400).json({ message: "Invalid registration", errors: p.error.flatten() }); const hash = await bcrypt.hash(p.data.password, 12); const r = await pool.query("INSERT INTO users(full_name,email,password_hash,role) VALUES($1,$2,$3,'student') RETURNING id,full_name,email,role,created_at", [p.data.full_name,p.data.email.toLowerCase(),hash]); return res.status(201).json({ user: r.rows[0], token: tokenFor(r.rows[0]) }); } catch (e: any) { if (e.code === "23505") return res.status(409).json({ message: "Email already registered" }); next(e); } });
router.post("/login", async (req, res, next) => { try { const p = loginSchema.safeParse(req.body); if (!p.success) return res.status(400).json({ message: "Invalid login data" }); const r = await pool.query("SELECT id,full_name,email,password_hash,role FROM users WHERE email=$1", [p.data.email.toLowerCase()]); const user = r.rows[0]; if (!user || !(await bcrypt.compare(p.data.password,user.password_hash))) return res.status(401).json({ message: "Email or password is incorrect" }); delete user.password_hash; return res.json({ user, token: tokenFor(user) }); } catch(e) { next(e); } });
router.get("/me", authenticate, async (req, res, next) => { try { const r = await pool.query("SELECT id,full_name,email,role,created_at FROM users WHERE id=$1", [req.user!.id]); if (!r.rows[0]) return res.status(404).json({ message: "User not found" }); return res.json({ user: r.rows[0] }); } catch(e) { next(e); } });
export default router;
