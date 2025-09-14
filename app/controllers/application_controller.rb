# frozen_string_literal: true

class ApplicationController < ActionController::API
  include ActionController::HttpAuthentication::Token::ControllerMethods
  JWKS = JWT::JWK::Set.new(Rails.application.credentials.dig(:auth0, :jwks))

  def authenticate_user!
    raise UnauthorizedError unless current_user
  end

  def current_user
    @current_user ||= begin
      User.find_by!(sub: extract_auth0_id)
    rescue => exception
      nil
    end
  end

  def extract_auth0_id
    authenticate_with_http_token do |token, _|
      JWT.decode(token, nil, true, algorithms: ['RS256'], exp_leeway: 5, jwks: JWKS).first['sub']
    end
  end
end
