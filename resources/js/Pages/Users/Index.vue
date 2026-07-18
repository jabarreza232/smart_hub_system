<template>
  <div class="admin-dashboard min-h-screen bg-slate-50 font-sans text-slate-800 p-4 sm:p-6 lg:p-8">
    
    <div class="max-w-7xl mx-auto">
      
      <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-8 gap-4">
        <div>
          <h2 class="text-2xl font-bold text-slate-900 tracking-tight">User Management</h2>
          <p class="text-slate-500 text-sm mt-1">Manage system administrators and members.</p>
        </div>
        <button 
          @click="openAddModal"
          class="bg-blue-600 text-white px-5 py-2.5 rounded-xl hover:bg-blue-700 font-medium transition shadow-sm flex items-center space-x-2 text-sm"
        >
          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path></svg>
          <span>Add New User</span>
        </button>
      </div>

      <div class="bg-white rounded-2xl shadow-sm border border-slate-100 overflow-hidden">
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-slate-50 border-b border-slate-100">
              <tr>
                <th class="px-6 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider">Name</th>
                <th class="px-6 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider">Email</th>
                <th class="px-6 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider">Role</th>
                <th class="px-6 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider">Status</th>
                <th class="px-6 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider text-right">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100 bg-white">
              <tr v-for="user in users" :key="user.id" class="hover:bg-slate-50 transition duration-150">
                <td class="px-6 py-4">
                  <div class="flex items-center">
                    <div class="h-8 w-8 rounded-full bg-blue-100 text-blue-600 flex items-center justify-center font-bold text-sm mr-3">
                      {{ user.name.charAt(0).toUpperCase() }}
                    </div>
                    <span class="text-sm font-semibold text-slate-900">{{ user.name }}</span>
                  </div>
                </td>
                <td class="px-6 py-4 text-sm text-slate-600">{{ user.email }}</td>
                <td class="px-6 py-4">
                  <span :class="[
                    'px-3 py-1 rounded-full text-[11px] font-bold tracking-wide uppercase',
                    user.role_id === 1 ? 'bg-indigo-100 text-indigo-700' : 'bg-slate-100 text-slate-700'
                  ]">
                    {{ user.role_id === 1 ? 'Admin' : 'Member' }}
                  </span>
                </td>
                <td class="px-6 py-4">
                  <div class="flex items-center">
                    <div :class="['w-2 h-2 rounded-full mr-2', user.is_active ? 'bg-emerald-500' : 'bg-red-500']"></div>
                    <span class="text-sm font-medium text-slate-700">{{ user.is_active ? 'Active' : 'Inactive' }}</span>
                  </div>
                </td>
                <td class="px-6 py-4 text-right text-sm font-medium">
                  <button @click="openEditModal(user)" class="text-blue-600 hover:text-blue-800 transition mr-4">Edit</button>
                  <button @click="deleteUser(user.id)" class="text-red-500 hover:text-red-700 transition">Delete</button>
                </td>
              </tr>
              <tr v-if="users.length === 0">
                <td colspan="5" class="px-6 py-12 text-center text-slate-400">
                  <div class="flex flex-col items-center">
                    <svg class="w-12 h-12 mb-3 text-slate-300" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path></svg>
                    <p>No users found.</p>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <div v-if="showModal" class="fixed inset-0 z-50 overflow-y-auto bg-slate-900/60 backdrop-blur-sm flex items-center justify-center p-4 transition-opacity">
      <div class="bg-white rounded-2xl shadow-2xl w-full max-w-md p-7">
        
        <div class="flex justify-between items-center mb-6 border-b border-slate-100 pb-4">
          <h3 class="text-xl font-bold text-slate-900">{{ isEditing ? 'Edit User' : 'Add New User' }}</h3>
          <button @click="closeModal" class="text-slate-400 hover:text-slate-600 transition">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
          </button>
        </div>
        
        <form @submit.prevent="submit" class="space-y-4">
          <div>
            <label class="block text-sm font-semibold text-slate-700 mb-1.5">Full Name</label>
            <input 
              v-model="form.name" 
              type="text" 
              placeholder="e.g. John Doe"
              :class="['w-full border rounded-xl px-4 py-2 outline-none text-sm transition', form.errors.name ? 'border-red-300 focus:ring-2 focus:ring-red-500' : 'border-slate-200 focus:ring-2 focus:ring-blue-500']"
            >
            <span v-if="form.errors.name" class="text-red-500 text-xs mt-1 block">{{ form.errors.name }}</span>
          </div>

          <div>
            <label class="block text-sm font-semibold text-slate-700 mb-1.5">Email Address</label>
            <input 
              v-model="form.email" 
              type="email" 
              placeholder="admin@smarthub.com"
              :class="['w-full border rounded-xl px-4 py-2 outline-none text-sm transition', form.errors.email ? 'border-red-300 focus:ring-2 focus:ring-red-500' : 'border-slate-200 focus:ring-2 focus:ring-blue-500']"
            >
            <span v-if="form.errors.email" class="text-red-500 text-xs mt-1 block">{{ form.errors.email }}</span>
          </div>

          <div>
            <label class="block text-sm font-semibold text-slate-700 mb-1.5">
              Password <span v-if="isEditing" class="text-slate-400 font-normal ml-1">(Leave blank to keep current)</span>
            </label>
            <input 
              v-model="form.password" 
              type="password" 
              placeholder="••••••••"
              :class="['w-full border rounded-xl px-4 py-2 outline-none text-sm transition', form.errors.password ? 'border-red-300 focus:ring-2 focus:ring-red-500' : 'border-slate-200 focus:ring-2 focus:ring-blue-500']"
            >
            <span v-if="form.errors.password" class="text-red-500 text-xs mt-1 block">{{ form.errors.password }}</span>
          </div>

          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-semibold text-slate-700 mb-1.5">Role</label>
              <select v-model="form.role_id" class="w-full border border-slate-200 rounded-xl px-4 py-2 outline-none focus:ring-2 focus:ring-blue-500 text-sm transition">
                <option :value="1">Admin</option>
                <option :value="2">Member</option>
              </select>
              <span v-if="form.errors.role_id" class="text-red-500 text-xs mt-1 block">{{ form.errors.role_id }}</span>
            </div>

            <div>
              <label class="block text-sm font-semibold text-slate-700 mb-1.5">Status</label>
              <select v-model="form.is_active" class="w-full border border-slate-200 rounded-xl px-4 py-2 outline-none focus:ring-2 focus:ring-blue-500 text-sm transition">
                <option :value="true">Active</option>
                <option :value="false">Inactive</option>
              </select>
              <span v-if="form.errors.is_active" class="text-red-500 text-xs mt-1 block">{{ form.errors.is_active }}</span>
            </div>
          </div>

          <div class="flex justify-end space-x-3 mt-8 pt-4 border-t border-slate-100">
            <button type="button" @click="closeModal" class="px-5 py-2.5 rounded-xl font-medium text-slate-600 hover:bg-slate-100 transition text-sm">
              Cancel
            </button>
            <button 
              type="submit" 
              :disabled="form.processing"
              class="px-5 py-2.5 bg-blue-600 text-white rounded-xl hover:bg-blue-700 font-medium transition shadow-sm text-sm disabled:opacity-70 flex items-center"
            >
              <svg v-if="form.processing" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path></svg>
              {{ form.processing ? 'Saving...' : (isEditing ? 'Save Changes' : 'Create User') }}
            </button>
          </div>
        </form>

      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { router, useForm } from '@inertiajs/vue3'

const props = defineProps({
  users: Array
})

// State Modal
const showModal = ref(false)
const isEditing = ref(false)
const editingId = ref(null)

// Inisialisasi Form Inertia
const form = useForm({
  name: '',
  email: '',
  password: '',
  role_id: 2, // Default: Member
  is_active: true
})

// Fungsi buka modal ADD
const openAddModal = () => {
  isEditing.value = false
  editingId.value = null
  form.reset()
  form.clearErrors()
  showModal.value = true
}

// Fungsi buka modal EDIT
const openEditModal = (user) => {
  isEditing.value = true
  editingId.value = user.id
  form.clearErrors()
  
  // Isi form dengan data yang ada, kosongkan password
  form.name = user.name
  form.email = user.email
  form.role_id = user.role_id
  form.is_active = user.is_active
  form.password = '' 
  
  showModal.value = true
}

// Fungsi tutup modal
const closeModal = () => {
  showModal.value = false
  setTimeout(() => form.reset(), 200) // Reset form setelah animasi transisi selesai
}

// Fungsi submit data (Otomatis handle POST/PUT dan redirect)
const submit = () => {
  if (isEditing.value) {
    form.put(`/users/${editingId.value}`, {
      onSuccess: () => closeModal(),
    })
  } else {
    form.post('/users', {
      onSuccess: () => closeModal(),
    })
  }
}

// Fungsi delete data
const deleteUser = (id) => {
  if (confirm('Are you sure you want to delete this user? This action cannot be undone.')) {
    router.delete(`/users/${id}`)
  }
}
</script>