<template>
  <div class="p-4 sm:p-6 lg:p-8">
    
    <div class="max-w-4xl mx-auto mb-8">
      <h2 class="text-2xl font-bold text-slate-900 dark:text-slate-100 tracking-tight">System Settings</h2>
      <p class="text-slate-500 dark:text-slate-400 text-sm mt-1">Manage your application preferences and general configurations.</p>
    </div>

    <div class="max-w-4xl mx-auto bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden transition-colors duration-300">
      
      <div class="px-6 py-5 border-b border-slate-100 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-800/50">
        <h3 class="text-lg font-bold text-slate-800 dark:text-slate-100 flex items-center">
          General Preferences
        </h3>
      </div>
      
      <form @submit.prevent="saveSettings" class="p-6 sm:p-8 space-y-8">
        
        <div class="space-y-4">
          <h4 class="text-sm font-bold text-slate-400 dark:text-slate-500 uppercase tracking-wider mb-2">Application</h4>
          <div>
            <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-1.5">Application Name</label>
            <input 
              type="text" 
              v-model="settingsForm.appName"
              class="w-full px-4 py-2.5 border border-slate-200 dark:border-slate-700 rounded-xl bg-slate-50 dark:bg-slate-900 text-slate-500 dark:text-slate-400 cursor-not-allowed outline-none text-sm" 
              readonly 
            />
          </div>
        </div>

        <hr class="border-slate-100 dark:border-slate-700">

        <div class="space-y-4">
          <h4 class="text-sm font-bold text-slate-400 dark:text-slate-500 uppercase tracking-wider mb-2">Appearance</h4>
          <div>
            <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-3">Theme Preference</label>
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
              
              <label 
                @click="setTheme('light')"
                :class="[
                  'relative flex cursor-pointer rounded-xl border p-4 hover:bg-slate-50 dark:hover:bg-slate-700/50 transition-all duration-200',
                  theme === 'light' ? 'border-blue-600 ring-1 ring-blue-600 bg-blue-50/30 dark:bg-blue-900/20' : 'border-slate-200 dark:border-slate-700'
                ]"
              >
                <div class="flex items-center space-x-3">
                  <div class="p-2 bg-amber-100 text-amber-600 rounded-lg">☀️</div>
                  <div>
                    <span class="block text-sm font-semibold text-slate-900 dark:text-slate-100">Light</span>
                  </div>
                </div>
              </label>

              <label 
                @click="setTheme('dark')"
                :class="[
                  'relative flex cursor-pointer rounded-xl border p-4 hover:bg-slate-50 dark:hover:bg-slate-700/50 transition-all duration-200',
                  theme === 'dark' ? 'border-blue-600 ring-1 ring-blue-600 bg-blue-50/30 dark:bg-blue-900/20' : 'border-slate-200 dark:border-slate-700'
                ]"
              >
                <div class="flex items-center space-x-3">
                  <div class="p-2 bg-slate-800 text-slate-300 rounded-lg">🌙</div>
                  <div>
                    <span class="block text-sm font-semibold text-slate-900 dark:text-slate-100">Dark</span>
                  </div>
                </div>
              </label>

              <label 
                @click="setTheme('system')"
                :class="[
                  'relative flex cursor-pointer rounded-xl border p-4 hover:bg-slate-50 dark:hover:bg-slate-700/50 transition-all duration-200',
                  theme === 'system' ? 'border-blue-600 ring-1 ring-blue-600 bg-blue-50/30 dark:bg-blue-900/20' : 'border-slate-200 dark:border-slate-700'
                ]"
              >
                <div class="flex items-center space-x-3">
                  <div class="p-2 bg-slate-100 text-slate-600 rounded-lg">💻</div>
                  <div>
                    <span class="block text-sm font-semibold text-slate-900 dark:text-slate-100">System</span>
                  </div>
                </div>
              </label>
            </div>
          </div>
        </div>

        <div class="pt-6 border-t border-slate-100 dark:border-slate-700 flex justify-end">
          <button type="submit" class="bg-blue-600 text-white px-6 py-2.5 rounded-xl hover:bg-blue-700 font-medium transition shadow-sm text-sm">
            Save Settings
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useTheme } from '@/Composables/useTheme' // Import composable

// Tarik state 'theme' dan fungsi 'setTheme' dari composable
const { theme, setTheme } = useTheme()

const settingsForm = ref({
  appName: 'Smart Hub Management System',
  language: 'en',
  timezone: 'Asia/Jakarta'
})

const saveSettings = () => {
  // Hanya simulasi simpan pengaturan lain (tema sudah tersimpan otomatis lewat setTheme)
  alert('Settings saved successfully!')
}
</script>