<template>
  <div>
    <h1 class="text-3xl font-bold text-gray-900 mb-6">Dashboard</h1>
    
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-6">
      <!-- Stats Cards -->
      <div class="bg-white rounded-lg shadow p-6">
        <div class="text-gray-500 text-sm font-medium">Total Users</div>
        <div class="text-3xl font-bold text-gray-900 mt-2">{{ stats.users }}</div>
      </div>
      
      <div class="bg-white rounded-lg shadow p-6">
        <div class="text-gray-500 text-sm font-medium">Active Sessions</div>
        <div class="text-3xl font-bold text-gray-900 mt-2">{{ stats.sessions }}</div>
      </div>
      
      <div class="bg-white rounded-lg shadow p-6">
        <div class="text-gray-500 text-sm font-medium">System Status</div>
        <div class="text-3xl font-bold text-green-600 mt-2">Online</div>
      </div>
      
      <div class="bg-white rounded-lg shadow p-6">
        <div class="text-gray-500 text-sm font-medium">Last Updated</div>
        <div class="text-lg font-semibold text-gray-900 mt-2">{{ lastUpdated }}</div>
      </div>
    </div>

    <!-- Main Content Card -->
    <div class="bg-white rounded-lg shadow p-6">
      <h2 class="text-xl font-semibold text-gray-900 mb-4">Welcome to Smart Hub System</h2>
      <p class="text-gray-600">
        This is your dashboard. Start by navigating through the sidebar to manage your system.
      </p>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const stats = ref({
  users: 142,
  sessions: 18,
})

const lastUpdated = ref(new Date().toLocaleString())
</script>

<style scoped>
/* Page-specific styles */
</style>