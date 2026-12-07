import type { JwtPayload } from "jsonwebtoken";
declare global { namespace Express { interface UserPayload extends JwtPayload { id: string; email: string; role: "student" | "lecturer" | "admin"; } interface Request { user?: UserPayload; } } }
export {};
