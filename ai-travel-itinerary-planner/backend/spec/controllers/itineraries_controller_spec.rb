require 'rails_helper'

RSpec.describe ItinerariesController, type: :controller do
  let(:user) { User.create(email: 'test@example.com', password: 'password123') }
  let(:token) { JWT.encode({ user_id: user.id }, 'dev-secret', 'HS256') }
  
  before do
    request.headers['Authorization'] = "Bearer #{token}"
  end
  
  describe 'GET #index' do
    let!(:itinerary) { user.itineraries.create(destination: 'Paris', start_date: Date.today, end_date: Date.today + 5.days) }
    
    it 'returns user itineraries' do
      get :index
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).length).to eq(1)
    end
  end
  
  describe 'POST #create' do
    let(:valid_params) do
      {
        destination: 'Tokyo',
        start_date: Date.today,
        end_date: Date.today + 7.days,
        preferences: 'Cultural sites, food'
      }
    end
    
    it 'creates a new itinerary' do
      expect {
        post :create, params: valid_params
      }.to change(Itinerary, :count).by(1)
    end
    
    it 'enqueues generation job' do
      expect {
        post :create, params: valid_params
      }.to change { ItineraryGenerationJob.jobs.size }.by(1)
    end
    
    it 'sets status to pending' do
      post :create, params: valid_params
      expect(Itinerary.last.status).to eq('pending')
    end
  end
  
  describe 'GET #show' do
    let!(:itinerary) { user.itineraries.create(destination: 'London', start_date: Date.today, end_date: Date.today + 3.days) }
    
    it 'returns the itinerary' do
      get :show, params: { id: itinerary.id }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['id']).to eq(itinerary.id)
    end
  end
end
