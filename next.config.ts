import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // يُفعَّل وضع standalone عند البناء لـ Docker فقط، بينما يعمل البناء الافتراضي مع Vercel و next start
  output: process.env.NEXT_OUTPUT === "standalone" ? "standalone" : undefined,
  // ضمان عرض صور مجلد public/ بكفاءة على جميع بيئات الاستضافة دون تبعيات إضافية
  images: {
    unoptimized: true,
  },
};

export default nextConfig;
