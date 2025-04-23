class PropertiesController < ApplicationController
  def index
    if params[:query].present?
      query = "%#{params[:query]}%"
      @properties = Property.where("title ILIKE ? OR address ILIKE ? OR description ILIKE ?", query, query, query)
    else
      @properties = Property.all
    end
  
    render :index
  end

  def create
    user = User.find_by(id: cookies.signed[:user_id])
    if user&.host?
      @property = Property.new(
        title: params[:title],
        description: params[:description],
        address: params[:address],
        price_per_night: params[:price_per_night],
        max_guests: params[:max_guests],
        host_id: user.id
      )
      if @property.save
        render :show, status: :created
      else
        render json: { errors: @property.errors.full_messages }, status: :unprocessable_entity
      end
    else
      render json: { error: "Only hosts can create properties" }, status: :forbidden
    end
  end
  def show
    @property = Property.find_by(id: params[:id])
    render :show
  end

  def update
    user = User.find_by(id: cookies.signed[:user_id])
    @property = Property.find_by(id: params[:id])
  
    if user&.host? && @property&.host_id == user.id
      if @property.update(
        title: params[:title] || @property.title,
        description: params[:description] || @property.description,
        address: params[:address] || @property.address,
        price_per_night: params[:price_per_night] || @property.price_per_night,
        max_guests: params[:max_guests] || @property.max_guests
      )
        render :show
      else
        render json: { errors: @property.errors.full_messages }, status: :unprocessable_entity
      end
    else
      render json: { error: "Only the host who owns this property can update it" }, status: :forbidden
    end
  end

  def destroy
    user = User.find_by(id: cookies.signed[:user_id])
    property = Property.find_by(id: params[:id])
  
    if user&.host? && property && property.host_id == user.id
      property.destroy
      render json: { message: "Property destroyed successfully" }
    else
      render json: { error: "Only the host who owns this property can delete it." }, status: :forbidden
    end
  end
  

  def property_params
    params.require(:property).permit(:title, :description, :address, :price_per_night, :max_guests, :image)
  end
end