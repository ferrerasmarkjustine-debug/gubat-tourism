# Composer Guide (`composer install`) — Gubat Tourism Portal

This guide explains **what `composer install` does**, **why our team needs to run it**, and **exact steps to run it** after cloning or pulling updates from GitHub.

---

## What Is `composer install` and What Is Its Purpose?

1. **Downloads Laravel & PHP Packages (`/vendor` folder)**
   - Our project depends on Laravel (`laravel/framework`) and dozens of PHP helper libraries.
   - Because the `vendor/` folder contains thousands of files, `.gitignore` excludes it from GitHub to keep the repository fast and lightweight.
   - Running `composer install` builds that `vendor/` folder on your computer so the website can run.

2. **Keeps Every Team Member on the Exact Same Library Versions**
   - `composer.lock` records the **exact tested version** of every PHP package (for example, `laravel/framework v11.57.2`, which patches the `CVE-2026-114509` security vulnerability).
   - `composer install` reads `composer.lock` and installs those **exact versions** on every member's PC, preventing *"it works on my laptop, but crashes on yours"* bugs.

3. **Regenerates the PHP Autoloader**
   - It updates `vendor/autoload.php` and runs Laravel package discovery (`php artisan package:discover`) so controllers, models, and packages load properly.

---

## When Should You Run `composer install`?

Run it whenever:
- You just **cloned** the project for the first time.
- You ran **`git pull`** and saw `composer.lock` or `composer.json` changed.
- You see an error like `Failed to open stream: No such file or directory ... vendor/autoload.php` or a missing class error.

---

## How to Run `composer install`

1. Open a terminal inside the project folder:
   ```powershell
   cd c:\xampp\htdocs\gubat-tourism
   ```
2. Run:
   ```powershell
   composer install
   ```
3. Clear Laravel caches afterward (recommended after pulling updates):
   ```powershell
   php artisan optimize:clear
   ```

> **Important (`composer install` vs `composer update`):**
> - **Teammates:** Always run **`composer install`** (safe — uses the exact versions in `composer.lock`).
> - **Maintainer updating packages/security patches only:** Run **`composer update`**, test the site, then commit and push the updated `composer.lock` to GitHub so teammates can run `composer install`.

---

## Quick Troubleshooting

- **`'composer' is not recognized`:** Install Composer from [getcomposer.org](https://getcomposer.org/download/) and point it to `C:\xampp\php\php.exe`, then reopen your terminal.
- **Extension errors (e.g. `ext-zip`, `ext-fileinfo`, `ext-gd`):** Open XAMPP Control Panel → **Apache Config** → **`PHP (php.ini)`**, remove the `;` before the needed extension (e.g. `extension=zip`), save, and restart Apache/terminal.
