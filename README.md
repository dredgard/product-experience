# Product Experience

Skill universal de Product Design e UX/UI para sistemas web/desktop, aplicativos móveis, sites, landing pages e outras experiências digitais, em Claude, ChatGPT e ambientes compatíveis. Ela transforma assistentes de IA em consultores críticos de produto que:

- entregam interfaces com **qualidade visual intencional**: direção visual, design tokens, estados de tela, responsividade e acessibilidade, em vez de layouts genéricos;
- mantêm o **estado do projeto verificável** (`PROJECT_STATUS.md`) e não declaram como concluído o que não foi produzido e aprovado;
- se integram ao **[Superpowers](https://github.com/obra/superpowers)**: as decisões de UX/UI entram na spec e chegam à implementação.

## Instalação
Veja **[docs/INSTALACAO.md](docs/INSTALACAO.md)**. Resumo para o Claude Code:
```
/plugin marketplace add dredgard/product-experience
/plugin install product-experience@product-experience
```
O pacote de plugin inclui a coordenadora e as cinco especialidades. O ZIP de skill individual contém apenas a coordenadora e não oferece a arquitetura completa; sua compatibilidade no claude.ai precisa de validação.

## Estrutura
```
skills/\n  produto-fluxos/              produto e jornadas\n  design-visual/               design e layout\n  componentes-interacoes/      componentes e motion\n  navegacao-responsividade/    navegação e dispositivos\n  auditoria-ux-ui/             auditoria e verificação\n  product-experience/          coordenadora e referências\n  SKILL.md                     regras principais
  visual-quality.md            direção visual, tokens, estados, responsivo, anti-padrões, modelo da seção UX/UI
  interaction-design.md        avaliação por tela, componentes, comportamentos e interações
  ux-psychology.md             princípios de psicologia aplicados ao design
  ux-performance.md            23 regras de performance, usabilidade e eficiência operacional
  navigation-patterns.md       12 padrões de navegação e interação profissional
  usability-heuristics.md      10 heurísticas de Nielsen, auditoria e gate de severidade
  motion-design.md             19 microinterações, repertório contextual e QA
  project-status-template.md   modelo de PROJECT_STATUS.md
.claude-plugin/                manifesto de plugin e marketplace do Claude Code
scripts/                       geração do ZIP e instalação manual
tests/regression-tests.md      cenários para validar a skill
docs/INSTALACAO.md             manual de instalação
```

## Publicar uma nova versão
1. Atualize a versão em `.claude-plugin/plugin.json` e `.claude-plugin/marketplace.json`.
2. Crie e envie uma tag: `git tag v3.7.0 && git push origin v3.7.0`.
3. O GitHub Actions gera o `product-experience.zip` e o anexa ao Release.

## Histórico
- **v3.7.0:** skill coordenadora e cinco especialidades independentes, execução sequencial em pedidos completos e sugestões numeradas.
- **v3.6.0:** avaliação sistemática por tela para specs e análises, incluindo componentes, comportamento, acessibilidade, design, responsividade e motion; matriz de decisões, evidências e critérios de aceite.
- **v3.5.1:** análise sistemática de todo o repertório vigente, inclusive critérios não numerados e futuras adições.
- **v3.5.0:** princípios de psicologia e design incorporados ao repertório contextual.
- **v3.4.0:** escopo universal e contextual, sem preferências de projetos individuais; repertório de 19 microinterações M01–M19, critérios de aceite e QA. Preserva as 23 regras, 12 padrões e 10 heurísticas, adaptando sua aplicação ao produto e dispositivo.
- **v3.3.0:** N12 (Menu Aim / Safe Triangle) para submenus em cascata e auditoria obrigatória das dez heurísticas de Nielsen (H01–H10) na UX/UI e pós-implementação, com severidade 0–4 e bloqueio de aprovação para achados graves sem exceção expressa. Preserva as 23 regras de performance e os 11 padrões anteriores.
- **v3.2.0:** arquitetura de navegação profissional com 11 padrões N01–N11, matriz por módulo, atalhos, command palette, preservação de contexto, acessibilidade, deep linking e QA de navegação. Mantém as 23 regras da v3.1.0.
- **v3.1.0:** 23 regras de performance, usabilidade e eficiência operacional; matriz de aplicabilidade, critérios de aceite, integração ao Superpowers, QA comportamental e testes de regressão.
- **v3.0.1:** resposta no chat enxuta (entregáveis em arquivos) e orçamento de capturas na verificação visual.
- **v3.0:**
  - description reescrita para acionar a skill (até 200 caracteres, compatível com o claude.ai);
  - integração com o brainstorming e a spec do Superpowers;
  - referência de qualidade visual e QA visual;
  - empacotamento como plugin.
- **v2.0:** versão original.

## Licença
[MIT](LICENSE)
