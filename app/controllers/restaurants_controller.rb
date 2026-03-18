class RestaurantsController < ApplicationController
  before_action :set_restaurant, only: [:show, :update, :destroy]

 def index
  per_page = params[:per_page].to_i
  per_page = 5 if per_page <= 0 || per_page > 50

  restaurants = Restaurant.page(params[:page]).per(per_page)

  render json: {
    data: restaurants,
    meta: {
      current_page: restaurants.current_page,
      total_pages: restaurants.total_pages,
      total_count: restaurants.total_count
    }
  }, status: :ok
end

 def show
  render json: {
    data: @restaurant.as_json(include: :menu_items)
  }, status: :ok
end

  def create
    restaurant = Restaurant.new(restaurant_params)

    if restaurant.save
      render json: restaurant, status: :created
    else
      render json: { errors: restaurant.errors.full_messages }, status: :bad_request
    end
  end

  def update
    if @restaurant.update(restaurant_params)
      render json: @restaurant, status: :ok
    else
      render json: { errors: @restaurant.errors.full_messages }, status: :bad_request
    end
  end

  def destroy
    @restaurant.destroy
    render json: { message: "Deleted successfully" }, status: :ok
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find_by(id: params[:id])
    return if @restaurant

    render json: { error: "Restaurant not found" }, status: :not_found
  end

  def restaurant_params
    params.require(:restaurant).permit(:name, :address, :phone, :opening_hours)
  end
end