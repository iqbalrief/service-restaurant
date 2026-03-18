class ApplicationController < ActionController::Base
  skip_before_action :verify_authenticity_token
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  # allow_browser versions: :modern
  before_action :authenticate_api_key


  # Changes to the importmap will invalidate the etag for HTML responses
  # stale_when_importmap_changes

  private

  def authenticate_api_key
    api_key = request.headers['X-API-KEY']

     return if api_key.present? && api_key == ENV['API_KEY']

    render json: { error: "Unauthorized" }, status: :unauthorized
  end
end
