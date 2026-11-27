from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    return {"message": "مرحباً! خادم سراج يعمل بنجاح على Koyeb."}

@app.get("/health")
def health_check():
    # هذا هو المسار الذي سيتم استدعاؤه دورياً لإبقاء التطبيق مستيقظاً
    return {"status": "ok"}