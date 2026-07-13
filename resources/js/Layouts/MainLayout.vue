<template>
  <div class="flex h-screen bg-gray-100">
    <!-- Sidebar Navigation -->
    <nav class="w-64 bg-gray-900 text-white shadow-lg">
      <div class="p-6">
        <h1 class="text-2xl font-bold">Smart Hub</h1>
      </div>
      <ul class="space-y-2 px-4">
        <li>
          <Link href="/" class="block px-4 py-2 rounded hover:bg-gray-800 transition">
            Dashboard
          </Link>
        </li>
        <li>
          <Link href="/users" class="block px-4 py-2 rounded hover:bg-gray-800 transition">
            Users
          </Link>
        </li>
        <li>
          <Link href="/settings" class="block px-4 py-2 rounded hover:bg-gray-800 transition">
            Settings
          </Link>
        </li>
      </ul>
    </nav>

    <!-- Main Content -->
    <div class="flex-1 flex flex-col overflow-hidden">
      <!-- Header -->
      <header class="bg-white shadow">
        <div class="px-6 py-4 flex justify-between items-center">
          <h2 class="text-xl font-semibold text-gray-800">{{ title }}</h2>
          <div class="flex items-center space-x-4">
            <span class="text-gray-600">Welcome</span>
            <button class="bg-red-600 text-white px-4 py-2 rounded hover:bg-red-700 transition">
              Logout
            </button>
          </div>
        </div>
      </header>

      <!-- Page Content -->
      <main class="flex-1 overflow-auto p-6">
        <slot />
      </main>
    </div>
  </div>
</template>

<script setup>
import { Link } from '@inertiajs/vue3'
import { computed } from 'vue'
import { usePage } from '@inertiajs/vue3'

const page = usePage()
const title = computed(() => page.props.title || 'Smart Hub System')
</script>

<style scoped>
/* Add any component-specific styles here */
</style>