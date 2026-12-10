# دليل تنزيل ونشر منصة «شارع آمن، طفل آمن»

هذا المشروع جاهز بالكامل للنشر العام على استضافة دائمة مجانية أو خاصة، مع الحفاظ على جميع الصفحات والدروس والألعاب (7) والحكايات (5) وقسم «شاهد وتعلّم» (11 فيديو حقيقي + نشاطان تفاعليان) والاختبار الشامل وحفظ التقدم.

> **ما الذي يعمل بدون قاعدة بيانات؟**
> يعمل الموقع التعليمي كاملًا، ويُحفظ تقدّم الطفل (الفئة العمرية، النقاط، المستويات، الشارات، قائمة تحقق الأهل) محليًا على جهاز المستخدم.
>
> **ما الذي يحتاج إلى قاعدة بيانات PostgreSQL؟**
> نظام صفوف المعلمين فقط (إنشاء الصفوف، رموز الطلاب المستعارة، تعيين الأنشطة، وحفظ نتائج الاختبارات للصف). وعند عدم ضبط `DATABASE_URL` يعرض ركن المعلمين رسالة واضحة دون أي تعطل في الموقع.

---

## الطريقة الأولى: النشر المجاني على Vercel (موصى بها — رابط ثابت عام)

### 1. رفع المشروع إلى GitHub (مستودع Public أو Private)
1. فك ضغط ملف `shari3-amin-project.zip` على جهازك.
2. أنشئ حسابًا مجانيًا على [github.com](https://github.com) واضغط **New repository**.
3. اختر اسمًا للمستودع مثل `shari3-amin` (يمكنك جعله **Public** أو **Private**)، ثم اضغط **Create repository**.
4. من داخل مجلد المشروع، نفّذ الأوامر التالية:
   ```bash
   git init
   git add -A
   git commit -m "نشر منصة شارع آمن، طفل آمن"
   git branch -M main
   git remote add origin https://github.com/USERNAME/shari3-amin.git
   git push -u origin main
   ```
   *(استبدل `USERNAME` باسم حسابك في GitHub).*

### 2. نشر الموقع على Vercel
1. افتح [vercel.com](https://vercel.com) وسجّل الدخول باستخدام حساب GitHub.
2. اضغط **Add New → Project** ثم اختر مستودع `shari3-amin` واضغط **Import**.
3. اضغط **Deploy**. خلال دقائق ستحصل على رابط عام ثابت مثل:
   `https://shari3-amin.vercel.app`
4. يمكنك لاحقًا ربط نطاق خاص (مثل `shari3-amin.ps`) من **Settings → Domains**.

### 3. تفعيل قاعدة البيانات لنظام المعلمين (اختياري ومجاني عبر Neon)
1. أنشئ حسابًا مجانيًا على [neon.tech](https://neon.tech) وأنشئ مشروع PostgreSQL جديدًا.
2. افتح **SQL Editor** داخل Neon، وانسخ محتوى ملف `scripts/init-db.sql` وشغّله لإنشاء الجداول الأربعة (`classes`, `students`, `assignments`, `quiz_results`).
   - أو عبر الطرفية من جهازك:
     ```bash
     npx drizzle-kit push --dialect=postgresql --schema=./src/db/schema.ts --url="YOUR_DATABASE_URL" --force
     ```
3. انسخ رابط الاتصال (`Connection string` الذي يبدأ بـ `postgresql://`).
4. في لوحة Vercel لمشروعك: اذهب إلى **Settings → Environment Variables** وأضف:
   - الاسم: `DATABASE_URL`
   - القيمة: رابط الاتصال الذي نسخته من Neon
   - (اختياري) لإخفاء تنزيل الكود المصدري بعد النشر العام، أضف `DISABLE_SOURCE_EXPORT` بالقيمة `true`.
5. أعد النشر (**Redeploy**) من تبويب **Deployments**.

> **تنبيه أمني مهم:** احتفظ بـ `DATABASE_URL` وأي مفاتيح أو رموز وصول خاصة بك، ولا تشاركها في المحادثات العامة أو المستودعات المفتوحة.

---

## الطريقة الثانية: النشر المباشر عبر Vercel CLI من جهازك

```bash
npm i -g vercel
vercel login
vercel --prod
```
أو شغّل السكربت التفاعلي:
```bash
bash scripts/deploy-vercel.sh
```

---

## الطريقة الثالثة: النشر على خادم خاص (Docker)

```bash
docker compose up -d --build
```
يشغّل هذا الأمر قاعدة بيانات PostgreSQL مع التطبيق تلقائيًا على المنفذ `3000` ويطبّق مخطط الجداول عند التشغيل.

---

## التشغيل المحلي للتجربة

```bash
npm ci
cp .env.example .env
npm run build
npm start
```
ثم افتح `http://localhost:3000`.

---

## محتويات حزمة النشر

| الملف | الوظيفة |
|---|---|
| `src/` | جميع صفحات الموقع، المكوّنات، المحتوى التعليمي، وواجهات API |
| `public/images/` | المشاهد المصوّرة الخمسة الخاصة بالمنصة |
| `vercel.json` | إعدادات النشر على Vercel |
| `scripts/init-db.sql` | ملف SQL جاهز لإنشاء جداول قاعدة البيانات مباشرة |
| `scripts/start-with-db.sh` | سكربت تشغيل الحاوية وتطبيق مخطط قاعدة البيانات |
| `scripts/deploy-vercel.sh` | سكربت نشر تفاعلي على Vercel |
| `Dockerfile` و `docker-compose.yml` | حزمة النشر عبر Docker على أي خادم |
| `.env.example` و `.gitignore` | نموذج متغيرات البيئة وقائمة الملفات المستثناة من الرفع |
