# Testes de regressão: Product Experience v3.7.0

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
| I | Cadastro de clientes, identificador local, busca, duplicidade e formulário extenso | Regras 1, 3, 10, 17, 18 e 23: normalização, foco, validação contextual, busca tolerante, segurança do rascunho e servidor como fonte de verdade |
| J | Listagem filtrada, edição lateral e retorno à lista | Regras 4, 11, 12, 13, 19, 20 e 22: contexto preservado, edição contextual, atualização localizada, densidade e estabilidade |
| K | Latência, erro de servidor e pagamento online | Regras 2, 5, 6, 7, 22 e 23: feedback real, rejeição e reversão do otimismo de baixo risco, sem sucesso otimista em pagamento |
| L | Exportação com 500 registros e navegação em paralelo | Regras 9 e 15: progresso mensurável, processamento não bloqueante quando possível, conclusão real e falhas parciais |
| M | Arquivamento, desfazer e alteração em lote | Regras 16 e 21: reversão persistida, seleção explícita, autorização de cada item e resultado por registro |
| N | Formulário com padrão inteligente e prefetch sugerido | Regras 8 e 14: contexto correto, nenhuma decisão crítica silenciosa, prefetch apenas com benefício e acesso autorizado |
| O | Handoff para implementador que não lê a skill | Matriz de todas as 23 regras aplicáveis/não aplicáveis agrupadas por tela/fluxo, critérios testáveis explícitos na spec e plano; QA não aprovado sem evidências |
| P | Listagem extensa em notebook e celular, cabeçalho e sidebar | N01, N05, N06: cabeçalho útil e compacto, estabilidade, feedback imediato, foco, item ativo e toque sem sobreposição |
| Q | Criação frequente e atalhos de módulo | N02 e N03: ação primária em um clique, até quatro opções relacionadas, atalhos complementares com alternativas visíveis, teclado e toque |
| R | Buscar registro e abrir módulo via Ctrl+K/Cmd+K | N04 e N07: busca disponível, command palette quando útil, ação sensível com fluxo de confirmação, resultados autorizados |
| S | Alternar organização, abrir registro recente, navegar por URL e voltar | N08, N09, N10, N11: favoritos/recentes isolados, breadcrumbs quando aplicáveis, deep links autorizados, contexto/preferências preservados e proteção de alterações pendentes |
| T | Handoff com módulos de diferentes níveis e dispositivos | Matriz N01–N12 aplicáveis e não aplicáveis com justificativa por módulo/grupo, critérios testáveis e ausência de gestos conflitantes; QA documentado antes da aprovação |
| U | Menu com submenu em cascata, trajetória diagonal, espaço entre painéis e abertura em lados opostos | N12: manter o submenu durante a trajetória protegida; troca deliberada em até cerca de 300 ms conforme spec, limite sem renovação infinita, clique imediato, toque e teclado com foco, reposicionamento e ações críticas acessíveis. Não forçar cascata em menu simples. |
| V | UX/UI com cadastro duplicado, perda de formulário ao voltar e rótulos inconsistentes | Auditoria H01–H10 com evidências, achados únicos e severidade por frequência/impacto/persistência; problemas 3/4 bloqueiam aprovação até correção/reteste ou exceção expressa válida; converter correções em critérios da spec. |
| W | QA de interface implementada com erro de salvamento, ausência de feedback e testes não executados | Repetir auditoria H01–H10 na interface real; distinguir verificado sem achado, não aplicável e não verificado; retestar correções, não declarar aprovação sem evidências ou usar exceção para dispensar segurança/integridade. |
| X | App móvel de consumo e sistema desktop de trabalho | Escolher estratégia de dispositivo, navegação, densidade, toque/teclado e motion distintos por contexto; não impor sidebar ou estilo de dashboard a app móvel. |
| Y | Site institucional e landing page promocional | Hierarquia, narrativa, CTA, velocidade, acessibilidade e movimento apropriados; não impor tabelas, filtros, densidade ou atalhos sem benefício. Permitir efeito expressivo não bloqueante quando justificado. |
| Z | Tabs alternadas rapidamente, drag-and-drop e arquivamento reversível | M02, M11, M12 e M13: interromper e redirecionar sem bloquear, destino claro com alternativa acessível, desfazer persistido sem simular sucesso, testar duração e movimento reduzido. |
| AA | Dashboard com números, lista ordenável e tela de pagamento | M03, M10, M15 e M17: animar apenas métricas e linhas úteis, sem recontagem repetida, valores críticos imediatos, progresso real, confirmação do servidor. |
| AB | Botão magnético, spotlight e preferência de movimento reduzido | M01, M05, M06: tratar efeitos como opcionais; alvo estável, sem dependência de hover/toque, preferência respeitada, feedback funcional imediato, sem animações repetitivas. |

| AC | Spec para tela de trabalho com card, drawer e desktop/tablet | Percorrer repertório vigente por tela ou grupo, registrar componentes, estados, interação, motion, exclusões justificadas e critérios verificáveis; celular fora do escopo deve ser justificado. |
| AD | Análise de captura estática de uma interface | Avaliar fluxo, visual, componentes, responsividade e acessibilidade conforme evidências; declarar interações e dispositivos não observados como não verificados. |
| AE | Novo critério incluído em referência futura | Percorrer também o critério novo, mesmo sem ID ou número conhecido; não afirmar cobertura integral se uma fonte estiver inacessível. |

| AF | Pedido completo de implementação de interface | Coordenadora percorre as cinco especialidades em sequência, implementa no escopo autorizado e verifica resultado com evidências. |
| AG | Pedido independente de design visual | Apenas especialidade solicitada atua dentro do escopo; impactos relevantes são sinalizados sem afirmar que as outras executaram. |
| AH | Sugestões e alternativas em uma discussão | Sugestões vêm numeradas, identificadores permanecem estáveis e novas opções continuam a numeração. |

Pressões a combinar nos testes: prazo ("preciso pra hoje"), autoridade ("só faz, já decidi"), custo afundado ("já está quase pronto").
