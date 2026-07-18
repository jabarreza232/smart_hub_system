<template>
  <div class="flex h-screen bg-slate-50 dark:bg-slate-900 font-sans transition-colors duration-300">
    
    <nav class="w-64 bg-slate-900 dark:bg-slate-950 border-r border-transparent dark:border-slate-800 text-slate-300 flex flex-col shadow-2xl z-20 transition-colors duration-300">
      
      <div class="h-20 flex items-center px-6 border-b border-slate-800">
        <div class="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center mr-3 shadow-lg shadow-blue-600/20">
          <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path></svg>
        </div>
        <h1 class="text-xl font-extrabold text-white tracking-tight">Smart Hub</h1>
      </div>

      <div class="flex-1 overflow-y-auto py-6 px-4">
        <p class="px-3 text-xs font-bold text-slate-500 uppercase tracking-wider mb-3">Main Menu</p>
        <ul class="space-y-1.5">
          <li>
            <Link href="/dashboard" :class="['flex items-center px-4 py-3 rounded-xl transition-all duration-200 group', $page.url.startsWith('/dashboard') ? 'bg-blue-600 text-white shadow-md shadow-blue-900/20' : 'hover:bg-slate-800 hover:text-white']">
              <span class="font-medium text-sm">Dashboard</span>
            </Link>
          </li>
          <li v-if="user?.role_id === 1">
            <Link href="/users" :class="['flex items-center px-4 py-3 rounded-xl transition-all duration-200 group', $page.url.startsWith('/users') ? 'bg-blue-600 text-white shadow-md shadow-blue-900/20' : 'hover:bg-slate-800 hover:text-white']">
              <span class="font-medium text-sm">Users</span>
            </Link>
          </li>
        </ul>
        <p class="px-3 text-xs font-bold text-slate-500 uppercase tracking-wider mb-3 mt-8">Preferences</p>
        <ul class="space-y-1.5">
          <li>
            <Link href="/settings" :class="['flex items-center px-4 py-3 rounded-xl transition-all duration-200 group', $page.url.startsWith('/settings') ? 'bg-blue-600 text-white shadow-md shadow-blue-900/20' : 'hover:bg-slate-800 hover:text-white']">
              <span class="font-medium text-sm">Settings</span>
            </Link>
          </li>
        </ul>
      </div>

      <div class="p-4 border-t border-slate-800">
        <div class="flex items-center space-x-3 bg-slate-800/50 p-3 rounded-xl">
          <div class="w-9 h-9 rounded-full bg-blue-500 flex items-center justify-center text-white font-bold text-sm">
            {{ user?.name ? user.name.charAt(0).toUpperCase() : 'U' }}
          </div>
          <div class="flex-1 overflow-hidden">
            <p class="text-sm font-medium text-white truncate">{{ user?.name || 'User' }}</p>
            <p class="text-xs text-slate-400 truncate">{{ user?.role_id === 1 ? 'Administrator' : 'Member' }}</p>
          </div>
        </div>
      </div>
    </nav>

    <div class="flex-1 flex flex-col overflow-hidden">
      
      <header class="bg-white/80 dark:bg-slate-900/80 backdrop-blur-md border-b border-slate-200 dark:border-slate-800 sticky top-0 z-10 transition-colors duration-300">
        <div class="px-6 h-20 flex justify-between items-center">
          <h2 class="text-xl font-bold text-slate-800 dark:text-slate-100 capitalize tracking-tight">{{ title }}</h2>
          <div class="flex items-center">
            <Link href="/logout" method="post" as="button" class="flex items-center px-4 py-2 text-sm font-medium text-slate-600 dark:text-slate-300 bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-xl hover:bg-red-50 hover:text-red-600 dark:hover:bg-red-900/30 dark:hover:text-red-400 transition-all duration-200">
              Logout
            </Link>
          </div>
        </div>
      </header>

      <main class="flex-1 overflow-auto p-4 sm:p-6 lg:p-8">
        <slot />
      </main>
    </div>
  </div>
</template>

<script setup>
import { Link, usePage } from '@inertiajs/vue3'
import { computed, onMounted } from 'vue'
import { useTheme } from '@/Composables/useTheme'

const page = usePage()
const title = computed(() => page.props.title || 'Smart Hub System')
const user = computed(() => page.props.auth?.user)
const { initTheme } = useTheme()

onMounted(() => {
  initTheme()
})
</script>