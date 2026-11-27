# استخدام صورة Python رسمية خفيفة
FROM python:3.11-slim

# تعيين مجلد العمل داخل الحاوية
WORKDIR /app

# نسخ ملف المتطلبات أولاً (لاستغلال التخزين المؤقت)
COPY requirements.txt .

# تثبيت المكتبات
RUN pip install --no-cache-dir -r requirements.txt

# نسخ باقي الملفات
COPY app.py .

# Koyeb سيقوم بتعيين المنفذ تلقائياً عبر متغير البيئة $PORT
# لكننا نستخدم 8000 كمنفذ افتراضي للاختبار المحلي
EXPOSE 8000

# الأمر الذي سيشغل التطبيق عند بدء الحاوية
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]