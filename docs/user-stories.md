# User Stories — Estoma MVP

## Autenticação

**US-001** — Como enfermeiro, quero criar minha conta com email e senha para acessar o sistema.
- Critério: formulário com nome, email, senha, confirmação de senha
- Critério: após cadastro, redirecionar para completar perfil profissional

**US-002** — Como enfermeiro, quero fazer login com email e senha para acessar meus dados.
- Critério: login funciona com credenciais corretas
- Critério: mensagem de erro clara se credenciais inválidas

**US-003** — Como enfermeiro, quero recuperar minha senha por email caso esqueça.

---

## Perfil profissional

**US-004** — Como enfermeiro, quero preencher meu perfil com COREN, telefone e cidade para que meus pacientes me identifiquem.
- Critério: campos obrigatórios: nome completo, COREN, estado do COREN
- Critério: campos opcionais: foto, bio, endereço de atendimento

---

## Pacientes

**US-005** — Como enfermeiro, quero cadastrar um paciente com nome, CPF, data de nascimento e telefone.
- Critério: CPF com validação de formato (XXX.XXX.XXX-XX)
- Critério: paciente fica associado apenas ao meu perfil

**US-006** — Como enfermeiro, quero buscar pacientes pelo nome para acessar seu prontuário rapidamente.

**US-007** — Como enfermeiro, quero registrar a autorização de uso de imagens do paciente no sistema.
- Critério: data e confirmação registradas no prontuário

---

## Agenda

**US-008** — Como enfermeiro, quero visualizar minha agenda semanal com os agendamentos do dia.

**US-009** — Como enfermeiro, quero criar um agendamento vinculado a um paciente com data, hora e tipo de consulta.
- Critério: tipos: consulta, retorno, curativo, avaliação, visita domiciliar

**US-010** — Como enfermeiro, quero marcar uma consulta como realizada, cancelada ou não compareceu.

---

## Prontuário clínico

**US-011** — Como enfermeiro, quero registrar a evolução de uma consulta seguindo o Processo de Enfermagem (anamnese, exame físico, diagnóstico, prescrição, evolução).

**US-012** — Como enfermeiro, quero salvar o prontuário como rascunho e finalizar depois.

---

## Feridas

**US-013** — Como enfermeiro, quero cadastrar uma ferida de um paciente com localização e tipo.

**US-014** — Como enfermeiro, quero registrar uma avaliação de ferida com dimensões (cm), aspecto do leito, exsudato, dor e cobertura utilizada.

**US-015** — Como enfermeiro, quero fotografar a ferida durante a avaliação e salvar no prontuário.
- Critério: requer autorização de imagem do paciente confirmada

**US-016** — Como enfermeiro, quero ver a evolução fotográfica de uma ferida ao longo do tempo (linha do tempo de fotos).

---

## Estomias

**US-017** — Como enfermeiro, quero cadastrar uma estomia de um paciente com tipo e data da cirurgia.

**US-018** — Como enfermeiro, quero registrar a avaliação do estoma: cor, formato, tamanho, pele periestomia, débito e equipamento utilizado.

**US-019** — Como enfermeiro, quero registrar as orientações dadas ao paciente sobre autocuidado com a estomia.

---

## Incontinência urinária

**US-020** — Como enfermeiro, quero registrar a avaliação inicial de incontinência urinária: tipo, frequência, fatores de risco.

**US-021** — Como enfermeiro, quero registrar o diário miccional do paciente (horário, volume, urgência, perdas).

**US-022** — Como enfermeiro, quero documentar o plano terapêutico: exercícios prescritos, orientações comportamentais.

---

## Relatórios

**US-023** — Como enfermeiro, quero gerar um relatório clínico em PDF de uma consulta para enviar ao paciente ou médico.

**US-024** — Como enfermeiro, quero gerar um relatório de evolução fotográfica de uma ferida em PDF.

---

## Financeiro

**US-025** — Como enfermeiro, quero registrar o valor cobrado e forma de pagamento de cada consulta.

**US-026** — Como enfermeiro, quero ver um resumo financeiro mensal com total recebido e consultas pendentes de pagamento.

---

## Controle de acesso

**US-027** — Como enfermeiro (admin), quero criar um acesso restrito para minha secretária ver agenda e cadastrar pacientes, sem acessar dados clínicos.
