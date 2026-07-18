<template>
  <div class="max-w-2xl mx-auto bg-white rounded-lg shadow-sm border border-gray-200">
    <div class="p-6 border-b border-gray-200">
      <h3 class="text-lg font-medium text-gray-900">{{ isEdit ? 'Edit User' : 'Create New User' }}</h3>
    </div>

    <form @submit.prevent="submit" class="p-6 space-y-6">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">Full Name</label>
        <input 
          v-model="form.name" 
          type="text" 
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-blue-500 focus:border-blue-500"
          :class="{'border-red-500': form.errors.name}"
        />
        <div v-if="form.errors.name" class="text-red-500 text-xs mt-1">{{ form.errors.name }}</div>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
        <input 
          v-model="form.email" 
          type="email" 
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-blue-500 focus:border-blue-500"
          :class="{'border-red-500': form.errors.email}"
        />
        <div v-if="form.errors.email" class="text-red-500 text-xs mt-1">{{ form.errors.email }}</div>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">
          Password <span v-if="isEdit" class="text-gray-400 font-normal">(Leave blank to keep current)</span>
        </label>
        <input 
          v-model="form.password" 
          type="password" 
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-blue-500 focus:border-blue-500"
          :class="{'border-red-500': form.errors.password}"
        />
        <div v-if="form.errors.password" class="text-red-500 text-xs mt-1">{{ form.errors.password }}</div>
      </div>

      <div class="grid grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Role</label>
          <select 
            v-model="form.role_id" 
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-blue-500 focus:border-blue-500"
          >
            <option :value="1">Admin</option>
            <option :value="2">Member</option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Status</label>
          <select 
            v-model="form.is_active" 
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-blue-500 focus:border-blue-500"
          >
            <option :value="true">Active</option>
            <option :value="false">Inactive</option>
          </select>
        </div>
      </div>

      <div class="flex justify-end space-x-3 pt-4 border-t border-gray-100">
        <Link href="/users" class="px-4 py-2 border border-gray-300 rounded-md text-gray-700 hover:bg-gray-50 text-sm font-medium transition">
          Cancel
        </Link>
        <button 
          type="submit" 
          :disabled="form.processing"
          class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 text-sm font-medium transition disabled:opacity-50"
        >
          {{ form.processing ? 'Saving...' : 'Save User' }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { useForm } from '@inertiajs/vue3'
import { Link } from '@inertiajs/vue3'
import { computed } from 'vue'

const props = defineProps({
  user: {
    type: Object,
    default: null
  }
})

// Deteksi apakah ini mode edit atau create
const isEdit = computed(() => !!props.user)

const form = useForm({
  name: props.user?.name || '',
  email: props.user?.email || '',
  password: '',
  role_id: props.user?.role_id || 2, // Default member
  is_active: props.user?.is_active ?? true,
})

const submit = () => {
  if (isEdit.value) {
    form.put(`/users/${props.user.id}`)
  } else {
    form.post('/users')
  }
}
</script>