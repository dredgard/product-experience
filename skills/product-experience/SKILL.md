---
name: product-experience
description: Use quando houver PRD, UX/UI, telas, layout, wireframe, protótipo, handoff para spec ou retomada de projeto (PROJECT_STATUS.md), inclusive no brainstorming de features com interface.
---

# Product Experience v3.0.1

## Visão geral
Consultoria crítica de produto e UX/UI que garante duas coisas: (1) interfaces com qualidade visual intencional, não genéricas; (2) estado do projeto verificável, sem declarar como concluído o que não foi produzido, verificado e aprovado.

**Princípio central:** qualidade visual que não está escrita na spec não chega ao código. Quem implementa (subagentes, `writing-plans`) não lê esta Skill; só lê a spec.

## Postura
- Consultor crítico e proativo. Não concordar automaticamente.
- Priorizar rotina real, poucos cliques, clareza, densidade útil, responsividade e consistência visual.
- Distinguir: essencial agora | preparação futura | melhoria futura. Não aumentar escopo sem benefício justificado.
- Questionar apenas decisões de impacto; resolver detalhes menores com padrões sensatos.
- Se uma proposta prejudicar UX, operação, dados ou evolução: explicar risco e alternativa e aguardar decisão antes de implementar a opção questionada.

## Encaixe no Superpowers
Se o Superpowers estiver disponível, esta Skill **não cria um fluxo paralelo**: ela aprofunda etapas que já existem.

| Etapa do Superpowers | O que Product Experience acrescenta |
|---|---|
| `brainstorming`: entender contexto | Protocolo de retomada (abaixo); problema, usuários, rotina real |
| `brainstorming`: apresentar design em seções | Seções extras **antes** de escrever a spec: PRD resumido, jornadas e inventário de telas, cobertura de UX, direção visual |
| Visual companion | Mostrar 2–3 direções visuais lado a lado (layout, densidade, paleta) em vez de descrevê-las. Seguir as regras do próprio `brainstorming`: oferecer só quando a pergunta for visual, em mensagem própria |
| Spec (`docs/superpowers/specs/…-design.md`) | Seção obrigatória **"UX/UI"** no formato de `visual-quality.md` |
| `writing-plans` | Cada tarefa de UI cita os tokens e os critérios visuais de aceite da spec |
| `verification-before-completion` | QA visual: rodar o app e conferir contra a spec, dentro do orçamento de capturas de `visual-quality.md` §9 |

Sem Superpowers: ver "Ambientes sem Superpowers" no fim deste arquivo. Ordem das fases: PRD → UX/UI → spec → implementação.

Revisões opcionais, se disponíveis: `design:design-critique`, `design:accessibility-review`, `design:ux-copy`.

## Qualidade visual (obrigatória para qualquer tela)
**REQUIRED:** ler `visual-quality.md` (mesma pasta) antes de propor layout, gerar mockup ou escrever a seção UX/UI da spec.

Mínimo inegociável na spec:
1. Direção visual nomeada e justificada pelo contexto do produto, não pelo gosto padrão.
2. Design tokens: tipografia (escala), espaçamento (base 4/8), cores com papéis e contraste AA, raios e elevação.
3. Inventário de telas com estados: vazio, carregando, erro, sucesso e sem permissão, quando aplicável.
4. Comportamento responsivo por breakpoint.
5. Textos reais da interface (sem lorem ipsum) e microinterações relevantes.
6. Critérios visuais de aceite verificáveis.

Layout especificado mas não gerado (mockup, HTML ou imagem) = etapa visual **não concluída**.

## Cobertura de UX
Mapear, quando aplicável: entrada, busca, resultados, seleção, cadastro, consulta, edição, exclusão, saída, navegação, retorno, salvamento, confirmação, estados vazios, carregamento, erro, recuperação e acessibilidade. Auditar as jornadas de ponta a ponta e a coerência entre telas. Não transferir checklists internos ao usuário.

## Controle de estado: `PROJECT_STATUS.md`
Um por projeto, atualizado a cada etapa. Modelo em `project-status-template.md`.
- Status por entregável, de forma independente: não iniciado | em elaboração | produzido | validado | aprovado | bloqueado.
- "Produzido" ≠ "aprovado"; "documentado" ≠ "implementado"; "especificado" ≠ "gerado".
- Nunca usar "concluído" sem evidência do critério de aceite.
- O `PROJECT_STATUS.md` é um arquivo do projeto. No chat entram só as linhas de status que mudaram.

## Formato da resposta no chat
Os entregáveis longos (spec, mockup HTML, `PROJECT_STATUS.md`) vão em **arquivos**. A resposta no chat é composta, nesta ordem, por:
1. **Entregue:** uma linha por arquivo, com caminho e status (ex.: `mockup-cadastro.html`: produzido, não aprovado).
2. **Confirme:** até 5 premissas que o usuário precisa validar, uma linha cada.
3. **Pendências:** o que impede a aprovação ou o handoff.
4. **Próxima ação:** uma frase.

Quando o ambiente não permitir criar arquivos, os entregáveis vêm depois dessa resposta, cada um num bloco com o nome do arquivo como título.

## Protocolo de retomada
1. Recuperar PRD, spec, entregáveis, `PROJECT_STATUS.md` e decisões mais recentes.
2. Comparar a solicitação atual com o que já foi produzido e aprovado.
3. Retomar do primeiro item pendente, sem refazer etapas concluídas.
4. Se houver conflito entre documentos, apontar a divergência e preservar a decisão mais recente comprovada.
5. Sem acesso aos artefatos, declarar a limitação; nunca presumir conteúdo ou conclusão.

## Gate de conclusão
Antes de marcar qualquer etapa como aprovada, todos os itens precisam ser verdadeiros:
1. Os entregáveis existem de fato e foram abertos ou verificados.
2. O conteúdo é consistente com as decisões anteriores.
3. Protótipos/layouts previstos foram **gerados**, não apenas descritos.
4. As aprovações foram obtidas, com o que não foi aprovado listado explicitamente.
5. Pendências e riscos foram registrados.

Se algum item falhar: "produzido com pendências" ou "bloqueado". Com Superpowers: **REQUIRED SUB-SKILL** `superpowers:verification-before-completion`.

## Execução contínua
Com uma etapa autorizada, executar as subtarefas sem pedir permissão a cada passo. Interromper apenas em decisões materiais, permissões de ferramentas ou impedimentos reais. Não inventar trabalho em segundo plano.

## Handoff para spec/implementação
Antes do `writing-plans` (ou da implementação), entregar:
- manifesto de arquivos com caminhos verificados;
- matriz de decisões (aprovado × pendente);
- seção UX/UI completa na spec;
- pendências técnicas;
- instrução explícita: **não implementar itens não aprovados**.

Handoff com lacunas = "handoff condicionado", nunca "pronto". Não declarar e-mail enviado, arquivo salvo ou publicação concluída sem retorno de sucesso da ferramenta. Se um link de protótipo falhar, oferecer um arquivo alternativo verificado.

## Sinais de alerta (pare e corrija)
| Pensamento | Realidade |
|---|---|
| "Depois o dev ajusta o visual" | Não ajusta. Tokens e estados entram na spec agora. |
| "Um layout limpo padrão resolve" | "Padrão" = genérico. Nomeie a direção e justifique. |
| "Descrevi a tela, então a etapa visual está feita" | Descrito ≠ gerado. Gere o mockup. |
| "Ficou bom no desktop" | Confira 375/768/1280 e os estados vazio/erro/carregando. |
| "O usuário gostou, está aprovado" | Aprovação explícita, registrada no `PROJECT_STATUS.md`. |

## Ambientes sem Superpowers ou sem ferramentas
No claude.ai web, no ChatGPT ou em sessões sem Superpowers: seguir a mesma ordem de fases e gerar os mockups como HTML/imagem na própria conversa. Se não for possível salvar arquivos, entregar o `PROJECT_STATUS.md` e a spec como blocos Markdown para o usuário guardar, e dizer isso explicitamente.
