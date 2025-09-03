<template>
  <div class="min-h-screen bg-gray-50">
    <nav class="bg-white shadow">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16">
          <div class="flex items-center">
            <h1 class="text-xl font-semibold text-gray-900">Travel Planner Dashboard</h1>
          </div>
          <div class="flex items-center space-x-4">
            <button
              @click="logout"
              class="bg-red-600 text-white px-4 py-2 rounded-md text-sm font-medium hover:bg-red-700"
            >
              Logout
            </button>
          </div>
        </div>
      </div>
    </nav>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Create New Itinerary -->
      <div class="bg-white rounded-lg shadow p-6 mb-8">
        <h2 class="text-lg font-medium text-gray-900 mb-4">Create New Itinerary</h2>
        <form @submit.prevent="createItinerary" class="space-y-4">
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700">Destination</label>
              <input
                v-model="newItinerary.destination"
                type="text"
                required
                class="mt-1 block w-full border border-gray-300 rounded-md px-3 py-2 focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="e.g., Paris, France"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700">Start Date</label>
              <input
                v-model="newItinerary.start_date"
                type="date"
                required
                class="mt-1 block w-full border border-gray-300 rounded-md px-3 py-2 focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700">End Date</label>
              <input
                v-model="newItinerary.end_date"
                type="date"
                required
                class="mt-1 block w-full border border-gray-300 rounded-md px-3 py-2 focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700">Preferences</label>
            <textarea
              v-model="newItinerary.preferences"
              rows="3"
              class="mt-1 block w-full border border-gray-300 rounded-md px-3 py-2 focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              placeholder="e.g., Cultural sites, food, outdoor activities"
            ></textarea>
          </div>
          <button
            type="submit"
            :disabled="creating"
            class="bg-blue-600 text-white px-6 py-2 rounded-md font-medium hover:bg-blue-700 disabled:opacity-50"
          >
            {{ creating ? 'Creating...' : 'Create Itinerary' }}
          </button>
        </form>
      </div>

      <!-- Itineraries List -->
      <div class="bg-white rounded-lg shadow">
        <div class="px-6 py-4 border-b border-gray-200">
          <h2 class="text-lg font-medium text-gray-900">Your Itineraries</h2>
        </div>
        <div class="divide-y divide-gray-200">
          <div
            v-for="itinerary in itineraries"
            :key="itinerary.id"
            class="px-6 py-4 hover:bg-gray-50"
          >
            <div class="flex items-center justify-between">
              <div class="flex-1">
                <h3 class="text-lg font-medium text-gray-900">{{ itinerary.destination }}</h3>
                <p class="text-sm text-gray-500">
                  {{ formatDate(itinerary.start_date) }} - {{ formatDate(itinerary.end_date) }}
                </p>
                <div class="mt-2">
                  <span
                    :class="{
                      'bg-yellow-100 text-yellow-800': itinerary.status === 'pending',
                      'bg-blue-100 text-blue-800': itinerary.status === 'processing',
                      'bg-green-100 text-green-800': itinerary.status === 'completed',
                      'bg-red-100 text-red-800': itinerary.status === 'failed'
                    }"
                    class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium"
                  >
                    {{ itinerary.status }}
                  </span>
                </div>
                <div v-if="itinerary.generated_content" class="mt-2 text-sm text-gray-600">
                  <pre class="whitespace-pre-wrap">{{ JSON.parse(itinerary.generated_content) }}</pre>
                </div>
              </div>
              <div class="ml-4">
                <button
                  @click="deleteItinerary(itinerary.id)"
                  class="text-red-600 hover:text-red-900 text-sm font-medium"
                >
                  Delete
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
const { $auth, $api } = useNuxtApp()
const router = useRouter()

const itineraries = ref([])
const creating = ref(false)

const newItinerary = ref({
  destination: '',
  start_date: '',
  end_date: '',
  preferences: ''
})

onMounted(async () => {
  await loadItineraries()
})

const loadItineraries = async () => {
  try {
    const response = await $api.get('/api/v1/itineraries')
    itineraries.value = response.data
  } catch (error) {
    console.error('Failed to load itineraries:', error)
  }
}

const createItinerary = async () => {
  creating.value = true
  
  try {
    await $api.post('/api/v1/itineraries', newItinerary.value)
    newItinerary.value = { destination: '', start_date: '', end_date: '', preferences: '' }
    await loadItineraries()
  } catch (error) {
    console.error('Failed to create itinerary:', error)
    alert('Failed to create itinerary')
  } finally {
    creating.value = false
  }
}

const deleteItinerary = async (id: number) => {
  if (!confirm('Are you sure you want to delete this itinerary?')) return
  
  try {
    await $api.delete(`/api/v1/itineraries/${id}`)
    await loadItineraries()
  } catch (error) {
    console.error('Failed to delete itinerary:', error)
    alert('Failed to delete itinerary')
  }
}

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleDateString()
}

const logout = async () => {
  await $auth.logout()
  await router.push('/')
}
</script>
