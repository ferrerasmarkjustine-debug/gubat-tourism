# Gubat Tourism Portal

Official Municipal Tourism Web Application for **Gubat, Sorsogon** built with Laravel, Bootstrap 5, and Vite.

---

## Team Setup Guide (XAMPP + MySQL + GitHub)

Follow these steps after cloning or pulling the repository so you get the full application, uploaded images, and live database data.

### 1. Clone / Pull the Latest Code
```bash
git clone <https://github.com/ferrerasmarkjustine-debug/gubat-tourism.git>
cd gubat-tourism
# Or if you already cloned it:
git pull origin new-code-backup
```

### 2. Install PHP & Frontend Dependencies
```bash
composer install
npm install
npm run build
```

### 3. Configure `.env`
Copy `.env.example` to `.env` and generate the Laravel app key:
```bash
copy .env.example .env
php artisan key:generate
```
Make sure the database section in `.env` matches your XAMPP MySQL setup:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=gubat_tourism
DB_USERNAME=root
DB_PASSWORD=
```

### 4. Import the SQL Database in XAMPP phpMyAdmin
1. Open **XAMPP Control Panel** and start **Apache** and **MySQL**.
2. Open [http://localhost/phpmyadmin](http://localhost/phpmyadmin) in your browser.
3. Click **Import** (top menu) — `database/gubat_tourism.sql` already includes `CREATE DATABASE IF NOT EXISTS gubat_tourism`.
   *(Alternatively, create a database named `gubat_tourism`, select it, and then click **Import**.)*
4. Click **Choose File** and select `database/gubat_tourism.sql`.
5. Scroll down and click **Import** / **Go**.

### 5. Run the Website
```bash
php artisan serve
```
Then open [http://127.0.0.1:8000](http://127.0.0.1:8000).
