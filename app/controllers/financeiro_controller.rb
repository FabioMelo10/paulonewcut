class FinanceiroController < ApplicationController

  def index
    
  end

  def entrada
    # pegar mês e ano (ou usar atual)
    ano = params[:ano].presence&.to_i || Date.current.year
    mes = params[:mes].presence&.to_i || Date.current.month

    data_inicio = Date.new(ano, mes, 1).beginning_of_day
    data_fim = data_inicio.end_of_month.end_of_day

    # base de dados (apenas atendimentos concluídos)
    base = Appointment.where(status: "completed")
                      .where(scheduled_at: data_inicio..data_fim)

    # total arrecadado
    @total_arrecadado = base.sum(:charged_amount)

    # quantidade de atendimentos
    @total_atendimentos = base.count

    @resumo_anual = Appointment.where(status: "completed")
                           .where(scheduled_at: Date.new(ano, 1, 1).beginning_of_day..Date.new(ano, 12, 31).end_of_day)
                           .group("EXTRACT(MONTH FROM scheduled_at)")
                           .sum(:charged_amount)

    # manter mês/ano selecionados na tela
    @mes_atual = mes
    @ano_atual = ano
  end

  def resumo_anual
    ano = params[:ano].presence&.to_i || Date.current.year

    data_inicio = Date.new(ano, 1, 1).beginning_of_day
    data_fim = Date.new(ano, 12, 31).end_of_day
    
    @resumo_anual = Appointment.where(status: "completed")
                           .where(scheduled_at: data_inicio..data_fim)
                           .group("EXTRACT(MONTH FROM scheduled_at)")
                           .sum(:charged_amount)
  end

  def saida
    
  end
  
end