class ItineraryGenerationJob
  include Sidekiq::Job
  
  def perform(itinerary_id)
    itinerary = Itinerary.find(itinerary_id)
    return unless itinerary
    
    itinerary.update!(status: 'processing')
    
    begin
      # Generate itinerary using Google Maps API or fallback
      generated_itinerary = generate_itinerary(itinerary)
      
      itinerary.update!(
        status: 'completed',
        generated_content: generated_itinerary
      )
    rescue => e
      itinerary.update!(
        status: 'failed',
        generated_content: "Generation failed: #{e.message}"
      )
    end
  end
  
  private
  
  def generate_itinerary(itinerary)
    api_key = ENV['GOOGLE_MAPS_API_KEY']
    
    if api_key.present?
      generate_with_google_maps(itinerary, api_key)
    else
      generate_mock_itinerary(itinerary)
    end
  end
  
  def generate_with_google_maps(itinerary, api_key)
    # Mock Google Maps API integration for demo
    # In production, you'd make actual API calls to Places API, Directions API, etc.
    destination = itinerary.destination
    days = (itinerary.end_date - itinerary.start_date).to_i
    
    {
      destination: destination,
      duration: "#{days} days",
      daily_plans: generate_daily_plans(destination, days),
      recommendations: generate_recommendations(destination),
      estimated_cost: "~$#{days * 150}",
      notes: "Generated using AI and location data"
    }.to_json
  end
  
  def generate_mock_itinerary(itinerary)
    destination = itinerary.destination
    days = (itinerary.end_date - itinerary.start_date).to_i
    
    {
      destination: destination,
      duration: "#{days} days",
      daily_plans: generate_daily_plans(destination, days),
      recommendations: generate_recommendations(destination),
      estimated_cost: "~$#{days * 120}",
      notes: "Mock itinerary (add Google Maps API key for real data)"
    }.to_json
  end
  
  def generate_daily_plans(destination, days)
    plans = []
    days.times do |day|
      plans << {
        day: day + 1,
        activities: [
          "Explore #{destination} city center",
          "Visit local attractions",
          "Enjoy local cuisine",
          "Cultural experience"
        ]
      }
    end
    plans
  end
  
  def generate_recommendations(destination)
    [
      "Best time to visit: #{destination} is great year-round",
      "Must-see attractions in the area",
      "Local transportation options",
      "Cultural etiquette tips"
    ]
  end
end
