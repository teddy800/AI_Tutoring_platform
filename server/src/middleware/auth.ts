import type { Request, Response, NextFunction } from "express";
import jwt from "jsonwebtoken";
import { env } from "../config/env.js";
export function authenticate(req: Request, res: Response, next: NextFunction) {
 const header = req.headers.authorization; const token = header?.startsWith("Bearer ") ? header.slice(7) : undefined;
 if (!token) return res.status(401).json({ message: "Authentication required" });
 try { req.user = jwt.verify(token, env.JWT_SECRET) as Express.UserPayload; return next(); }
 catch { return res.status(401).json({ message: "Invalid or expired token" }); }
}
export function authorize(...roles: Array<"student" | "lecturer" | "admin">) {
 return (req: Request, res: Response, next: NextFunction) => {
  if (!req.user) return res.status(401).json({ message: "Authentication required" });
  if (!roles.includes(req.user.role)) return res.status(403).json({ message: "Insufficient permissions" });
  next();
 };
}
