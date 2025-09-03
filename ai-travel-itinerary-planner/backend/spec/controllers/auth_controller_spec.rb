require 'rails_helper'

RSpec.describe AuthController, type: :controller do
  describe 'POST #register' do
    context 'with valid params' do
      let(:valid_params) { { email: 'test@example.com', password: 'password123', password_confirmation: 'password123' } }
      
      it 'creates a new user' do
        expect {
          post :register, params: valid_params
        }.to change(User, :count).by(1)
      end
      
      it 'returns a token' do
        post :register, params: valid_params
        expect(JSON.parse(response.body)).to have_key('token')
      end
    end
    
    context 'with invalid params' do
      let(:invalid_params) { { email: 'invalid-email', password: '123' } }
      
      it 'does not create a user' do
        expect {
          post :register, params: invalid_params
        }.not_to change(User, :count)
      end
      
      it 'returns errors' do
        post :register, params: invalid_params
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end
  
  describe 'POST #login' do
    let!(:user) { User.create(email: 'test@example.com', password: 'password123') }
    
    context 'with valid credentials' do
      let(:valid_params) { { email: 'test@example.com', password: 'password123' } }
      
      it 'returns a token' do
        post :login, params: valid_params
        expect(JSON.parse(response.body)).to have_key('token')
      end
    end
    
    context 'with invalid credentials' do
      let(:invalid_params) { { email: 'test@example.com', password: 'wrongpassword' } }
      
      it 'returns unauthorized' do
        post :login, params: invalid_params
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
