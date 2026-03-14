# Critérios de Aceite — Estoma MVP

## CA-001 — Cadastro e login
- [ ] Enfermeiro consegue se registrar com nome, email e senha
- [ ] Após cadastro, é redirecionado para completar perfil profissional
- [ ] Login com credenciais corretas redireciona para o dashboard
- [ ] Tentativa de login com senha errada exibe mensagem de erro clara
- [ ] Link "esqueci minha senha" envia email de redefinição

## CA-002 — Perfil profissional
- [ ] Campos de COREN, estado, telefone e cidade são editáveis
- [ ] Dados salvos persistem após logout e novo login

## CA-003 — Pacientes
- [ ] Cadastro de paciente com nome, CPF, data de nascimento e telefone
- [ ] CPF com máscara e validação de formato
- [ ] Lista de pacientes com busca por nome em tempo real
- [ ] Clicar no paciente abre o prontuário completo
- [ ] Paciente desativado não aparece na busca principal

## CA-004 — Agenda
- [ ] Visualização semanal mostra todos os agendamentos do período
- [ ] Criação de agendamento com data, hora, tipo e paciente
- [ ] Status da consulta pode ser alterado (agendada → realizada / cancelada)
- [ ] Consultas do dia destacadas no dashboard

## CA-005 — Prontuário
- [ ] Formulário com todos os campos do Processo de Enfermagem
- [ ] Possível salvar como rascunho e continuar depois
- [ ] Finalizar prontuário requer campos obrigatórios preenchidos
- [ ] Histórico de prontuários do paciente exibido em ordem cronológica reversa

## CA-006 — Feridas
- [ ] Cadastro de ferida com localização e tipo
- [ ] Avaliação registra: dimensões (cm), leito, borda, exsudato, dor (0-10), cobertura
- [ ] Área calculada automaticamente (comprimento × largura)
- [ ] Upload de foto habilitado somente se autorização de imagem confirmada
- [ ] Linha do tempo de fotos exibida em ordem cronológica

## CA-007 — Estomias
- [ ] Cadastro de estomia com tipo, localização e data de cirurgia
- [ ] Avaliação registra: cor, forma, tamanho, pele periestomia, débito, equipamento
- [ ] Campo de orientações ao paciente sobre autocuidado

## CA-008 — Incontinência urinária
- [ ] Avaliação inicial com tipo de IU, frequência, fatores de risco
- [ ] Diário miccional com registro de micções, ingestão e perdas
- [ ] Plano terapêutico com exercícios e orientações

## CA-009 — Relatórios
- [ ] Relatório PDF de consulta gerado com: data, dados do paciente, dados do profissional (COREN), conteúdo do prontuário
- [ ] PDF legível, formatado e com logo/cabeçalho profissional
- [ ] Possível fazer download diretamente do navegador

## CA-010 — Financeiro
- [ ] Valor e forma de pagamento registrados por consulta
- [ ] Relatório mensal mostra: total recebido, consultas pagas e pendentes
- [ ] Filtro por mês/ano no relatório financeiro

## CA-011 — Controle de acesso
- [ ] Usuário restricted acessa agenda e cadastro de pacientes
- [ ] Usuário restricted NÃO vê menus de prontuário, feridas, estomias, IU ou financeiro
- [ ] Tentativa de acesso direto via URL a página restrita retorna erro 403 ou redireciona

## CA-012 — Segurança
- [ ] Dados de outro profissional são inacessíveis mesmo com URL direta
- [ ] Fotos clínicas não têm URL pública permanente
- [ ] Logout encerra a sessão e redireciona para login
- [ ] Sessão expira após inatividade (configuração do Supabase Auth)

## CA-013 — Usabilidade
- [ ] Interface responsiva funciona em tablet (1024px) e celular (390px)
- [ ] Todos os textos, labels e mensagens estão em Português Brasileiro
- [ ] Formulários longos têm indicação de progresso ou seções colapsáveis
- [ ] Mensagens de erro são específicas e orientam a correção
