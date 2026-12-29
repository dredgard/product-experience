# Auditoria heurística de usabilidade

Referência: as dez heurísticas de Jakob Nielsen, aplicáveis a sistemas web/desktop, apps móveis, sites, landing pages e demais experiências digitais. São princípios de avaliação, não dez novos componentes. Use as 23 regras de `ux-performance.md` e os 12 padrões de `navigation-patterns.md` como critérios de implementação; não duplique evidências nem force padrões não aplicáveis.

## As dez heurísticas (H01–H10)

| ID | Heurística | O que verificar no contexto do produto |
|---|---|---|
| H01 | Visibilidade do estado do sistema | O usuário sabe o que está sendo processado, salvo, sincronizado, pendente ou concluído; o feedback é verdadeiro, oportuno e proporcional. |
| H02 | Correspondência entre o sistema e o mundo real | Rótulos, sequência de tarefas, formatos e conceitos refletem a rotina de trabalho e a linguagem do público, sem jargão técnico desnecessário. |
| H03 | Controle e liberdade do usuário | Há saída, retorno, cancelamento e desfazer quando seguro; alterações pendentes são protegidas e ações irreversíveis não são simuladas. |
| H04 | Consistência e padrões | Ações equivalentes usam nomes, ícones, componentes, atalhos e comportamentos consistentes; convenções da plataforma são respeitadas. |
| H05 | Prevenção de erros | Validação, restrições, identificação de duplicidade e confirmação proporcional ao risco evitam erros previsíveis; o servidor protege integridade e autorização. |
| H06 | Reconhecimento em vez de memorização | Opções, contexto, rótulos, sugestões e registros recentes autorizados reduzem a necessidade de lembrar informações de outras telas. |
| H07 | Flexibilidade e eficiência de uso | Usuários frequentes têm atalhos, ações em lote, preferências e caminhos curtos quando úteis; iniciantes mantêm caminhos claros e acessíveis. |
| H08 | Design estético e minimalista | A hierarquia destaca informações necessárias; densidade e espaço coerentes com o objetivo, sem poluição, rolagem injustificada ou ocultação de funções essenciais. |
| H09 | Reconhecer, diagnosticar e recuperar-se de erros | Mensagens em linguagem clara dizem o que ocorreu e como corrigir; entradas válidas são preservadas e tentativas são seguras. |
| H10 | Ajuda e documentação | Ajuda contextual, rótulos, tooltips acessíveis e orientações curtas são encontráveis quando necessários; ajudam a executar tarefas, não compensam interface confusa. |

## Método obrigatório

- Ao concluir UX/UI, audite os fluxos ponta a ponta e mockups disponíveis, nos dispositivos previstos, com foco nas tarefas frequentes e de risco. Registre o que só poderá ser comprovado após implementação.
- Antes da aprovação da implementação, audite novamente a interface real e estados relevantes; execute os testes de aceite definidos. Não confunda inspeção de mockup, leitura de código, teste automatizado e uso real; identifique a evidência de cada um.
- Em revisão de um sistema existente, identifique problemas antes de propor redesenho. Agrupe telas equivalentes, reutilize evidências das outras matrizes e priorize impacto na rotina, sem criar burocracia paralela.
- Considere todas as H01–H10; marque cada como verificada sem problema, com achado, não aplicável (justificativa) ou não verificada (motivo e próximo teste). Ausência de evidência não equivale a aprovação. Um problema pode violar mais de uma heurística: registre-o uma única vez e cite os IDs pertinentes.
- Para cada achado, atribua severidade segundo frequência, impacto e persistência; considere contexto de uso e riscos. Não some nem tire média das severidades para ocultar problemas graves.

## Escala de severidade de Nielsen

| Nível | Significado | Tratamento |
|---|---|---|
| 0 | Não é problema de usabilidade | Registrar sem achado, quando verificado. |
| 1 | Problema cosmético | Corrigir se houver oportunidade; registrar se permanecer. |
| 2 | Problema menor | Priorizar conforme frequência e impacto, com responsável/próximo passo. |
| 3 | Problema grave | Bloqueia aprovação da etapa até correção e nova verificação, salvo exceção expressa do usuário. |
| 4 | Catástrofe de usabilidade | Bloqueia aprovação da etapa até correção e nova verificação, salvo exceção expressa do usuário. |

Exceções devem indicar achado, risco, justificativa, autorização expressa, escopo e ação futura no `PROJECT_STATUS.md`. Nenhuma exceção de UX autoriza violar segurança, acessibilidade obrigatória, privacidade, integridade de dados ou outros critérios de aceite inegociáveis. Achados não resolvidos de nível 1/2 também não anulam critérios obrigatórios da spec. Falhas ou verificações pendentes não devem ser marcadas como aprovadas.

## Registro enxuto de auditoria

| Tela/fluxo | Heurística(s) | Evidência / estado de verificação | Achado | Severidade (0–4 ou pendente) | Correção / critério de aceite | Status |
|---|---|---|---|---|---|---|
| <tela ou grupo> | <H01–H10> | <mockup, teste, captura, reprodução, motivo da pendência> | <problema observado ou nenhum> | <nível> | <ação testável ou N/A> | <aberto, corrigido e retestado, exceção autorizada, sem achado, não aplicável, não verificado> |

Na spec, vincule achados às correções e respectivos critérios testáveis; no plano, vincule tarefas; no QA, registre resultado e evidência da nova verificação. Use o `PROJECT_STATUS.md` para apontar o relatório, bloqueios e exceções. A avaliação heurística não substitui testes com usuários reais nem auditorias especializadas de acessibilidade, segurança ou desempenho.

Referências conceituais: Jakob Nielsen, *10 Usability Heuristics for User Interface Design* e *Severity Ratings for Usability Problems*, Nielsen Norman Group.
