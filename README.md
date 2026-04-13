# 💈 PauloNewCut

Sistema web desenvolvido em Ruby on Rails para gestão de atendimentos, clientes, serviços e controle financeiro de uma barbearia.

---

## 🚀 Sobre o projeto

O **PauloNewCut** foi criado para resolver problemas comuns na rotina de pequenos negócios, como:

- organização de agenda
- controle de clientes
- gestão de serviços
- acompanhamento de faturamento

A proposta é substituir controles manuais por uma solução simples, prática e acessível.

---

## 🎯 Objetivo

Facilitar a gestão do dia a dia do negócio, trazendo mais organização, agilidade e controle das informações.

---

## ⚙️ Funcionalidades

- ✅ Cadastro de clientes  
- ✅ Cadastro de serviços  
- ✅ Agendamentos  
- ✅ Visualização da agenda  
- ✅ Filtro de atendimentos (Hoje / Amanhã)  
- ✅ Controle de status (agendado, concluído, cancelado)  
- ✅ Registro de valor cobrado  
- ✅ Controle de entradas financeiras  
- ✅ Resumo anual de faturamento  

---

## 🧱 Tecnologias utilizadas

- Ruby 3.2.2  
- Ruby on Rails 7  
- PostgreSQL  
- Bootstrap 5  
- Turbo & Stimulus  
- Render (deploy)

---

## 🖥️ Acesso ao sistema

Aplicação disponível em produção:

👉 https://paulonewcut.onrender.com

---

## 🗂️ Estrutura do sistema

O sistema está dividido em quatro áreas principais:

### 📅 Agenda
Gerenciamento completo dos atendimentos.

### 👥 Clientes
Cadastro e consulta de clientes.

### ✂️ Serviços
Definição de serviços, preços e duração.

### 💰 Financeiro
Visualização das entradas com base nos atendimentos realizados.

---

## 🧪 Como rodar o projeto

### Pré-requisitos

- Ruby instalado
- PostgreSQL
- Bundler

### Passos

```bash
git clone https://github.com/FabioMelo10/paulonewcut.git
cd paulonewcut
bundle install
bin/rails db:prepare
bin/rails server
