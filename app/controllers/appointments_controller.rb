class AppointmentsController < ApplicationController
  before_action :set_appointment, only: %i[show edit update destroy complete cancel]
  before_action :load_clients_and_services, only: %i[new create edit update]

  def index
    @appointments = Appointment.includes(:client, :service).order(:scheduled_at)
  end

  def show
  end

  def new
    @appointment = Appointment.new(
      scheduled_at: Time.current.change(min: 0),
      status: :scheduled
    )
  end

  def create
    @appointment = Appointment.new(appointment_params)

    if @appointment.save
      redirect_to @appointment, notice: "Agendamento criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @appointment.update(appointment_params)
      redirect_to @appointment, notice: "Agendamento atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @appointment.destroy
    redirect_to appointments_path, notice: "Agendamento removido com sucesso."
  end

  def today
    start_date = Time.zone.now.beginning_of_day
    end_date = Time.zone.now.end_of_day

    @appointments = Appointment.includes(:client, :service)
                               .where(scheduled_at: start_date..end_date)
                               .order(:scheduled_at)

    render :index
  end

  def tomorrow
    start_date = 1.day.from_now.beginning_of_day
    end_date = 1.day.from_now.end_of_day

    @appointments = Appointment.includes(:client, :service)
                               .where(scheduled_at: start_date..end_date)
                               .order(:scheduled_at)

    render :index
  end

  def complete
    @appointment.update(status: :completed)
    redirect_to appointments_path, notice: "Agendamento marcado como concluído."
  end

  def cancel
    @appointment.update(status: :canceled)
    redirect_to appointments_path, notice: "Agendamento marcado como cancelado."
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def load_clients_and_services
    @clients = Client.order(:name)
    @services = Service.where(active: true).order(:name)
  end

  def appointment_params
    params.require(:appointment).permit(
      :client_id,
      :service_id,
      :scheduled_at,
      :status,
      :notes,
      :charged_amount
    )
  end
end