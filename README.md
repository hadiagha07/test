# نامه عذرخواهی 💌

یک صفحه‌ی تک‌صفحه‌ای با طراحی اختصاصی: پاکت‌نامه‌ای که با لمس مهرِ آن باز می‌شود و نامه‌ی عذرخواهی را نشان می‌دهد. کاملاً فارسی، راست‌به‌چپ، و آماده برای دیپلوی خودکار روی Railway از طریق داکر.

## ساختار پروژه

```
apology-project/
├── Dockerfile                       # بیلد ایمیج nginx برای سرو استاتیک
├── .dockerignore
├── nginx/
│   └── default.conf.template        # کانفیگ nginx (پورت را Railway به‌صورت خودکار می‌دهد)
└── public/
    └── index.html                   # کل صفحه (HTML + CSS + JS در یک فایل)
```

## چطور متن را شخصی‌سازی کنم؟

فایل `public/index.html` را باز کن و بخش‌های زیر را ویرایش کن:

- `<div class="title-on-envelope">برای تو</div>` → می‌تونی اسم طرف مقابل رو بذاری.
- داخل `<div class="letter-body">` چهار پاراگراف عذرخواهی هست؛ متن رو با حرف دل خودت جایگزین کن.
- `<p class="letter-signoff">` → امضای پایانی نامه.
- دکمه‌ی `می‌بخشمت` و پیام پاسخ در `<div class="response">` هم قابل تغییرن.

## اجرای محلی (اختیاری، برای تست قبل از دیپلوی)

اگر داکر روی سیستم خودت نصب است:

```bash
docker build -t apology-letter .
docker run -p 8080:8080 apology-letter
```

بعد آدرس `http://localhost:8080` را در مرورگر باز کن.

## دیپلوی روی Railway

1. یک ریپازیتوری گیت جدید بساز و این پوشه را داخلش push کن:

   ```bash
   cd apology-project
   git init
   git add .
   git commit -m "اولین نسخه نامه عذرخواهی"
   git branch -M main
   git remote add origin <آدرس ریپازیتوری گیت‌هاب/گیت‌لب>
   git push -u origin main
   ```

2. وارد [railway.com](https://railway.com/) شو و یک پروژه‌ی جدید بساز.
3. گزینه‌ی **Deploy from GitHub repo** را انتخاب کن و همین ریپازیتوری را وصل کن.
4. چون فایل `Dockerfile` در ریشه‌ی پروژه وجود دارد، Railway به‌طور خودکار آن را تشخیص می‌دهد و با داکر بیلدش می‌کند — نیازی به تنظیم build command نیست.
5. Railway خودش یک متغیر محیطی `PORT` تزریق می‌کند و کانفیگ nginx (که در `nginx/default.conf.template` است) خودکار همان پورت را استفاده می‌کند.
6. بعد از پایان بیلد، از تب **Settings → Networking** یک دامنه‌ی عمومی (Generate Domain) بگیر تا لینک صفحه در اختیارت باشد.

از این به بعد هر بار که به شاخه‌ی `main` پوش کنی، Railway به‌طور خودکار نسخه‌ی جدید را دیپلوی می‌کند.
