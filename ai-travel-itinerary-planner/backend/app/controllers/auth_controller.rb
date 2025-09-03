class AuthController < ApplicationController
  skip_before_action :authenticate_user!, only: [:login, :register]
  
  def register
    user = User.new(user_params)
    if user.save
      token = generate_token(user.id)
      render json: { token: token, user: { id: user.id, email: user.email } }
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = generate_token(user.id)
      render json: { token: token, user: { id: user.id, email: user.email } }
    else
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end
  
  private
  
  def user_params
    params.permit(:email, :password, :password_confirmation)
  end
  
  def generate_token(user_id)
    JWT.encode({ user_id: user_id }, jwt_secret, 'HS256')
  end
end
