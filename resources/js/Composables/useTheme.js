import { ref, onMounted, watch } from 'vue'

// State global di luar fungsi agar reaktif di semua komponen
const theme = ref(localStorage.getItem('theme') || 'system')

export function useTheme() {
  
  const applyTheme = (currentTheme) => {
    const isDark = 
      currentTheme === 'dark' || 
      (currentTheme === 'system' && window.matchMedia('(prefers-color-scheme: dark)').matches)

    if (isDark) {
      document.documentElement.classList.add('dark')
    } else {
      document.documentElement.classList.remove('dark')
    }
  }

  // Fungsi untuk mengubah tema
  const setTheme = (newTheme) => {
    theme.value = newTheme
    localStorage.setItem('theme', newTheme)
    applyTheme(newTheme)
  }

  // Inisialisasi awal saat aplikasi dimuat
  const initTheme = () => {
    applyTheme(theme.value)
    
    // Listener jika pengguna memilih 'system' dan mengubah tema di OS mereka
    window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', () => {
      if (theme.value === 'system') applyTheme('system')
    })
  }

  return { theme, setTheme, initTheme }
}