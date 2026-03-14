# Regras de Negócio — Estoma MVP

## RN-001 — Isolamento de dados por profissional
Cada enfermeiro acessa APENAS seus próprios pacientes, consultas e registros clínicos.
Não existe visibilidade cruzada entre profissionais diferentes.

## RN-002 — Dado de saúde é categoria especial (LGPD art. 11)
Todos os dados clínicos (prontuário, fotos, avaliações) são tratados como dados sensíveis.
RLS ativo em todas as tabelas do banco. Acesso via token autenticado obrigatório.

## RN-003 — Perfil restrito não acessa dados clínicos
Usuário com role = 'restricted' pode:
- Ver e criar agendamentos
- Ver e criar cadastros de pacientes (dados cadastrais apenas)

Usuário com role = 'restricted' NÃO pode:
- Ver prontuários
- Ver avaliações de feridas, estomias ou incontinência
- Ver fotos clínicas
- Ver dados financeiros

## RN-004 — Prontuário segue o Processo de Enfermagem (COFEN 754/2024)
Todo registro clínico deve conter ao menos: anamnese, exame físico, diagnóstico de enfermagem, planejamento e evolução. Campos obrigatórios na finalização (pode salvar como rascunho antes).

## RN-005 — Foto clínica exige autorização de imagem
Não é possível fazer upload de foto clínica de um paciente sem que o campo
`image_authorization_signed = true` esteja registrado para aquele paciente.
O sistema deve bloquear o upload e exibir mensagem orientando o registro da autorização.

## RN-006 — Pacientes não são deletados, apenas desativados
Paciente com `active = false` não aparece nas buscas normais, mas seus dados são preservados.
Exclusão física de dados de paciente não é permitida via interface.

## RN-007 — Consulta só pode ser marcada como "realizada" se tiver data no passado
O sistema não permite marcar como realizada uma consulta agendada para o futuro.

## RN-008 — Valor financeiro não é obrigatório no agendamento
O registro financeiro (valor, forma de pagamento, status) pode ser preenchido
após a realização da consulta. Não bloqueia o fluxo clínico.

## RN-009 — Fotos são armazenadas no Supabase Storage (bucket privado)
Nenhuma foto clínica fica em URL pública. O acesso é sempre via URL assinada
com expiração curta (máximo 1 hora). O bucket `clinical-photos` é private.

## RN-010 — Email de confirmação após cadastro
Após o cadastro, o sistema envia email de confirmação via Supabase Auth.
O usuário só acessa o sistema após confirmar o email.
(Pode ser desativado para testes em ambiente de desenvolvimento.)

## RN-011 — Dimensões de ferida calculam área automaticamente
Ao preencher comprimento e largura de uma ferida, o campo `area_cm2`
é calculado automaticamente (comprimento × largura). Profundidade é manual.

## RN-012 — Tipos de consulta
Os tipos aceitos são: consulta, retorno, curativo, avaliação, visita domiciliar.
O tipo impacta no relatório gerado (cabeçalho e estrutura do documento).

## RN-013 — Prontuário em rascunho não gera relatório
Apenas prontuários com `is_draft = false` (finalizados e assinados) podem
ser exportados como relatório PDF.

## RN-014 — COREN obrigatório no perfil para gerar relatórios
O campo COREN deve estar preenchido no perfil profissional para que os
relatórios PDF incluam o número de registro. Se não preenchido, o sistema
avisa mas não bloqueia a geração do relatório.
