# Smart Hub System - Inertia.js + Vue Setup Guide

Panduan implementasi frontend menggunakan Inertia.js dan Vue 3 untuk Smart Hub System.

## 📋 Apa yang telah dilakukan

### 1. **Dependencies yang ditambahkan**

#### Backend (composer.json)
- `inertiajs/inertia-laravel` - Package Inertia untuk Laravel

#### Frontend (package.json)
- `@inertiajs/vue3` - Inertia adapter untuk Vue 3
- `vue` - Vue 3 framework
- `@vitejs/plugin-vue` - Vite plugin untuk Vue

### 2. **File-file yang dibuat**

#### Konfigurasi
- `vite.config.js` - Konfigurasi Vite dengan Laravel plugin dan Vue support
- `tailwind.config.js` - Konfigurasi Tailwind CSS

#### JavaScript/Vue
- `resources/js/app.js` - Entry point aplikasi Inertia
- `resources/js/Layouts/MainLayout.vue` - Layout utama dengan sidebar dan header
- `resources/js/Pages/Dashboard.vue` - Halaman Dashboard

#### Styles
- `resources/css/app.css` - File CSS dengan Tailwind directives

#### Laravel Backend
- `app/Http/Middleware/HandleInertiaRequests.php` - Middleware untuk handle Inertia requests
- `app/Http/Controllers/DashboardController.php` - Controller untuk Dashboard
- `resources/views/app.blade.php` - Root Blade template
- `routes/web.php` - Web routes configuration

## 🚀 Cara menggunakan

### 1. Install dependencies
```bash
# Install PHP dependencies
composer install

# Install Node dependencies
npm install
```

### 2. Setup environment
```bash
# Copy environment file
cp .env.example .env

# Generate app key
php artisan key:generate

# Run migrations
php artisan migrate
```

### 3. Run development server
```bash
# Terminal 1 - Laravel development server
php artisan serve

# Terminal 2 - Vite development server
npm run dev
```

Atau gunakan script yang sudah ada:
```bash
composer run dev
```

## 📁 Struktur folder

```
resources/
├── js/
│   ├── app.js                 # Entry point
│   ├── Layouts/
│   │   └── MainLayout.vue     # Main layout
│   └── Pages/
│       └── Dashboard.vue      # Dashboard page
└── css/
    └── app.css                # Tailwind CSS
```

## ��� Komponen yang tersedia

### MainLayout.vue
Layout utama dengan:
- Sidebar navigation
- Header dengan user info
- Main content area
- Tailwind CSS styling

### Dashboard.vue
Halaman dashboard dengan:
- Stats cards (Users, Sessions, Status, Last Updated)
- Welcome message

## 🔗 Membuat halaman baru

### 1. Buat Vue component di `resources/js/Pages/`

```vue
<template>
  <div>
    <h1>My Page</h1>
    <p>{{ message }}</p>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const message = ref('Hello from Inertia!')
</script>
```

### 2. Buat controller atau update route

```php
use Inertia\Inertia;

Route::get('/my-page', function () {
    return Inertia::render('MyPage', [
        'data' => 'some data',
    ]);
});
```

## 🔄 Menggunakan Link untuk navigasi

```vue
<template>
  <Link href="/" class="link">Home</Link>
</template>

<script setup>
import { Link } from '@inertiajs/vue3'
</script>
```

## 📝 Tips penting

1. **Props dari Backend** - Data dari Laravel akan otomatis tersedia sebagai props di Vue
2. **Auto-layout** - Set `layout` property di halaman untuk menggunakan layout berbeda
3. **Head management** - Gunakan `@inertiaHead` untuk manage document head
4. **Development** - Gunakan `npm run dev` untuk auto-refresh saat ada perubahan

## 🛠️ Commands yang berguna

```bash
# Build for production
npm run build

# Run tests
composer run test

# Format code
composer run pint

# Run development dengan hot reload
composer run dev
```

## 📚 Resources

- [Inertia.js Documentation](https://inertiajs.com/)
- [Vue 3 Documentation](https://vuejs.org/)
- [Laravel Documentation](https://laravel.com/docs)
- [Tailwind CSS Documentation](https://tailwindcss.com/)

## ✅ Next Steps

1. Install dependencies dengan `composer install && npm install`
2. Run development server dengan `composer run dev`
3. Mulai buat halaman-halaman baru di `resources/js/Pages/`
4. Customize layout sesuai kebutuhan di `resources/js/Layouts/`
5. Add routing di `routes/web.php`
