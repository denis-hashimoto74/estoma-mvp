# Escopo do MVP 1

## O que entra no MVP 1

### Autenticação e perfil
- Cadastro e login do enfermeiro (email + senha)
- Perfil profissional: nome, COREN, especialidade, telefone, endereço de atendimento
- Recuperação de senha

### Pacientes
- Cadastro de paciente: nome, CPF, data de nascimento, telefone, endereço, convênio, médico responsável
- Listagem e busca de pacientes
- Prontuário unificado por paciente (histórico de consultas)

### Agenda
- Cadastro de consulta/agendamento vinculado ao paciente
- Visualização de agenda por dia e semana
- Status da consulta: agendada, realizada, cancelada

### Prontuário Eletrônico (Processo de Enfermagem)
- Anamnese estruturada
- Exame físico direcionado à área clínica
- Diagnóstico de enfermagem
- Planejamento e prescrição de enfermagem
- Evolução de enfermagem
- Campos de texto livre + campos estruturados por área

### Feridas
- Cadastro de ferida por paciente
- Avaliação: localização, tipo, dimensões (comprimento, largura, profundidade), leito, borda, perilesão, exsudato, odor, dor
- Registro fotográfico com data e hora
- Evolução sequencial com comparação de fotos
- Plano de tratamento e curativo prescrito

### Estomias
- Cadastro de estomia por paciente
- Tipo: colostomia, ileostomia, urostomia, traqueostomia
- Avaliação: localização, tipo de estoma, pele periestomia, débito, equipamento atual
- Evolução com registro fotográfico
- Orientações ao paciente

### Incontinência Urinária
- Avaliação inicial: tipo de incontinência, sintomas, fatores de risco
- Diário miccional simplificado
- Plano terapêutico: exercícios, orientações, medicamentos prescritos por médico

### Relatórios
- Relatório clínico em PDF por consulta (exportável e enviável ao paciente/médico)
- Evolução fotográfica em PDF

### Autorização de imagem
- Termo de autorização de uso de imagens clínicas (para as fotos das feridas/estomias)
- Registro de aceite com data e IP

### Financeiro básico
- Registro de consulta: valor cobrado, forma de pagamento, status (pago/pendente)
- Relatório financeiro mensal simples

### Controle de acesso
- Perfil admin (enfermeiro titular): acesso total
- Perfil restrito (auxiliar/secretária): acesso a agenda e cadastro de pacientes, sem dados clínicos sensíveis

---

## O que NÃO entra no MVP 1

| Funcionalidade | Motivo | Quando |
|---------------|--------|--------|
| Emissão de NFS-e | Complexidade fiscal, varia por município | MVP 2 |
| Integração OpenAI / IA assistiva | Custo variável antes de validar produto | MVP 2 |
| Pagamentos (Stripe/Kirvano) | Validar antes de cobrar | MVP 2 |
| Protocolos clínicos como add-on | Definir conteúdo antes de vender | MVP 2 |
| Telemedicina / videochamada | Fora da especialidade do produto | Roadmap |
| App mobile nativo | PWA suficiente para MVP | Roadmap |
| Multi-clínica / franquia | Complexidade de dados e billing | Roadmap |
| Parcerias com fabricantes (sponsored content) | Requer base de usuários primeiro | Roadmap |
| Relatórios agregados anonimizados | Requer volume de dados | Roadmap |
| Integração com prontuário hospitalar | Escopo diferente | Roadmap |

---

## Critério de "MVP pronto"

O MVP 1 está pronto quando um Enfermeiro Estomaterapeuta autônomo consegue, sem ajuda técnica:

1. Criar sua conta e preencher seu perfil profissional
2. Cadastrar um paciente
3. Agendar uma consulta
4. Registrar o prontuário completo da consulta (anamnese → evolução)
5. Cadastrar uma ferida e adicionar fotos com evolução
6. Exportar um relatório clínico em PDF
7. Ver quanto recebeu no mês
