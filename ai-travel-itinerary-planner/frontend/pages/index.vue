<template>
  <div class="min-h-screen bg-gray-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
      <div class="text-center">
        <h1 class="text-4xl font-bold text-gray-900 mb-4">
          AI Travel Itinerary Planner
        </h1>
        <p class="text-xl text-gray-600 mb-8">
          Plan your perfect trip with AI-powered recommendations
        </p>
        
        <div v-if="!isAuthenticated" class="space-y-4">
          <NuxtLink
            to="/auth/login"
            class="inline-block bg-blue-600 text-white px-6 py-3 rounded-lg font-medium hover:bg-blue-700 transition-colors"
          >
            Get Started
          </NuxtLink>
        </div>
        
        <div v-else class="space-y-4">
          <NuxtLink
            to="/dashboard"
            class="inline-block bg-green-600 text-white px-6 py-3 rounded-lg font-medium hover:bg-green-700 transition-colors"
          >
            Go to Dashboard
          </NuxtLink>
        </div>
      </div>
      
      <div class="mt-16 grid grid-cols-1 md:grid-cols-3 gap-8">
        <div class="text-center">
          <div class="bg-white p-6 rounded-lg shadow-md">
            <h3 class="text-lg font-semibold text-gray-900 mb-2">Smart Planning</h3>
            <p class="text-gray-600">AI-powered itinerary generation based on your preferences</p>
          </div>
        </div>
        
        <div class="text-center">
          <div class="bg-white p-6 rounded-lg shadow-md">
            <h3 class="text-lg font-semibold text-gray-900 mb-2">Real-time Updates</h3>
            <p class="text-gray-600">Track your itinerary generation progress</p>
          </div>
        </div>
        
        <div class="text-center">
          <div class="bg-white p-6 rounded-lg shadow-md">
            <h3 class="text-lg font-semibold text-gray-900 mb-2">Personalized</h3>
            <p class="text-gray-600">Custom recommendations for your travel style</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
const { $auth } = useNuxtApp()
const isAuthenticated = computed(() => $auth?.isAuthenticated || false)
</script>
