import { createApp, h } from 'vue'
import { createInertiaApp } from '@inertiajs/vue3'
import MainLayout from '@/Layouts/MainLayout.vue'

createInertiaApp({
    title: (title) => `${title} - Smart Hub System`,
    resolve: (name) => {
        // Jika Anda jadi memindahkan Auth/Login.vue ke luar folder Pages,
        // ubah glob di bawah ini menjadi import.meta.glob('./**/*.vue', { eager: true })
        const pages = import.meta.glob('./**/*.vue', { eager: true })
        let page = pages[`./${name}.vue`]

        if (!page) {
            throw new Error(`Page not found: ./Pages/${name}.vue`)
        }

        // PENYESUAIAN LAYOUT: 
        // Jangan terapkan MainLayout untuk halaman yang berawalan 'Auth/'
        if (name.startsWith('Auth/')) {
            // Biarkan menggunakan layout bawaannya sendiri (jika ada) atau tanpa layout
            page.default.layout = page.default.layout || undefined;
        } else {
            // Terapkan MainLayout untuk halaman lain (Dashboard, Users, dll) 
            // jika tidak mendefinisikan layout secara spesifik di dalam file Vue-nya
            if (page.default.layout === undefined) {
                page.default.layout = MainLayout;
            }
        }

        return page
    },
    setup({ el, App, props, plugin }) {
        createApp({ render: () => h(App, props) })
            .use(plugin)
            .mount(el)
    },
})