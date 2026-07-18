<template>
  <div class="admin-dashboard min-h-screen bg-slate-50 dark:bg-slate-900 font-sans text-slate-800 dark:text-slate-200 transition-colors duration-300">
    
    <!-- HEADER -->
    <div class="bg-white/80 dark:bg-slate-900/80 backdrop-blur-md shadow-sm border-b border-slate-200 dark:border-slate-800 sticky top-0 z-30 transition-colors duration-300 no-print">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-5">
        <div class="flex justify-between items-center flex-wrap gap-4">
          <div>
            <h1 class="text-2xl font-bold text-slate-900 dark:text-white tracking-tight">Admin Dashboard</h1>
            <p class="text-slate-500 dark:text-slate-400 text-sm mt-1">Monitor resources, analytics, and manage bookings.</p>
          </div>
          <!-- EXPORT TO PDF BUTTON -->
          <button @click="exportToPDF" class="bg-slate-800 dark:bg-slate-100 text-white dark:text-slate-900 px-5 py-2.5 rounded-xl font-semibold hover:bg-slate-900 dark:hover:bg-white transition shadow-sm text-sm flex items-center gap-2 shrink-0">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"></path></svg>
            Save as PDF
          </button>
        </div>
      </div>
    </div>

    <!-- DOCUMENT TITLE FOR PDF (Only visible when printing) -->
    <div class="print-only hidden px-8 pt-8">
      <h1 class="text-3xl font-bold text-black border-b-2 border-black pb-2 mb-4">SmartHub Operational Report</h1>
      <p class="text-sm text-gray-600 mb-6">Generated on: {{ new Date().toLocaleString() }}</p>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-8">
      
      <!-- STATS CARDS -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 flex items-center space-x-4 hover:shadow-md transition-colors duration-300 print-box">
          <div class="p-3 bg-blue-50 dark:bg-blue-900/30 text-blue-600 dark:text-blue-400 rounded-xl">
            <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"></path></svg>
          </div>
          <div>
            <p class="text-slate-500 dark:text-slate-400 text-sm font-medium">Total Equipment</p>
            <h3 class="text-2xl font-bold text-slate-900 dark:text-white">{{ totalEquipment }}</h3>
          </div>
        </div>

        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 flex items-center space-x-4 hover:shadow-md transition-colors duration-300 print-box">
          <div class="p-3 bg-emerald-50 dark:bg-emerald-900/30 text-emerald-600 dark:text-emerald-400 rounded-xl">
            <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
          </div>
          <div>
            <p class="text-slate-500 dark:text-slate-400 text-sm font-medium">Available</p>
            <h3 class="text-2xl font-bold text-slate-900 dark:text-white">{{ availableEquipment }}</h3>
          </div>
        </div>

        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 flex items-center space-x-4 hover:shadow-md transition-colors duration-300 print-box">
          <div class="p-3 bg-amber-50 dark:bg-amber-900/30 text-amber-600 dark:text-amber-400 rounded-xl">
            <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
          </div>
          <div>
            <p class="text-slate-500 dark:text-slate-400 text-sm font-medium">Pending Requests</p>
            <h3 class="text-2xl font-bold text-slate-900 dark:text-white">{{ pendingBookings }}</h3>
          </div>
        </div>

        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 flex items-center space-x-4 hover:shadow-md transition-colors duration-300 print-box">
          <div class="p-3 bg-indigo-50 dark:bg-indigo-900/30 text-indigo-600 dark:text-indigo-400 rounded-xl">
            <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path></svg>
          </div>
          <div>
            <p class="text-slate-500 dark:text-slate-400 text-sm font-medium">Active Bookings</p>
            <h3 class="text-2xl font-bold text-slate-900 dark:text-white">{{ activeBookings }}</h3>
          </div>
        </div>
      </div>

      <!-- CHARTS OVERVIEW -->
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 transition-colors duration-300 print-box">
          <h3 class="text-lg font-bold text-slate-800 dark:text-white mb-4">Equipment Status Distribution</h3>
          <div class="h-64 flex items-center justify-center relative w-full">
            <Doughnut v-if="equipment.length" :data="equipmentChartData" :options="chartOptions" />
            <p v-else class="text-slate-400 dark:text-slate-500 text-sm">No equipment data available.</p>
          </div>
        </div>
        <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 transition-colors duration-300 print-box">
          <h3 class="text-lg font-bold text-slate-800 dark:text-white mb-4">Booking Overview</h3>
          <div class="h-64 flex items-center justify-center relative w-full">
            <Bar v-if="bookings.length" :data="bookingChartData" :options="chartOptions" />
            <p v-else class="text-slate-400 dark:text-slate-500 text-sm">No booking data available.</p>
          </div>
        </div>
      </div>

      <!-- MAIN TAB CONTENT -->
      <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden transition-colors duration-300 print-box">
        
        <!-- TABS NAVIGATION -->
        <div class="p-4 bg-slate-50 dark:bg-slate-800/50 border-b border-slate-100 dark:border-slate-700 no-print">
          <nav class="flex space-x-2 overflow-x-auto">
            <button @click="activeTab = 'equipment'" :class="[activeTab === 'equipment' ? 'bg-blue-600 text-white shadow' : 'bg-transparent text-slate-600 dark:text-slate-400 hover:bg-slate-200 dark:hover:bg-slate-700', 'px-5 py-2.5 rounded-lg font-semibold text-sm transition-all duration-200 whitespace-nowrap']">
              Equipment Directory
            </button>
            <button @click="activeTab = 'bookings'" :class="[activeTab === 'bookings' ? 'bg-blue-600 text-white shadow' : 'bg-transparent text-slate-600 dark:text-slate-400 hover:bg-slate-200 dark:hover:bg-slate-700', 'px-5 py-2.5 rounded-lg font-semibold text-sm transition-all duration-200 whitespace-nowrap']">
              Booking Management
            </button>
            <button @click="activeTab = 'analytics'" :class="[activeTab === 'analytics' ? 'bg-blue-600 text-white shadow' : 'bg-transparent text-slate-600 dark:text-slate-400 hover:bg-slate-200 dark:hover:bg-slate-700', 'px-5 py-2.5 rounded-lg font-semibold text-sm transition-all duration-200 whitespace-nowrap flex items-center gap-2']">
              Analytics & Alerts
              <span v-if="overdueBookings.length > 0" class="bg-red-500 text-white px-2 py-0.5 rounded-full text-xs font-bold">{{ overdueBookings.length }}</span>
            </button>
          </nav>
        </div>

        <div class="p-6">
          
          <!-- TAB: EQUIPMENT -->
          <div v-show="activeTab === 'equipment'">
            <div class="flex flex-col sm:flex-row justify-between items-center mb-6 gap-4 no-print">
              <div class="flex-1 w-full flex gap-3">
                <div class="relative flex-1 max-w-md">
                  <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <svg class="h-5 w-5 text-slate-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
                  </div>
                  <input v-model="equipmentSearch" type="text" placeholder="Search by SKU, Name, or Type..." class="block w-full pl-10 pr-3 py-2 border border-slate-200 dark:border-slate-600 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none transition text-sm bg-white dark:bg-slate-900 dark:text-white"/>
                </div>
                <select v-model="equipmentStatusFilter" class="px-4 py-2 border border-slate-200 dark:border-slate-600 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none transition text-sm bg-white dark:bg-slate-900 dark:text-white">
                  <option value="">All Status</option>
                  <option value="available">Available</option>
                  <option value="maintenance">Maintenance</option>
                  <option value="retired">Retired</option>
                  <option value="in_use">In Use</option>
                </select>
              </div>
              <button @click="openAddEquipmentModal" class="bg-blue-600 text-white px-5 py-2 rounded-xl hover:bg-blue-700 font-medium transition shadow-sm flex items-center space-x-2 text-sm">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path></svg>
                <span>Add Equipment</span>
              </button>
            </div>

            <div class="overflow-x-auto border border-slate-100 dark:border-slate-700 rounded-xl">
              <table class="w-full text-left border-collapse print-table">
                <thead class="bg-slate-50 dark:bg-slate-800/50 border-b border-slate-100 dark:border-slate-700">
                  <tr>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider no-print">Photo</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">SKU</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Name</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Type</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Stock</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Status</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider no-print">Actions</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 dark:divide-slate-700 bg-white dark:bg-slate-800">
                  <tr v-for="item in filteredEquipment" :key="item.id" class="hover:bg-slate-50 dark:hover:bg-slate-700/50 transition">
                    <td class="px-5 py-3 no-print">
                      <div class="h-10 w-10 rounded-lg bg-slate-100 dark:bg-slate-900 border border-slate-200 dark:border-slate-700 overflow-hidden flex items-center justify-center shrink-0">
                        <img v-if="item.photo" :src="item.photo" class="h-full w-full object-cover" />
                        <svg v-else class="w-5 h-5 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"></path></svg>
                      </div>
                    </td>
                    <td class="px-5 py-4 text-sm text-slate-500 dark:text-slate-400 font-mono">{{ item.sku || '-' }}</td>
                    <td class="px-5 py-4 text-sm text-slate-900 dark:text-white font-semibold">{{ item.name }}</td>
                    <td class="px-5 py-4 text-sm text-slate-600 dark:text-slate-300">{{ item.type || '-' }}</td>
                    <td class="px-5 py-4 text-sm text-slate-900 dark:text-white font-medium">{{ item.stock }}</td>
                    <td class="px-5 py-4 text-sm">
                      <span :class="[
                        'px-3 py-1 rounded-full text-[11px] font-bold tracking-wide uppercase',
                        item.status === 'available' ? 'bg-emerald-100 dark:bg-emerald-900/30 text-emerald-700 dark:text-emerald-400' :
                        item.status === 'maintenance' ? 'bg-amber-100 dark:bg-amber-900/30 text-amber-700 dark:text-amber-400' :
                        item.status === 'in_use' ? 'bg-indigo-100 dark:bg-indigo-900/30 text-indigo-700 dark:text-indigo-400' :
                        'bg-red-100 dark:bg-red-900/30 text-red-700 dark:text-red-400'
                      ]">
                        {{ item.status }}
                      </span>
                    </td>
                    <td class="px-5 py-4 text-sm font-medium no-print">
                      <div class="flex flex-wrap gap-3">
                        <button @click="editEquipment(item)" class="text-blue-600 dark:text-blue-400 hover:text-blue-800 transition">Edit</button>
                        <button v-if="['available'].includes(item.status)" @click="markMaintenance(item)" class="text-purple-600 dark:text-purple-400 hover:text-purple-800 transition">Maintenance</button>
                        <button v-if="item.status !== 'retired'" @click="retireEquipment(item)" class="text-amber-500 dark:text-amber-400 hover:text-amber-700 transition">Retire</button>
                        <button @click="deleteEquipment(item.id)" class="text-red-500 dark:text-red-400 hover:text-red-700 transition">Delete</button>
                      </div>
                    </td>
                  </tr>
                  <tr v-if="filteredEquipment.length === 0">
                    <td colspan="7" class="px-5 py-12 text-center text-slate-400"><p>No equipment found.</p></td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- TAB: BOOKINGS -->
          <div v-show="activeTab === 'bookings'">
            <div class="flex flex-col sm:flex-row justify-between items-center mb-6 gap-4 no-print">
              <h2 class="text-xl font-bold text-slate-900 dark:text-white">Booking Pipeline</h2>
              <div class="flex items-center gap-3">
                <select v-model="bookingStatusFilter" class="px-4 py-2 border border-slate-200 dark:border-slate-600 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none transition text-sm bg-white dark:bg-slate-900 dark:text-white">
                  <option value="">All Status</option>
                  <option value="pending">Pending</option>
                  <option value="checked_in">Checked In (Approved)</option>
                  <option value="in_use">In Use</option>
                  <option value="completed">Completed</option>
                  <option value="cancelled">Cancelled</option>
                </select>
                <!-- EXPORT CSV BUTTON -->
                <button @click="downloadBookingsCSV" class="bg-indigo-600 text-white px-4 py-2 rounded-xl text-sm font-semibold flex items-center gap-2 hover:bg-indigo-700 transition shadow-sm shrink-0">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3M3 17V7a2 2 0 012-2h6l2 2h6a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"></path></svg>
                  Export CSV
                </button>
              </div>
            </div>

            <div class="overflow-x-auto border border-slate-100 dark:border-slate-700 rounded-xl">
              <table class="w-full text-left border-collapse print-table">
                <thead class="bg-slate-50 dark:bg-slate-800/50 border-b border-slate-100 dark:border-slate-700">
                  <tr>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Code</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">User</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Equipment</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Timeline</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider">Status</th>
                    <th class="px-5 py-4 text-xs font-bold text-slate-500 dark:text-slate-400 uppercase tracking-wider no-print">Actions</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 dark:divide-slate-700 bg-white dark:bg-slate-800">
                  <tr v-for="booking in filteredBookings" :key="booking.id" class="hover:bg-slate-50 dark:hover:bg-slate-700/50 transition">
                    <td class="px-5 py-4 text-sm text-slate-500 dark:text-slate-400 font-mono">{{ booking.booking_code || '-' }}</td>
                    <td class="px-5 py-4 text-sm text-slate-900 dark:text-white font-semibold">{{ booking.user?.name || 'Unknown' }}</td>
                    <td class="px-5 py-4 text-sm text-slate-600 dark:text-slate-300">{{ booking.equipment?.name || 'Unknown' }}</td>
                    <td class="px-5 py-4 text-sm text-slate-600 dark:text-slate-300">
                      <div class="flex flex-col space-y-1">
                        <span class="text-xs"><span class="font-medium text-slate-400">Start:</span> {{ formatDateTime(booking.start_time) }}</span>
                        <span class="text-xs"><span class="font-medium text-slate-400">End:</span> {{ formatDateTime(booking.end_time) }}</span>
                      </div>
                    </td>
                    <td class="px-5 py-4 text-sm">
                      <span :class="[
                        'px-3 py-1 rounded-full text-[11px] font-bold tracking-wide uppercase',
                        booking.status === 'pending' ? 'bg-amber-100 dark:bg-amber-900/30 text-amber-700 dark:text-amber-400' :
                        booking.status === 'checked_in' ? 'bg-indigo-100 dark:bg-indigo-900/30 text-indigo-700 dark:text-indigo-400' :
                        booking.status === 'in_use' ? 'bg-emerald-100 dark:bg-emerald-900/30 text-emerald-700 dark:text-emerald-400' :
                        booking.status === 'completed' ? 'bg-slate-100 dark:bg-slate-700 text-slate-700 dark:text-slate-300' :
                        'bg-red-100 dark:bg-red-900/30 text-red-700 dark:text-red-400'
                      ]">
                        {{ booking.status.replace('_', ' ') }}
                      </span>
                    </td>
                    <td class="px-5 py-4 text-sm font-medium no-print">
                      <div class="flex flex-wrap gap-2">
                        <button v-if="booking.status === 'pending'" @click="approveBooking(booking)" class="text-emerald-600 dark:text-emerald-400 hover:text-emerald-800 transition bg-emerald-50 dark:bg-emerald-900/20 px-3 py-1.5 rounded-lg">Approve</button>
                        <button v-if="booking.status === 'pending'" @click="rejectBooking(booking)" class="text-red-600 dark:text-red-400 hover:text-red-800 transition bg-red-50 dark:bg-red-900/20 px-3 py-1.5 rounded-lg">Reject</button>
                        <button v-if="['in_use', 'checked_in'].includes(booking.status)" @click="overrideBooking(booking)" class="text-orange-600 dark:text-orange-400 hover:text-orange-800 transition bg-orange-50 dark:bg-orange-900/20 px-3 py-1.5 rounded-lg">Override</button>
                        <button @click="viewBooking(booking)" class="text-blue-600 dark:text-blue-400 hover:text-blue-800 transition bg-blue-50 dark:bg-blue-900/20 px-3 py-1.5 rounded-lg">Detail</button>
                      </div>
                    </td>
                  </tr>
                  <tr v-if="filteredBookings.length === 0">
                    <td colspan="6" class="px-5 py-12 text-center text-slate-400"><p>No booking requests found.</p></td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- TAB: ANALYTICS & ALERTS -->
          <div v-show="activeTab === 'analytics'" class="space-y-8">
            <!-- Overdue Alerts -->
            <div class="bg-white dark:bg-slate-800 rounded-2xl border border-red-200 dark:border-red-900/50 overflow-hidden shadow-sm print-box print-break-inside">
              <div class="bg-red-50 dark:bg-red-900/20 p-4 border-b border-red-100 dark:border-red-900/50 flex items-center justify-between">
                <h3 class="text-lg font-bold text-red-800 dark:text-red-400 flex items-center gap-2">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                  Late Return Tracker (Overdue)
                </h3>
                <span class="px-3 py-1 bg-red-100 dark:bg-red-900/50 text-red-700 dark:text-red-300 rounded-full text-xs font-bold">{{ overdueBookings.length }} Action Required</span>
              </div>
              <div class="p-0 overflow-x-auto">
                <table class="w-full text-left print-table">
                  <thead class="bg-slate-50 dark:bg-slate-800/50">
                    <tr>
                      <th class="px-5 py-3 text-xs font-bold text-slate-500 uppercase">User</th>
                      <th class="px-5 py-3 text-xs font-bold text-slate-500 uppercase">Equipment</th>
                      <th class="px-5 py-3 text-xs font-bold text-slate-500 uppercase">Due Date</th>
                      <th class="px-5 py-3 text-xs font-bold text-slate-500 uppercase no-print">Actions</th>
                    </tr>
                  </thead>
                  <tbody class="divide-y divide-slate-100 dark:divide-slate-700">
                    <tr v-for="booking in overdueBookings" :key="'overdue-'+booking.id" class="bg-red-50/30 dark:bg-red-900/10">
                      <td class="px-5 py-3 text-sm font-medium">{{ booking.user?.name }}</td>
                      <td class="px-5 py-3 text-sm text-slate-600 dark:text-slate-300">{{ booking.equipment?.name }}</td>
                      <td class="px-5 py-3 text-sm font-bold text-red-600 dark:text-red-400">{{ formatDateTime(booking.end_time) }}</td>
                      <td class="px-5 py-3 text-sm no-print">
                        <button @click="overrideBooking(booking)" class="text-xs bg-red-600 text-white px-3 py-1.5 rounded-lg hover:bg-red-700">Force Return</button>
                      </td>
                    </tr>
                    <tr v-if="overdueBookings.length === 0">
                      <td colspan="4" class="px-5 py-6 text-center text-sm text-slate-500">All equipments are returned on time.</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
              <!-- Top Equipment -->
              <div class="bg-white dark:bg-slate-800 rounded-2xl border border-slate-100 dark:border-slate-700 overflow-hidden shadow-sm print-box">
                <div class="p-4 border-b border-slate-100 dark:border-slate-700 bg-slate-50 dark:bg-slate-800/50">
                  <h3 class="text-lg font-bold text-slate-800 dark:text-white">Top Rented Equipment</h3>
                </div>
                <ul class="divide-y divide-slate-100 dark:divide-slate-700">
                  <li v-for="(item, index) in topEquipment" :key="'top-'+index" class="p-4 flex items-center justify-between">
                    <div class="flex items-center gap-3">
                      <div class="w-8 h-8 rounded-full bg-blue-100 dark:bg-blue-900/30 text-blue-600 dark:text-blue-400 flex items-center justify-center font-bold text-sm">{{ index + 1 }}</div>
                      <div><p class="font-semibold text-sm text-slate-900 dark:text-white">{{ item.name }}</p></div>
                    </div>
                    <span class="text-sm font-bold text-slate-500 dark:text-slate-400">{{ item.count }} Bookings</span>
                  </li>
                  <li v-if="topEquipment.length === 0" class="p-6 text-center text-sm text-slate-500">No data available.</li>
                </ul>
              </div>

              <!-- Damage & Maintenance -->
              <div class="bg-white dark:bg-slate-800 rounded-2xl border border-slate-100 dark:border-slate-700 overflow-hidden shadow-sm print-box">
                <div class="p-4 border-b border-slate-100 dark:border-slate-700 bg-slate-50 dark:bg-slate-800/50">
                  <h3 class="text-lg font-bold text-slate-800 dark:text-white">Damage & Maintenance Tracking</h3>
                </div>
                <div class="p-0 overflow-y-auto max-h-80 print-auto-height">
                  <ul class="divide-y divide-slate-100 dark:divide-slate-700">
                    <li v-for="item in maintenanceEquipment" :key="'maint-'+item.id" class="p-4">
                      <div class="flex justify-between items-start mb-1">
                        <span class="font-semibold text-sm text-slate-900 dark:text-white">{{ item.name }}</span>
                        <span class="text-xs px-2 py-0.5 bg-amber-100 text-amber-800 rounded-md">In Repair</span>
                      </div>
                      <p class="text-xs text-slate-500 dark:text-slate-400 line-clamp-2 print-text">{{ item.condition_notes || 'No specific damage details provided.' }}</p>
                    </li>
                    <li v-if="maintenanceEquipment.length === 0" class="p-6 text-center text-sm text-slate-500">All equipment are functioning well!</li>
                  </ul>
                </div>
              </div>
            </div>

          </div>

        </div>
      </div>
    </div>

    <!-- MODALS (Hidden during print automatically) -->
    <!-- ADD/EDIT EQUIPMENT MODAL -->
    <div v-if="showEquipmentModal" class="fixed inset-0 z-50 overflow-y-auto bg-slate-900/60 backdrop-blur-sm flex items-center justify-center p-4 transition-opacity no-print">
      <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-2xl w-full max-w-lg p-7 border border-slate-200 dark:border-slate-700">
        <div class="flex justify-between items-center mb-5 border-b border-slate-100 dark:border-slate-700 pb-4">
          <h3 class="text-xl font-bold text-slate-900 dark:text-white">{{ isEditingEquipment ? 'Edit Equipment' : 'Add New Equipment' }}</h3>
          <button @click="showEquipmentModal = false" class="text-slate-400 hover:text-slate-600"><svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg></button>
        </div>
        <form @submit.prevent="submitEquipment" class="max-h-[65vh] overflow-y-auto pr-2 space-y-4">
          <div><label class="block text-sm font-semibold mb-1.5">Photo</label><input type="file" @change="handlePhotoUpload" accept="image/*" class="w-full border rounded-xl bg-slate-50 text-sm outline-none cursor-pointer p-2"></div>
          <div class="grid grid-cols-2 gap-5">
            <div><label class="block text-sm font-semibold mb-1.5">SKU</label><input v-model="equipmentForm.sku" type="text" required class="w-full border rounded-xl px-4 py-2 text-sm outline-none"></div>
            <div><label class="block text-sm font-semibold mb-1.5">Type</label><input v-model="equipmentForm.type" type="text" required class="w-full border rounded-xl px-4 py-2 text-sm outline-none"></div>
          </div>
          <div><label class="block text-sm font-semibold mb-1.5">Equipment Name</label><input v-model="equipmentForm.name" type="text" required class="w-full border rounded-xl px-4 py-2 text-sm outline-none"></div>
          <div class="grid grid-cols-2 gap-5">
            <div><label class="block text-sm font-semibold mb-1.5">Stock</label><input v-model="equipmentForm.stock" type="number" min="1" required class="w-full border rounded-xl px-4 py-2 text-sm outline-none"></div>
            <div><label class="block text-sm font-semibold mb-1.5">Location</label><input v-model="equipmentForm.location" type="text" required class="w-full border rounded-xl px-4 py-2 text-sm outline-none"></div>
          </div>
          <div><label class="block text-sm font-semibold mb-1.5">Condition Notes</label><textarea v-model="equipmentForm.condition_notes" rows="2" class="w-full border rounded-xl px-4 py-2 text-sm outline-none resize-none"></textarea></div>
          <div>
            <label class="block text-sm font-semibold mb-1.5">Status</label>
            <select v-model="equipmentForm.status" class="w-full border rounded-xl px-4 py-2 text-sm outline-none">
              <option value="available">Available</option>
              <option value="maintenance">Maintenance</option>
              <option value="retired">Retired</option>
              <option value="in_use">In Use</option>
            </select>
          </div>
        </form>
        <div class="flex justify-end space-x-3 mt-8 pt-4 border-t">
          <button type="button" @click="showEquipmentModal = false" class="px-5 py-2.5 rounded-xl font-medium text-slate-600 bg-slate-100">Cancel</button>
          <button type="submit" @click="submitEquipment" class="px-5 py-2.5 bg-blue-600 text-white rounded-xl font-medium shadow-sm" :disabled="loading">{{ loading ? 'Processing...' : 'Save Changes' }}</button>
        </div>
      </div>
    </div>

    <!-- VIEW BOOKING MODAL -->
    <div v-if="showViewBookingModal && selectedBooking" class="fixed inset-0 z-50 overflow-y-auto bg-slate-900/60 backdrop-blur-sm flex items-center justify-center p-4 transition-opacity no-print">
      <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-2xl w-full max-w-lg p-7 border border-slate-200 dark:border-slate-700">
        <div class="flex justify-between items-center mb-5 border-b pb-4">
          <h3 class="text-xl font-bold text-slate-900 dark:text-white">Booking Details</h3>
          <button @click="showViewBookingModal = false" class="text-slate-400 hover:text-slate-600"><svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg></button>
        </div>
        <div class="space-y-4 text-sm max-h-[60vh] overflow-y-auto pr-2 text-slate-700 dark:text-slate-300">
          <div class="flex justify-between"><span class="font-semibold text-slate-500">Booking Code</span><span class="font-mono bg-slate-100 px-2 py-0.5 rounded font-bold">{{ selectedBooking.booking_code || '-' }}</span></div>
          <div class="flex justify-between"><span class="font-semibold text-slate-500">User Name</span><span class="font-medium text-slate-900 dark:text-white">{{ selectedBooking.user?.name || '-' }}</span></div>
          <div class="flex justify-between"><span class="font-semibold text-slate-500">Equipment</span><span class="font-medium text-slate-900 dark:text-white">{{ selectedBooking.equipment?.name || '-' }}</span></div>
          <div class="bg-slate-50 p-4 rounded-xl border my-4 space-y-2">
            <div class="flex justify-between"><span class="font-semibold text-slate-500">Start Time</span><span>{{ formatDateTime(selectedBooking.start_time) }}</span></div>
            <div class="flex justify-between"><span class="font-semibold text-slate-500">End Time</span><span>{{ formatDateTime(selectedBooking.end_time) }}</span></div>
          </div>
          <div class="flex justify-between"><span class="font-semibold text-slate-500">Actual Check-In</span><span>{{ formatDateTime(selectedBooking.actual_check_in) }}</span></div>
          <div class="flex justify-between"><span class="font-semibold text-slate-500">Actual Check-Out</span><span>{{ formatDateTime(selectedBooking.actual_check_out) }}</span></div>
          <div class="flex justify-between items-center mt-2"><span class="font-semibold text-slate-500">Status</span><span class="px-3 py-1 rounded-full text-[11px] font-bold uppercase bg-slate-100">{{ selectedBooking.status.replace('_', ' ') }}</span></div>
          <div class="mt-6 pt-4 border-t"><span class="font-semibold text-slate-500 block mb-2">Admin Notes</span><p class="text-slate-600 bg-slate-50 p-4 rounded-xl border whitespace-pre-line">{{ selectedBooking.admin_notes || 'No notes.' }}</p></div>
        </div>
        <div class="flex justify-end mt-8"><button @click="showViewBookingModal = false" class="px-5 py-2.5 bg-slate-800 text-white rounded-xl">Close</button></div>
      </div>
    </div>

  </div>
</template>

<script>
import { Doughnut, Bar } from 'vue-chartjs'
import { Chart as ChartJS, Title, Tooltip, Legend, BarElement, CategoryScale, LinearScale, ArcElement } from 'chart.js'

ChartJS.register(Title, Tooltip, Legend, BarElement, CategoryScale, LinearScale, ArcElement)

export default {
  name: 'AdminDashboard',
  components: { Doughnut, Bar },
  props: { token: { type: String, required: false } },
  data() {
    return {
      activeTab: 'equipment', 
      equipment: [],
      bookings: [],
      equipmentSearch: '',
      equipmentStatusFilter: '',
      bookingStatusFilter: '',
      loading: false,
      
      showEquipmentModal: false,
      isEditingEquipment: false,
      editingEquipmentId: null,
      
      equipmentForm: { sku: '', name: '', type: '', stock: 1, location: '', condition_notes: '', status: 'available', photo: null },
      showViewBookingModal: false,
      selectedBooking: null,

      chartOptions: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: { legend: { position: 'bottom', labels: { font: { family: "'Inter', sans-serif" } } } }
      }
    }
  },
  computed: {
    totalEquipment() { return this.equipment.length; },
    availableEquipment() { return this.equipment.filter(e => e.status === 'available').length; },
    pendingBookings() { return this.bookings.filter(b => b.status === 'pending').length; },
    activeBookings() { return this.bookings.filter(b => b.status === 'in_use' || b.status === 'checked_in').length; },
    
    overdueBookings() {
      const now = new Date().getTime();
      return this.bookings.filter(b => b.status === 'in_use' && new Date(b.end_time).getTime() < now);
    },
    topEquipment() {
      const counts = {};
      this.bookings.forEach(b => {
        if (!b.equipment) return;
        if (!counts[b.equipment.id]) { counts[b.equipment.id] = { name: b.equipment.name, count: 0 }; }
        counts[b.equipment.id].count++;
      });
      return Object.values(counts).sort((a, b) => b.count - a.count).slice(0, 5);
    },
    maintenanceEquipment() { return this.equipment.filter(e => e.status === 'maintenance'); },

    filteredEquipment() {
      return this.equipment.filter(e => {
        const search = this.equipmentSearch.toLowerCase();
        const matchesSearch = e.name.toLowerCase().includes(search) || (e.sku && e.sku.toLowerCase().includes(search)) || (e.type && e.type.toLowerCase().includes(search));
        const matchesStatus = !this.equipmentStatusFilter || e.status === this.equipmentStatusFilter;
        return matchesSearch && matchesStatus;
      });
    },
    filteredBookings() {
      return this.bookings.filter(b => !this.bookingStatusFilter || b.status === this.bookingStatusFilter);
    },

    equipmentChartData() {
      const available = this.equipment.filter(e => e.status === 'available').length;
      const maintenance = this.equipment.filter(e => e.status === 'maintenance').length;
      const inUse = this.equipment.filter(e => e.status === 'in_use').length;
      const retired = this.equipment.filter(e => e.status === 'retired').length;
      return { labels: ['Available', 'Maintenance', 'In Use', 'Retired'], datasets: [{ backgroundColor: ['#10b981', '#f59e0b', '#6366f1', '#ef4444'], borderWidth: 0, data: [available, maintenance, inUse, retired] }] }
    },
    bookingChartData() {
      const pending = this.bookings.filter(b => b.status === 'pending').length;
      const checked_in = this.bookings.filter(b => b.status === 'checked_in').length;
      const in_use = this.bookings.filter(b => b.status === 'in_use').length;
      const completed = this.bookings.filter(b => b.status === 'completed').length;
      const cancelled = this.bookings.filter(b => b.status === 'cancelled').length;
      return { labels: ['Pending', 'Checked In', 'In Use', 'Completed', 'Cancelled'], datasets: [{ label: 'Number of Bookings', backgroundColor: ['#f59e0b', '#6366f1', '#10b981', '#94a3b8', '#ef4444'], borderRadius: 6, data: [pending, checked_in, in_use, completed, cancelled] }] }
    }
  },
  methods: {
    async fetchEquipment() {
      try {
        const response = await fetch('/api/admin/equipments', { headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Accept': 'application/json' } });
        const data = await response.json();
        if (data.success) { this.equipment = data.data.data || data.data; }
      } catch (error) { console.error('Error fetching equipment:', error); }
    },

    async fetchBookings() {
      try {
        const response = await fetch('/api/admin/bookings', { headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Accept': 'application/json' } });
        const data = await response.json();
        if (data.success) { this.bookings = data.data.data || data.data; }
      } catch (error) { console.error('Error fetching bookings:', error); }
    },

    handlePhotoUpload(event) { this.equipmentForm.photo = event.target.files[0]; },

    openAddEquipmentModal() {
      this.isEditingEquipment = false;
      this.editingEquipmentId = null;
      this.equipmentForm = { sku: '', name: '', type: '', stock: 1, location: '', condition_notes: '', status: 'available', photo: null };
      this.showEquipmentModal = true;
    },

    editEquipment(item) {
      this.isEditingEquipment = true;
      this.editingEquipmentId = item.id;
      this.equipmentForm = { ...item, photo: null };
      this.showEquipmentModal = true;
    },

    async submitEquipment() {
      this.loading = true;
      const url = this.isEditingEquipment ? `/api/admin/equipments/${this.editingEquipmentId}` : '/api/admin/equipments';
      const formData = new FormData();
      Object.keys(this.equipmentForm).forEach(key => {
        if (this.equipmentForm[key] !== null && this.equipmentForm[key] !== undefined) formData.append(key, this.equipmentForm[key]);
      });
      if (this.isEditingEquipment) formData.append('_method', 'PUT');

      try {
        const response = await fetch(url, { method: 'POST', headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Accept': 'application/json' }, body: formData });
        const data = await response.json();
        if (data.success) { this.showEquipmentModal = false; this.fetchEquipment(); } 
        else { alert(`Failed:\n${data.message}`); }
      } catch (error) { console.error('Error:', error); } finally { this.loading = false; }
    },

    async markMaintenance(item) {
      const reason = prompt(`Enter reason for putting "${item.name}" into maintenance:`);
      if (reason === null) return;
      
      const formData = new FormData();
      formData.append('name', item.name);
      formData.append('stock', item.stock);
      formData.append('status', 'maintenance');
      formData.append('condition_notes', reason);
      formData.append('_method', 'PUT');

      try {
        const response = await fetch(`/api/admin/equipments/${item.id}`, { method: 'POST', headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Accept': 'application/json' }, body: formData });
        const data = await response.json();
        if (data.success) { this.fetchEquipment(); } else { alert(data.message); }
      } catch (error) { console.error(error); }
    },

    async retireEquipment(item) {
      if (!confirm(`Are you sure you want to retire "${item.name}"?`)) return;
      const formData = new FormData();
      formData.append('name', item.name);
      formData.append('stock', item.stock);
      formData.append('status', 'retired'); 
      formData.append('_method', 'PUT');

      try {
        const response = await fetch(`/api/admin/equipments/${item.id}`, { method: 'POST', headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Accept': 'application/json' }, body: formData });
        const data = await response.json();
        if (data.success) { this.fetchEquipment(); } else { alert(data.message); }
      } catch (error) { console.error(error); }
    },

    async deleteEquipment(id) {
      if (!confirm('Are you sure you want to delete this equipment?')) return;
      try {
        const response = await fetch(`/api/admin/equipments/${id}`, { method: 'DELETE', headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Accept': 'application/json' } });
        const data = await response.json();
        if (data.success) { this.fetchEquipment(); } else { alert(data.message); }
      } catch (error) { console.error(error); }
    },

    viewBooking(booking) { this.selectedBooking = booking; this.showViewBookingModal = true; },

    async approveBooking(booking) {
      if(!confirm(`Approve booking untuk ${booking.equipment?.name}?`)) return;
      try {
          const response = await fetch(`/api/admin/bookings/${booking.id}/approve`, { method: 'POST', headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Content-Type': 'application/json', 'Accept': 'application/json' } });
          const data = await response.json();
          if (data.success) { this.fetchBookings(); this.fetchEquipment(); } else { alert(data.message); }
      } catch (error) { console.error(error); }
    },

    async rejectBooking(booking) {
      const reason = prompt('Masukkan alasan penolakan:');
      if (reason === null) return; 
      try {
          const response = await fetch(`/api/admin/bookings/${booking.id}/reject`, {
              method: 'POST', headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Content-Type': 'application/json', 'Accept': 'application/json' },
              body: JSON.stringify({ admin_notes: reason || 'Rejected without notes' })
          });
          const data = await response.json();
          if (data.success) { this.fetchBookings(); } else { alert(data.message); }
      } catch (error) { console.error(error); }
    },

    async overrideBooking(booking) {
      const reason = prompt(`[MANUAL OVERRIDE]\nEnter reason to forcefully complete/close this booking for ${booking.user?.name}:`);
      if (reason === null) return;
      try {
        const response = await fetch(`/api/admin/bookings/${booking.id}/override`, {
          method: 'POST', headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Content-Type': 'application/json', 'Accept': 'application/json' },
          body: JSON.stringify({ status: 'completed', admin_notes: `[OVERRIDE BY ADMIN]: ${reason}` })
        });
        if(response.status === 404) { alert('Endpoint override belum dibuat di backend.'); return; }
        const data = await response.json();
        if (data.success) { this.fetchBookings(); this.fetchEquipment(); } else { alert(data.message); }
      } catch (error) { console.error(error); }
    },

    // --- CSV & PDF EXPORT LOGIC ---
    downloadBookingsCSV() {
      if (this.filteredBookings.length === 0) {
        alert('No data available to download.'); return;
      }
      
      let csvContent = 'Booking Code,User,Equipment,Start Time,End Time,Actual Check-In,Actual Check-Out,Status,Admin Notes\n';
      
      this.filteredBookings.forEach(b => {
        const code = b.booking_code || '-';
        const user = b.user?.name || '-';
        const eq = b.equipment?.name || '-';
        const start = this.formatDateTime(b.start_time).replace(/,/g, '');
        const end = this.formatDateTime(b.end_time).replace(/,/g, '');
        const inTime = this.formatDateTime(b.actual_check_in).replace(/,/g, '');
        const outTime = this.formatDateTime(b.actual_check_out).replace(/,/g, '');
        const status = b.status;
        const notes = (b.admin_notes || '').replace(/\n/g, ' ').replace(/,/g, ';');
        
        csvContent += `"${code}","${user}","${eq}","${start}","${end}","${inTime}","${outTime}","${status}","${notes}"\n`;
      });
      
      const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' });
      const link = document.createElement('a');
      link.href = URL.createObjectURL(blob);
      link.download = `Admin_Bookings_Report_${new Date().toISOString().slice(0,10)}.csv`;
      link.click();
    },

    exportToPDF() {
      // Membuka dialog print browser yang otomatis di-format sebagai PDF berkat CSS Print
      window.print();
    },

    formatDateTime(dateStr) {
      if (!dateStr) return '-';
      return new Date(dateStr).toLocaleString('en-US', { year: 'numeric', month: 'short', day: 'numeric', hour: '2-digit', minute: '2-digit', hour12: true });
    }
  },
  mounted() {
    if (this.token) { localStorage.setItem('token', this.token); }
    this.fetchEquipment();
    this.fetchBookings();
  }
}
</script>

<style>
/* PENGATURAN CSS KHUSUS UNTUK EXPORT PDF MENGGUNAKAN WINDOW.PRINT() */
@media print {
  /* Sembunyikan elemen yang tidak perlu dicetak (Tombol, Navigasi, dll) */
  .no-print {
    display: none !important;
  }
  
  /* Tampilkan judul dokumen saat PDF dicetak */
  .print-only {
    display: block !important;
  }

  /* Reset layout dasar untuk mode dokumen/kertas */
  body, .admin-dashboard {
    background: white !important;
    color: black !important;
  }

  /* Hilangkan bayangan dan border tebal untuk membuat kertas lebih bersih */
  .print-box {
    box-shadow: none !important;
    border: 1px solid #ccc !important;
    background: white !important;
    margin-bottom: 20px !important;
    page-break-inside: avoid;
  }

  /* Pastikan Chart / Canvas terender dengan baik dan tidak terpotong */
  canvas {
    max-width: 100% !important;
    height: auto !important;
  }

  /* Pastikan tabel rapi pada mode print */
  .print-table th, .print-table td {
    border: 1px solid #ddd;
    padding: 8px;
    color: black !important;
  }
  
  /* Jangan potong baris dalam tabel */
  .print-table tr {
    page-break-inside: avoid;
  }

  /* Paksa background color (seperti warna badge status) untuk ter-print */
  * {
    -webkit-print-color-adjust: exact !important;
    print-color-adjust: exact !important;
  }
}

/* Sembunyikan elemen print-only pada layar biasa */
@media screen {
  .print-only {
    display: none !important;
  }
}
</style>