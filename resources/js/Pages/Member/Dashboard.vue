<template>
  <div class="member-dashboard min-h-screen bg-slate-50 dark:bg-slate-900 font-sans text-slate-800 dark:text-slate-200 transition-colors duration-300 relative">
    
    <!-- TOAST NOTIFICATION -->
    <div v-if="toast.show" class="fixed top-24 right-5 z-50 animate-fade-in-down">
      <div :class="['px-6 py-4 rounded-xl shadow-2xl flex items-center gap-3 border', toast.type === 'success' ? 'bg-emerald-50 border-emerald-200 text-emerald-800 dark:bg-emerald-900/80 dark:border-emerald-700 dark:text-emerald-100' : 'bg-red-50 border-red-200 text-red-800 dark:bg-red-900/80 dark:border-red-700 dark:text-red-100']">
        <svg v-if="toast.type === 'success'" class="w-6 h-6 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
        <svg v-else class="w-6 h-6 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
        <span class="font-semibold text-sm">{{ toast.message }}</span>
      </div>
    </div>

    <header class="bg-white/80 dark:bg-slate-900/80 backdrop-blur-md border-b border-slate-200 dark:border-slate-800 sticky top-0 z-30 transition-colors duration-300">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
        <h1 class="text-2xl font-bold text-slate-900 dark:text-white tracking-tight">Equipment Portal</h1>
        <p class="text-slate-500 dark:text-slate-400 text-sm mt-1">Browse, request, and manage your equipment bookings.</p>
      </div>
    </header>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-8">
      
      <!-- STATS OVERVIEW -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 flex items-center space-x-4 transition-colors duration-300 hover:shadow-md">
          <div class="p-3 bg-blue-50 dark:bg-blue-900/30 text-blue-600 dark:text-blue-400 rounded-xl">
            <svg class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"></path></svg>
          </div>
          <div>
            <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Total Bookings</p>
            <h3 class="text-2xl font-bold text-slate-900 dark:text-white">{{ myStats.total_bookings }}</h3>
          </div>
        </div>
        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 flex items-center space-x-4 transition-colors duration-300 hover:shadow-md">
          <div class="p-3 bg-emerald-50 dark:bg-emerald-900/30 text-emerald-600 dark:text-emerald-400 rounded-xl">
            <svg class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path></svg>
          </div>
          <div>
            <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Active Now</p>
            <h3 class="text-2xl font-bold text-slate-900 dark:text-white">{{ myStats.active }}</h3>
          </div>
        </div>
        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 flex items-center space-x-4 transition-colors duration-300 hover:shadow-md">
          <div class="p-3 bg-indigo-50 dark:bg-indigo-900/30 text-indigo-600 dark:text-indigo-400 rounded-xl">
            <svg class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path></svg>
          </div>
          <div>
            <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Completed</p>
            <h3 class="text-2xl font-bold text-slate-900 dark:text-white">{{ myStats.completed }}</h3>
          </div>
        </div>
      </div>

      <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden transition-colors duration-300">
        
        <!-- TABS NAVIGATION -->
        <div class="p-4 bg-slate-50 dark:bg-slate-800/50 border-b border-slate-100 dark:border-slate-700">
          <nav class="flex space-x-2 overflow-x-auto pb-2 sm:pb-0">
            <button
              @click="activeTab = 'browse'"
              :class="[
                activeTab === 'browse' ? 'bg-blue-600 text-white shadow' : 'bg-transparent text-slate-600 dark:text-slate-400 hover:bg-slate-200 dark:hover:bg-slate-700',
                'px-5 py-2.5 rounded-lg font-semibold text-sm transition-all duration-200 whitespace-nowrap'
              ]"
            >
              Browse Equipment
            </button>
            <button
              @click="activeTab = 'my-bookings'"
              :class="[
                activeTab === 'my-bookings' ? 'bg-blue-600 text-white shadow' : 'bg-transparent text-slate-600 dark:text-slate-400 hover:bg-slate-200 dark:hover:bg-slate-700',
                'px-5 py-2.5 rounded-lg font-semibold text-sm transition-all duration-200 whitespace-nowrap'
              ]"
            >
              My Bookings
            </button>
            <button
              @click="activeTab = 'history'"
              :class="[
                activeTab === 'history' ? 'bg-blue-600 text-white shadow' : 'bg-transparent text-slate-600 dark:text-slate-400 hover:bg-slate-200 dark:hover:bg-slate-700',
                'px-5 py-2.5 rounded-lg font-semibold text-sm transition-all duration-200 whitespace-nowrap'
              ]"
            >
              History & Reports
            </button>
          </nav>
        </div>

        <div class="p-6">
          
          <!-- TAB BROWSE -->
          <div v-if="activeTab === 'browse'">
            
            <div class="flex flex-col md:flex-row gap-4 mb-8">
              <div class="relative flex-1">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <svg class="h-5 w-5 text-slate-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
                </div>
                <input
                  v-model="searchQuery"
                  type="text"
                  placeholder="Search equipment by name or description..."
                  class="block w-full pl-10 pr-3 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-slate-50 dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition text-sm"
                />
              </div>
              <select
                v-model="selectedType"
                class="px-4 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-slate-50 dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-blue-500 outline-none transition text-sm w-full md:w-48"
              >
                <option value="">All Types</option>
                <option v-for="type in uniqueTypes" :key="type" :value="type">{{ type }}</option>
              </select>
              <select
                v-model="selectedLocation"
                class="px-4 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-slate-50 dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-blue-500 outline-none transition text-sm w-full md:w-48"
              >
                <option value="">All Locations</option>
                <option v-for="location in locations" :key="location" :value="location">{{ location }}</option>
              </select>
            </div>

            <div v-if="loadingEquipment" class="flex justify-center items-center py-12">
              <svg class="animate-spin h-8 w-8 text-blue-600" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path></svg>
            </div>
            
            <div v-else-if="filteredEquipment.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              <div
                v-for="equipment in filteredEquipment"
                :key="equipment.id"
                class="bg-white dark:bg-slate-800 rounded-2xl border border-slate-200 dark:border-slate-700 hover:border-blue-300 dark:hover:border-blue-600 transition-all duration-200 flex flex-col overflow-hidden group shadow-sm"
              >
                <div class="w-full h-48 bg-slate-100 dark:bg-slate-900 border-b border-slate-100 dark:border-slate-700 relative overflow-hidden shrink-0">
                  <img 
                    v-if="equipment.photo" 
                    :src="equipment.photo" 
                    class="w-full h-full object-cover group-hover:scale-105 transition duration-500 ease-in-out"
                  />
                  <div v-else class="w-full h-full flex items-center justify-center text-slate-300 dark:text-slate-600">
                    <svg class="w-12 h-12" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"></path></svg>
                  </div>
                </div>

                <div class="p-5 sm:p-6 flex-1 flex flex-col">
                  <div class="flex justify-between items-start mb-3 gap-2">
                    <h3 class="text-lg font-bold text-slate-900 dark:text-white leading-tight line-clamp-1" :title="equipment.name">{{ equipment.name }}</h3>
                    <span class="px-2.5 py-1 bg-emerald-100 dark:bg-emerald-900/30 text-emerald-700 dark:text-emerald-400 rounded-lg text-[10px] font-bold uppercase tracking-wider shrink-0">Available</span>
                  </div>
                  <p class="text-slate-500 dark:text-slate-400 text-sm mb-5 flex-1 line-clamp-2" :title="equipment.description">{{ equipment.description || 'No description available.' }}</p>
                  
                  <div class="space-y-2 mb-5 bg-slate-50 dark:bg-slate-900/50 p-3 rounded-xl border border-slate-100 dark:border-slate-800">
                    <div class="flex justify-between text-xs sm:text-sm">
                      <span class="text-slate-500 dark:text-slate-400">Type:</span>
                      <span class="font-bold text-slate-900 dark:text-white">{{ equipment.type || 'N/A' }}</span>
                    </div>
                    <div class="flex justify-between text-xs sm:text-sm">
                      <span class="text-slate-500 dark:text-slate-400">Available Stock:</span>
                      <span class="font-bold text-slate-900 dark:text-white">{{ equipment.stock }} unit(s)</span>
                    </div>
                    <div class="flex justify-between text-xs sm:text-sm">
                      <span class="text-slate-500 dark:text-slate-400">Location:</span>
                      <span class="font-semibold text-slate-700 dark:text-slate-300 truncate ml-2 text-right" :title="equipment.location">{{ equipment.location || 'N/A' }}</span>
                    </div>
                  </div>

                  <button
                    @click="showBookingModal(equipment)"
                    class="w-full bg-slate-900 dark:bg-blue-600 text-white px-4 py-2.5 rounded-xl hover:bg-slate-800 dark:hover:bg-blue-700 font-medium transition-colors duration-200 text-sm sm:text-base"
                  >
                    Request to Book
                  </button>
                </div>
              </div>
            </div>

            <div v-else class="text-center py-16">
              <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-slate-100 dark:bg-slate-800 mb-4">
                <svg class="w-8 h-8 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"></path></svg>
              </div>
              <h3 class="text-lg font-bold text-slate-900 dark:text-white mb-1">No equipment found</h3>
              <p class="text-slate-500 dark:text-slate-400">Try adjusting your search or location filter.</p>
            </div>

            <!-- PAGINATION -->
            <div v-if="pagination.last_page > 1" class="flex justify-center items-center gap-2 mt-8">
              <button
                :disabled="pagination.current_page === 1"
                @click="fetchEquipment(pagination.current_page - 1)"
                class="px-4 py-2 bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg disabled:opacity-50 text-sm font-medium"
              >
                Previous
              </button>
              <span class="text-sm text-slate-600 dark:text-slate-400 font-medium">
                Page {{ pagination.current_page }} of {{ pagination.last_page }}
              </span>
              <button
                :disabled="pagination.current_page === pagination.last_page"
                @click="fetchEquipment(pagination.current_page + 1)"
                class="px-4 py-2 bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg disabled:opacity-50 text-sm font-medium"
              >
                Next
              </button>
            </div>

          </div>

          <!-- TAB MY BOOKINGS (Active / Ongoing) -->
          <div v-if="activeTab === 'my-bookings'">
            
            <div class="mb-6">
              <select
                v-model="bookingStatusFilter"
                class="px-4 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-slate-50 dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-blue-500 outline-none transition text-sm w-full sm:w-48"
              >
                <option value="">All Status</option>
                <option value="pending">Pending</option>
                <option value="ready_pickup">Ready for Pickup</option>
                <option value="in_use_active">In Use</option>
              </select>
            </div>

            <div v-if="filteredMyBookings.length > 0" class="space-y-4">
              <div
                v-for="booking in filteredMyBookings"
                :key="booking.id"
                :class="['bg-white dark:bg-slate-800 rounded-2xl border p-5 sm:p-6 transition-all hover:shadow-md flex flex-col lg:flex-row gap-6 relative overflow-hidden', isOverdue(booking) ? 'border-red-300 dark:border-red-700/50 bg-red-50/30 dark:bg-red-900/10' : 'border-slate-100 dark:border-slate-700']"
              >
                <!-- Color Indicator Bar -->
                <div :class="[
                  'absolute left-0 top-0 bottom-0 w-1.5',
                  isOverdue(booking) ? 'bg-red-600 animate-pulse' :
                  booking.status === 'pending' ? 'bg-amber-400' :
                  (booking.status === 'checked_in' && !booking.actual_check_in) ? 'bg-indigo-500' :
                  (booking.status === 'checked_in' && booking.actual_check_in) ? 'bg-emerald-500' : 'bg-slate-400'
                ]"></div>

                <div class="flex-1">
                  <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-4 gap-3">
                    <div class="flex items-center gap-3">
                      <div class="w-12 h-12 rounded-lg bg-slate-100 dark:bg-slate-900 border border-slate-200 dark:border-slate-700 overflow-hidden shrink-0 hidden sm:flex items-center justify-center text-slate-300 dark:text-slate-600">
                        <img v-if="booking.equipment?.photo" :src="booking.equipment.photo" class="w-full h-full object-cover" />
                        <svg v-else class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"></path></svg>
                      </div>
                      <div>
                        <h3 class="text-lg font-bold text-slate-900 dark:text-white">{{ booking.equipment?.name || 'Unknown Equipment' }}</h3>
                        <p class="text-slate-500 dark:text-slate-400 text-sm mt-0.5">Booking Code: <span class="font-mono bg-slate-100 dark:bg-slate-900 px-1.5 py-0.5 rounded text-xs">{{ booking.booking_code || '-' }}</span></p>
                      </div>
                    </div>

                    <div class="flex gap-2 items-center mt-2 sm:mt-0">
                      <span v-if="isOverdue(booking)" class="px-3 py-1.5 rounded-lg text-xs font-bold uppercase tracking-wider bg-red-600 text-white shadow-sm shrink-0">
                        OVERDUE
                      </span>
                      <span :class="[
                        'px-3 py-1.5 rounded-lg text-xs font-bold uppercase tracking-wider shrink-0',
                        booking.status === 'pending' ? 'bg-amber-100 dark:bg-amber-900/30 text-amber-700 dark:text-amber-400' :
                        (booking.status === 'checked_in' && !booking.actual_check_in) ? 'bg-indigo-100 dark:bg-indigo-900/30 text-indigo-700 dark:text-indigo-400' :
                        (booking.status === 'checked_in' && booking.actual_check_in) ? 'bg-emerald-100 dark:bg-emerald-900/30 text-emerald-700 dark:text-emerald-400' :
                        'bg-slate-100 dark:bg-slate-700 text-slate-700 dark:text-slate-300'
                      ]">
                        <!-- Dynamic Label Mapping -->
                        {{ 
                          booking.status === 'checked_in' && !booking.actual_check_in ? 'Ready for Pickup' : 
                          booking.status === 'checked_in' && booking.actual_check_in ? 'In Use' : 
                          booking.status 
                        }}
                      </span>
                    </div>
                  </div>

                  <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 bg-slate-50 dark:bg-slate-900/50 rounded-xl p-4 border border-slate-100 dark:border-slate-800">
                    <div>
                      <p class="text-xs font-semibold text-slate-400 uppercase tracking-wider mb-1">Start Time</p>
                      <p class="text-sm font-medium text-slate-800 dark:text-slate-200">{{ formatDateTime(booking.start_time) }}</p>
                    </div>
                    <div>
                      <p class="text-xs font-semibold text-slate-400 uppercase tracking-wider mb-1">End Time</p>
                      <p class="text-sm font-medium text-slate-800 dark:text-slate-200">{{ formatDateTime(booking.end_time) }}</p>
                    </div>
                    <div>
                      <p class="text-xs font-semibold text-slate-400 uppercase tracking-wider mb-1">Actual Check-In</p>
                      <p class="text-sm font-medium text-slate-800 dark:text-slate-200">{{ formatDateTime(booking.actual_check_in) }}</p>
                    </div>
                    <div>
                      <p class="text-xs font-semibold text-slate-400 uppercase tracking-wider mb-1">Actual Check-Out</p>
                      <p class="text-sm font-medium text-slate-800 dark:text-slate-200">{{ formatDateTime(booking.actual_check_out) }}</p>
                    </div>
                  </div>

                  <div v-if="booking.admin_notes" class="mt-4 pt-4 border-t border-slate-100 dark:border-slate-700">
                    <p class="text-xs font-semibold text-slate-400 uppercase tracking-wider mb-2">Admin Notes</p>
                    <div class="bg-amber-50 dark:bg-amber-900/10 border border-amber-100 dark:border-amber-900/30 p-3 rounded-lg text-sm text-slate-700 dark:text-slate-300">
                      {{ booking.admin_notes }}
                    </div>
                  </div>
                </div>

                <!-- ACTION BUTTONS -->
                <div class="flex lg:flex-col justify-end gap-2 shrink-0">
                  <button
                    v-if="booking.status === 'checked_in' && !booking.actual_check_in"
                    @click="openCheckInModal(booking)"
                    class="bg-indigo-600 text-white px-5 py-2.5 rounded-xl hover:bg-indigo-700 font-medium transition text-sm w-full shadow-sm"
                  >
                    Check In (Pickup)
                  </button>
                  <button
                    v-if="booking.status === 'checked_in' && booking.actual_check_in"
                    @click="openCheckOutModal(booking)"
                    class="bg-emerald-600 text-white px-5 py-2.5 rounded-xl hover:bg-emerald-700 font-medium transition text-sm w-full shadow-sm"
                  >
                    Check Out (Return)
                  </button>
                  <button
                    v-if="booking.status === 'pending' || (booking.status === 'checked_in' && !booking.actual_check_in)"
                    @click="cancelBooking(booking)"
                    class="bg-white dark:bg-slate-800 text-red-600 dark:text-red-400 border border-red-200 dark:border-red-900/50 px-5 py-2.5 rounded-xl hover:bg-red-50 dark:hover:bg-red-900/20 font-medium transition text-sm w-full"
                  >
                    Cancel Booking
                  </button>
                </div>
              </div>
            </div>
            
            <div v-else class="text-center py-16">
               <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-slate-100 dark:bg-slate-800 mb-4">
                <svg class="w-8 h-8 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"></path></svg>
              </div>
              <h3 class="text-lg font-bold text-slate-900 dark:text-white mb-1">No ongoing bookings</h3>
              <p class="text-slate-500 dark:text-slate-400">You don't have any active or pending requests right now.</p>
            </div>
          </div>

          <!-- TAB HISTORY & REPORTS -->
          <div v-if="activeTab === 'history'">
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-6 gap-4">
              <div>
                <h2 class="text-xl font-bold text-slate-900 dark:text-white">Transaction History</h2>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">Review your completed or cancelled bookings.</p>
              </div>
              <button @click="downloadCSVReport" class="flex items-center gap-2 bg-slate-800 dark:bg-slate-100 text-white dark:text-slate-900 px-5 py-2.5 rounded-xl font-semibold hover:bg-slate-900 dark:hover:bg-white transition shadow-sm text-sm">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"></path></svg>
                Download Report (CSV)
              </button>
            </div>

            <div class="overflow-x-auto border border-slate-100 dark:border-slate-700 rounded-xl">
              <table class="w-full text-left border-collapse bg-white dark:bg-slate-800">
                <thead class="bg-slate-50 dark:bg-slate-800/50 border-b border-slate-100 dark:border-slate-700">
                  <tr>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Booking Code</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Equipment</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Booking Period</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Status</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 dark:divide-slate-700">
                  <tr v-for="booking in completedBookings" :key="booking.id" class="hover:bg-slate-50 dark:hover:bg-slate-700/50 transition">
                    <td class="px-5 py-4 text-sm font-mono text-slate-600 dark:text-slate-300">{{ booking.booking_code || '-' }}</td>
                    <td class="px-5 py-4 text-sm font-medium text-slate-900 dark:text-white">{{ booking.equipment?.name || 'Unknown' }}</td>
                    <td class="px-5 py-4 text-sm text-slate-600 dark:text-slate-300">
                      {{ formatDateTime(booking.start_time) }} <span class="text-slate-400 mx-1">→</span> {{ formatDateTime(booking.end_time) }}
                    </td>
                    <td class="px-5 py-4 text-sm">
                      <span :class="[
                        'px-2.5 py-1 rounded-md text-[11px] font-bold uppercase tracking-wider',
                        booking.status === 'completed' ? 'bg-slate-100 dark:bg-slate-700 text-slate-700 dark:text-slate-300' : 'bg-red-100 dark:bg-red-900/30 text-red-700 dark:text-red-400'
                      ]">
                        {{ booking.status }}
                      </span>
                    </td>
                  </tr>
                  <tr v-if="completedBookings.length === 0">
                    <td colspan="4" class="px-5 py-12 text-center text-slate-400">
                      You have no completed or cancelled bookings yet.
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- MODAL: REQUEST EQUIPMENT -->
    <div v-if="showModal" class="fixed inset-0 bg-slate-900/60 backdrop-blur-sm flex items-center justify-center z-50 p-4 transition-opacity">
      <div class="bg-white dark:bg-slate-800 rounded-3xl shadow-2xl max-w-md w-full overflow-hidden flex flex-col max-h-[90vh]">
        <div class="px-6 py-5 border-b border-slate-100 dark:border-slate-700 flex justify-between items-center bg-slate-50/50 dark:bg-slate-800/50 shrink-0">
          <h2 class="text-xl font-bold text-slate-900 dark:text-white">Request Equipment</h2>
          <button @click="showModal = false" class="text-slate-400 hover:text-slate-600 dark:hover:text-slate-300">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
          </button>
        </div>
        
        <div class="p-6 space-y-4 overflow-y-auto">
          <div>
            <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-1.5">Selected Equipment</label>
            <input type="text" :value="selectedEquipment?.name" readonly class="w-full px-4 py-2.5 border border-slate-200 dark:border-slate-700 rounded-xl bg-slate-100 dark:bg-slate-900 text-slate-600 dark:text-slate-400 font-medium cursor-not-allowed outline-none text-sm" />
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-1.5">Start Time</label>
              <input v-model="bookingForm.start_time" type="datetime-local" class="w-full px-4 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-white dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-blue-500 outline-none text-sm" />
            </div>
            <div>
              <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-1.5">End Time</label>
              <input v-model="bookingForm.end_time" type="datetime-local" class="w-full px-4 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-white dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-blue-500 outline-none text-sm" />
            </div>
          </div>
        </div>
        <div class="px-6 py-5 bg-slate-50 dark:bg-slate-800/80 border-t border-slate-100 dark:border-slate-700 flex gap-3 shrink-0">
          <button @click="showModal = false" class="flex-1 px-4 py-2.5 border border-slate-300 dark:border-slate-600 rounded-xl text-slate-700 dark:text-slate-300 font-medium hover:bg-slate-100 dark:hover:bg-slate-700 transition">Cancel</button>
          <button @click="submitBooking" class="flex-1 px-4 py-2.5 bg-blue-600 text-white rounded-xl font-medium hover:bg-blue-700 transition shadow-sm">Confirm Request</button>
        </div>
      </div>
    </div>

    <!-- MODAL: INTERACTIVE CHECK IN -->
    <div v-if="showCheckInModal" class="fixed inset-0 bg-slate-900/60 backdrop-blur-sm flex items-center justify-center z-50 p-4 transition-opacity">
      <div class="bg-white dark:bg-slate-800 rounded-3xl shadow-2xl max-w-md w-full overflow-hidden flex flex-col">
        <div class="px-6 py-5 border-b border-slate-100 dark:border-slate-700 flex justify-between items-center bg-slate-50/50 dark:bg-slate-800/50">
          <h2 class="text-xl font-bold text-slate-900 dark:text-white">Confirm Check-In</h2>
          <button @click="showCheckInModal = false" class="text-slate-400 hover:text-slate-600 dark:hover:text-slate-300">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
          </button>
        </div>
        
        <div class="p-6 space-y-4">
          <p class="text-sm text-slate-600 dark:text-slate-400">
            You are picking up: <span class="font-bold text-slate-800 dark:text-slate-200">{{ selectedCheckInOutBooking?.equipment?.name }}</span>.
            Please verify the equipment before confirming.
          </p>
          <div>
            <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-1.5">Initial Notes (Optional)</label>
            <textarea
              v-model="checkInForm.notes"
              rows="3"
              placeholder="e.g. Scratches on the side, missing cable..."
              class="w-full px-4 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-white dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-indigo-500 outline-none text-sm resize-none"
            ></textarea>
          </div>
        </div>
        <div class="px-6 py-5 bg-slate-50 dark:bg-slate-800/80 border-t border-slate-100 dark:border-slate-700 flex gap-3">
          <button @click="showCheckInModal = false" class="flex-1 px-4 py-2.5 border border-slate-300 dark:border-slate-600 rounded-xl text-slate-700 dark:text-slate-300 font-medium hover:bg-slate-100 dark:hover:bg-slate-700 transition">Cancel</button>
          <button @click="submitCheckIn" class="flex-1 px-4 py-2.5 bg-indigo-600 text-white rounded-xl font-medium hover:bg-indigo-700 transition shadow-sm">Confirm Check-In</button>
        </div>
      </div>
    </div>

    <!-- MODAL: INTERACTIVE CHECK OUT -->
    <div v-if="showCheckOutModal" class="fixed inset-0 bg-slate-900/60 backdrop-blur-sm flex items-center justify-center z-50 p-4 transition-opacity">
      <div class="bg-white dark:bg-slate-800 rounded-3xl shadow-2xl max-w-md w-full overflow-hidden flex flex-col">
        <div class="px-6 py-5 border-b border-slate-100 dark:border-slate-700 flex justify-between items-center bg-slate-50/50 dark:bg-slate-800/50">
          <h2 class="text-xl font-bold text-slate-900 dark:text-white">Return Equipment</h2>
          <button @click="showCheckOutModal = false" class="text-slate-400 hover:text-slate-600 dark:hover:text-slate-300">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
          </button>
        </div>
        
        <div class="p-6 space-y-5">
          <p class="text-sm text-slate-600 dark:text-slate-400 mb-2">
            You are returning <span class="font-bold text-slate-800 dark:text-slate-200">{{ selectedCheckInOutBooking?.equipment?.name }}</span>.
            Please select the return condition accurately.
          </p>

          <!-- Interactive Condition Selector -->
          <div>
            <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-2">Equipment Condition</label>
            <div class="grid grid-cols-3 gap-3">
              <label :class="['cursor-pointer border rounded-xl p-3 text-center transition-all duration-200 flex flex-col items-center gap-1', checkOutForm.condition === 'good' ? 'border-emerald-500 bg-emerald-50 dark:bg-emerald-900/30 text-emerald-700 dark:text-emerald-400 ring-1 ring-emerald-500' : 'border-slate-200 dark:border-slate-700 hover:bg-slate-50 dark:hover:bg-slate-800 text-slate-500 dark:text-slate-400']">
                <input type="radio" v-model="checkOutForm.condition" value="good" class="hidden">
                <svg class="w-6 h-6 mb-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path></svg>
                <span class="block font-semibold text-xs uppercase tracking-wide">Good</span>
              </label>
              
              <label :class="['cursor-pointer border rounded-xl p-3 text-center transition-all duration-200 flex flex-col items-center gap-1', checkOutForm.condition === 'minor_damage' ? 'border-amber-500 bg-amber-50 dark:bg-amber-900/30 text-amber-700 dark:text-amber-400 ring-1 ring-amber-500' : 'border-slate-200 dark:border-slate-700 hover:bg-slate-50 dark:hover:bg-slate-800 text-slate-500 dark:text-slate-400']">
                <input type="radio" v-model="checkOutForm.condition" value="minor_damage" class="hidden">
                <svg class="w-6 h-6 mb-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path></svg>
                <span class="block font-semibold text-xs uppercase tracking-wide">Minor</span>
              </label>

              <label :class="['cursor-pointer border rounded-xl p-3 text-center transition-all duration-200 flex flex-col items-center gap-1', checkOutForm.condition === 'major_damage' ? 'border-red-500 bg-red-50 dark:bg-red-900/30 text-red-700 dark:text-red-400 ring-1 ring-red-500' : 'border-slate-200 dark:border-slate-700 hover:bg-slate-50 dark:hover:bg-slate-800 text-slate-500 dark:text-slate-400']">
                <input type="radio" v-model="checkOutForm.condition" value="major_damage" class="hidden">
                <svg class="w-6 h-6 mb-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                <span class="block font-semibold text-xs uppercase tracking-wide">Major</span>
              </label>
            </div>
          </div>

          <div>
            <label class="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-1.5">Return Notes (Required if damaged)</label>
            <textarea
              v-model="checkOutForm.notes"
              rows="3"
              placeholder="Provide context about the equipment's condition upon return..."
              class="w-full px-4 py-2.5 border border-slate-200 dark:border-slate-600 rounded-xl bg-white dark:bg-slate-900 text-slate-800 dark:text-slate-200 focus:ring-2 focus:ring-emerald-500 outline-none text-sm resize-none"
            ></textarea>
          </div>
        </div>
        <div class="px-6 py-5 bg-slate-50 dark:bg-slate-800/80 border-t border-slate-100 dark:border-slate-700 flex gap-3">
          <button @click="showCheckOutModal = false" class="flex-1 px-4 py-2.5 border border-slate-300 dark:border-slate-600 rounded-xl text-slate-700 dark:text-slate-300 font-medium hover:bg-slate-100 dark:hover:bg-slate-700 transition">Cancel</button>
          <button @click="submitCheckOut" class="flex-1 px-4 py-2.5 bg-emerald-600 text-white rounded-xl font-medium hover:bg-emerald-700 transition shadow-sm">Submit Return</button>
        </div>
      </div>
    </div>

  </div>
</template>

<script>
export default {
  name: 'MemberDashboard',
  props: {
    token: { type: String, required: false }
  },
  data() {
    return {
      activeTab: 'browse',
      pagination: { current_page: 1, last_page: 1, total: 0 },
      equipment: [],
      myBookings: [],
      myStats: { total_bookings: 0, active: 0, completed: 0 },
      searchQuery: '',
      selectedLocation: '',
      selectedType: '', // State baru untuk filter Tipe/Kategori
      locations: [],
      loadingEquipment: false,
      bookingStatusFilter: '',
      
      showModal: false,
      selectedEquipment: null,
      bookingForm: { start_time: '', end_time: '' },
      
      // State untuk Modal Check-in dan Check-out interaktif
      showCheckInModal: false,
      showCheckOutModal: false,
      selectedCheckInOutBooking: null,
      checkInForm: { notes: '' },
      checkOutForm: { condition: 'good', notes: '' },

      toast: {
        show: false,
        message: '',
        type: 'success' 
      }
    }
  },
  watch: {
    searchQuery() {
      this.fetchEquipment(1);
    },
    selectedLocation() {
      this.fetchEquipment(1);
    },
    selectedType() {
      this.fetchEquipment(1);
    }
  },
  computed: {
    // Mendapatkan tipe/kategori unik dari data equipment yang diload
    uniqueTypes() {
      const types = this.equipment.map(e => e.type).filter(Boolean);
      return [...new Set(types)];
    },
    // Peralatan yang sudah difilter oleh query backend 
    filteredEquipment() {
      return this.equipment;
    },
    // Booking aktif
    filteredMyBookings() {
      // Kita hanya tampilkan booking yang belum selesai/dibatalkan di tab 'my-bookings'
      const activeBookings = this.myBookings.filter(b => b.status !== 'completed' && b.status !== 'cancelled');

      return activeBookings.filter(b => {
        if (!this.bookingStatusFilter) return true;
        
        // Logika kustom untuk filter berdasarkan 'actual_check_in'
        if (this.bookingStatusFilter === 'ready_pickup') {
          return b.status === 'checked_in' && !b.actual_check_in;
        }
        if (this.bookingStatusFilter === 'in_use_active') {
          return b.status === 'checked_in' && !!b.actual_check_in;
        }
        
        return b.status === this.bookingStatusFilter;
      });
    },
    // Riwayat Booking (Selesai / Dibatalkan)
    completedBookings() {
      return this.myBookings.filter(b => b.status === 'completed' || b.status === 'cancelled');
    }
  },
  methods: {
    showToast(message, type = 'success') {
      this.toast.message = message;
      this.toast.type = type;
      this.toast.show = true;
      setTimeout(() => {
        this.toast.show = false;
      }, 4000);
    },
    isOverdue(booking) {
      // Overdue jika barang sudah diambil (In Use) tetapi batas waktu peminjaman terlewat
      if (!(booking.status === 'checked_in' && booking.actual_check_in)) return false;
      
      const endTime = new Date(booking.end_time).getTime();
      const now = new Date().getTime();
      return now > endTime;
    },
    async fetchLocations() {
      try {
        const response = await fetch('/api/member/equipments/categories', {
          headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}` }
        });
        const data = await response.json();
        if (data.success) {
          this.locations = data.data; 
        }
      } catch (error) {
        console.error('Error fetching locations:', error);
      }
    },
    async fetchEquipment(page = 1) {
      try {
        this.loadingEquipment = true;
        let url = `/api/member/equipments?page=${page}`;
        if (this.searchQuery) url += `&search=${encodeURIComponent(this.searchQuery)}`;
        if (this.selectedLocation) url += `&location=${encodeURIComponent(this.selectedLocation)}`;
        if (this.selectedType) url += `&type=${encodeURIComponent(this.selectedType)}`;

        const response = await fetch(url, {
          headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}` }
        });
        const data = await response.json();
        if (data.success) {
          this.equipment = data.data.data; 
          this.pagination = {
            current_page: data.data.current_page,
            last_page: data.data.last_page,
            total: data.data.total
          };
        }
      } catch (error) {
        console.error('Error fetching equipment:', error);
      } finally {
        this.loadingEquipment = false;
      }
    },
    async fetchMyBookings() {
      try {
        const response = await fetch('/api/member/bookings', {
          headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}` }
        });
        const data = await response.json();
        if (data.success) {
          this.myBookings = data.data.data || data.data;
        }
      } catch (error) {
        console.error('Error fetching bookings:', error);
      }
    },
    async fetchStatistics() {
      try {
        const response = await fetch('/api/member/bookings/statistics', {
          headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}` }
        });
        const data = await response.json();
        if (data.success) {
          this.myStats = data.data;
        }
      } catch (error) {
        console.error('Error fetching statistics:', error);
      }
    },
    showBookingModal(equipment) {
      this.selectedEquipment = equipment;
      this.showModal = true;
    },
    async submitBooking() {
      try {
        const response = await fetch('/api/member/bookings', {
          method: 'POST',
          headers: {
            'Authorization': `Bearer ${localStorage.getItem('token')}`,
            'Content-Type': 'application/json'
          },
          body: JSON.stringify({
            equipment_id: this.selectedEquipment.id,
            ...this.bookingForm
          })
        });
        const data = await response.json();
        if (data.success || response.ok) {
          this.showToast('Booking request submitted successfully!', 'success');
          this.showModal = false;
          this.bookingForm = { start_time: '', end_time: '' };
          this.fetchMyBookings();
          this.fetchStatistics();
        } else {
          this.showToast(data.message || 'Failed to submit booking due to conflict.', 'error');
        }
      } catch (error) {
        console.error('Error submitting booking:', error);
        this.showToast('Network error occurred.', 'error');
      }
    },

    openCheckInModal(booking) {
      this.selectedCheckInOutBooking = booking;
      this.checkInForm.notes = '';
      this.showCheckInModal = true;
    },
    async submitCheckIn() {
      try {
        const response = await fetch('/api/member/checkin-checkout/check-in', {
          method: 'POST',
          headers: {
            'Authorization': `Bearer ${localStorage.getItem('token')}`,
            'Content-Type': 'application/json'
          },
          body: JSON.stringify({ 
            booking_id: this.selectedCheckInOutBooking.id, 
            notes: this.checkInForm.notes || null 
          })
        });
        const data = await response.json();
        if (data.success) { 
          this.showToast('Equipment checked in successfully.', 'success');
          this.showCheckInModal = false;
          this.fetchMyBookings(); 
        } else { 
          this.showToast('Check-in failed: ' + data.message, 'error'); 
        }
      } catch (error) { 
        console.error('Error checking in:', error); 
        this.showToast('Network error occurred.', 'error');
      }
    },

    openCheckOutModal(booking) {
      this.selectedCheckInOutBooking = booking;
      this.checkOutForm.condition = 'good';
      this.checkOutForm.notes = '';
      this.showCheckOutModal = true;
    },
    async submitCheckOut() {
      if (this.checkOutForm.condition !== 'good' && !this.checkOutForm.notes.trim()) {
        this.showToast('Please provide notes explaining the damage.', 'error');
        return;
      }

      try {
        const response = await fetch('/api/member/checkin-checkout/check-out', {
          method: 'POST',
          headers: {
            'Authorization': `Bearer ${localStorage.getItem('token')}`,
            'Content-Type': 'application/json'
          },
          body: JSON.stringify({ 
            booking_id: this.selectedCheckInOutBooking.id, 
            condition: this.checkOutForm.condition, 
            notes: this.checkOutForm.notes || null 
          })
        });
        const data = await response.json();
        if (data.success) { 
          this.showToast('Equipment returned successfully.', 'success');
          this.showCheckOutModal = false;
          this.fetchMyBookings(); 
        } else { 
          this.showToast('Check-out failed: ' + data.message, 'error'); 
        }
      } catch (error) { 
        console.error('Error checking out:', error); 
        this.showToast('Network error occurred.', 'error');
      }
    },

    async cancelBooking(booking) {
      if (!confirm('Are you sure you want to cancel this booking?')) return;
      try {
        const response = await fetch(`/api/member/bookings/${booking.id}/cancel`, {
          method: 'POST',
          headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Accept' : 'application/json' }
        });
        const data = await response.json();
        if (data.success) {
          this.showToast('Booking cancelled successfully.', 'success');
          this.fetchMyBookings();
          this.fetchStatistics();
        } else {
          this.showToast('Cancellation failed: ' + data.message, 'error');
        }
      } catch (error) { 
        console.error('Error cancelling booking:', error); 
        this.showToast('Network error occurred.', 'error');
      }
    },

    // --- LOGIKA DOWNLOAD LAPORAN MANDIRI ---
    downloadCSVReport() {
      if (this.completedBookings.length === 0) {
        this.showToast('No history available to download.', 'error');
        return;
      }

      // Header CSV
      let csvContent = 'Booking Code,Equipment,Start Time,End Time,Actual Check-In,Actual Check-Out,Status\n';

      // Baris Data CSV
      this.completedBookings.forEach(booking => {
        const code = booking.booking_code || '-';
        const equipmentName = booking.equipment?.name || '-';
        const start = this.formatDateTime(booking.start_time).replace(/,/g, ''); // Hapus koma agar tidak merusak kolom CSV
        const end = this.formatDateTime(booking.end_time).replace(/,/g, '');
        const actualIn = this.formatDateTime(booking.actual_check_in).replace(/,/g, '');
        const actualOut = this.formatDateTime(booking.actual_check_out).replace(/,/g, '');
        const status = booking.status.toUpperCase();

        csvContent += `"${code}","${equipmentName}","${start}","${end}","${actualIn}","${actualOut}","${status}"\n`;
      });

      // Proses Download Blob
      const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' });
      const link = document.createElement('a');
      const url = URL.createObjectURL(blob);
      link.setAttribute('href', url);
      link.setAttribute('download', `My_Equipment_History_Report.csv`);
      link.style.visibility = 'hidden';
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
    },

    formatDateTime(dateStr) {
      if (!dateStr) return '-';
      const date = new Date(dateStr);
      return date.toLocaleString('en-US', { year: 'numeric', month: 'short', day: 'numeric', hour: '2-digit', minute: '2-digit', hour12: true });
    }
  },
  mounted() {
    if (this.token) { localStorage.setItem('token', this.token); } 
    this.fetchLocations();
    this.fetchEquipment();
    this.fetchMyBookings();
    this.fetchStatistics();
  }
}
</script>

<style scoped>
@keyframes fadeInDown {
  0% { opacity: 0; transform: translateY(-20px); }
  100% { opacity: 1; transform: translateY(0); }
}
.animate-fade-in-down {
  animation: fadeInDown 0.4s ease-out forwards;
}
</style>