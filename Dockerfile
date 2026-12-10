# ---------- مرحلة البناء ----------
FROM node:22-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
ENV NEXT_TELEMETRY_DISABLED=1
ENV NEXT_OUTPUT=standalone
RUN npm run build

# ---------- مرحلة التشغيل ----------
FROM node:22-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV NEXT_TELEMETRY_DISABLED=1
RUN addgroup -S nextjs && adduser -S nextjs -G nextjs

# Public + البناء المستقل
COPY --from=builder /app/public ./public
COPY --from=builder --chown=nextjs:nextjs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nextjs /app/.next/static ./.next/static
# حذف ملفات البيئة المحلية — الإعدادات تأتي من بيئة التشغيل (docker-compose / Vercel)
RUN rm -f .env .env.local .env.production .env.development

# التبعيات + إعدادات Drizzle لتطبيق المخطط تلقائيًا
COPY --from=builder /app/package*.json ./
COPY --from=builder /app/drizzle.config.json ./
COPY --from=builder /app/src/db ./src/db
COPY --from=builder /app/scripts/start-with-db.sh ./start-with-db.sh
RUN npm ci && chmod +x start-with-db.sh

USER nextjs
EXPOSE 3000
ENV PORT=3000
ENV HOSTNAME=0.0.0.0
CMD ["./start-with-db.sh"]
