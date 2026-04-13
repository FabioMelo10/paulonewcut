class ServicesController < ApplicationController
  before_action :set_service, only: %i[ show edit update destroy ]

  def index
    @services = Service.order(:name)
  end

  def show
    
  end

  def new
    @service = Service.new(active: true)
  end

  def create
    @service = Service.new(service_params)

    if @service.save
      redirect_to @service, notice: "Serviço criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit

  end

  def update
    if @service.update(service_params)
      redirect_to @service, notice: "Serviço atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @service.destroy
    redirect_to services_path, notice: "Serviço removido com sucesso"
  end

  private

  def set_service
    @service = Service.find(params[:id])
  end

  def service_params
    params.require(:service).permit(:name, :price, :duration_minutes, :active)
  end
end
