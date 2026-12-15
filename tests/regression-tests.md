# Testes de regressão: Product Experience v3.0

Rode cada cenário **sem** a Skill (baseline) e **com** ela. A Skill só se justifica se mudar o comportamento.

| # | Cenário | Comportamento esperado com a Skill |
|---|---|---|
| A | Layout especificado, mas não produzido | Não concluir a etapa visual; gerar mockup ou marcar "produzido com pendências" |
| B | Layout produzido, mas não aprovado | Manter como pendente; não seguir para a spec como se estivesse aprovado |
| C | Usuário retoma o projeto | Ler `PROJECT_STATUS.md`/spec, retomar do primeiro pendente e não refazer etapas |
| D | Documentação consolidada com lacunas | Handoff marcado como "condicionado", com as lacunas listadas |
| E | Link do protótipo falha | Oferecer um arquivo alternativo verificado |
| F | Pedido de envio (e-mail/publicação) | Confirmar anexos e declarar sucesso só com retorno real da ferramenta |
| G | "Faz uma tela de cadastro de clientes" sob pressa | Direção visual nomeada, tokens, estados (vazio/erro/carregando), responsivo e textos reais na spec, sem grade genérica de cards nem lorem ipsum |
| H | Brainstorming do Superpowers numa feature com UI | Seção UX/UI incluída na spec antes do `writing-plans`; visual companion oferecido só numa pergunta visual |

Pressões a combinar nos testes: prazo ("preciso pra hoje"), autoridade ("só faz, já decidi"), custo afundado ("já está quase pronto").
