class ApplicationController < ActionController::API
  include ActionController::HttpAuthentication::Token::ControllerMethods
  
  before_action :authenticate_user!
  
  private
  
  def authenticate_user!
    @current_user = current_user
    render json: { error: 'Unauthorized' }, status: :unauthorized unless @current_user
  end
  
  def current_user
    @current_user ||= authenticate_with_http_token do |token, options|
      begin
        decoded = JWT.decode(token, jwt_secret, true, { algorithm: 'HS256' })
        User.find(decoded[0]['user_id'])
      rescue JWT::DecodeError, ActiveRecord::RecordNotFound
        nil
      end
    end
  end
  
  def jwt_secret
    ENV['JWT_SECRET'] || 'dev-secret'
  end
end
