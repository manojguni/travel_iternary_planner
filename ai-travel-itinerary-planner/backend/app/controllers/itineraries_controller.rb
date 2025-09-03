class ItinerariesController < ApplicationController
  def index
    @itineraries = current_user.itineraries.order(created_at: :desc)
    render json: @itineraries
  end
  
  def show
    @itinerary = current_user.itineraries.find(params[:id])
    render json: @itinerary
  end
  
  def create
    @itinerary = current_user.itineraries.build(itinerary_params)
    @itinerary.status = 'pending'
    
    if @itinerary.save
      ItineraryGenerationJob.perform_async(@itinerary.id)
      render json: @itinerary, status: :created
    else
      render json: { errors: @itinerary.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def update
    @itinerary = current_user.itineraries.find(params[:id])
    if @itinerary.update(itinerary_params)
      render json: @itinerary
    else
      render json: { errors: @itinerary.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def destroy
    @itinerary = current_user.itineraries.find(params[:id])
    @itinerary.destroy
    head :no_content
  end
  
  private
  
  def itinerary_params
    params.permit(:destination, :start_date, :end_date, :preferences)
  end
end
