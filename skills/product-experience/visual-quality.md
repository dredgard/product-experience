# Qualidade visual: referência

Leia antes de propor layout, gerar mockup ou escrever a seção UX/UI da spec. Leia também `ux-performance.md`, `navigation-patterns.md` e `usability-heuristics.md`: as decisões de eficiência, estados assíncronos e segurança fazem parte da mesma spec.

## 1. Escolher uma direção visual (antes de qualquer pixel)
Defina em uma frase **para quem**, **em que contexto** e **com que sensação**. Depois escolha uma direção e justifique-a:

| Direção | Quando faz sentido | Traços |
|---|---|---|
| Operacional densa | Backoffice, uso diário, muitos registros | Tabelas compactas, base 14px, pouca decoração, cor só para status |
| Editorial calma | Conteúdo, leitura, onboarding | Tipografia expressiva, muito respiro, largura de leitura de 60–75 caracteres |
| Produto amigável | App de consumo, primeira impressão | Raios maiores, ilustração/ícones, cor de marca presente, microanimações |
| Técnica precisa | Ferramentas dev, dados, dashboards | Mono para números/código, grid rígido, alto contraste, gráficos sóbrios |

Com o visual companion disponível, gere **2–3 direções lado a lado** com a mesma tela real e textos reais, e peça ao usuário que escolha uma delas.

## 2. Design tokens (obrigatórios na spec)
```
Tipografia   família de títulos + família de texto (máx. 2); escala ex. 12/14/16/20/24/32/40
             peso: 400 texto, 500–600 rótulos, 600–700 títulos; line-height 1.4–1.6 texto, 1.1–1.25 títulos
Espaçamento  base 4: 4/8/12/16/24/32/48/64. Nada fora da escala.
Cor          papéis, não nomes: bg, surface, surface-2, border, text, text-muted,
             primary, primary-contrast, success, warning, danger, info
             contraste: texto ≥ 4.5:1, texto grande/ícones ≥ 3:1 (WCAG AA)
Forma        raios (ex. 4/8/12/full), 2–3 níveis de elevação, espessura de borda
Movimento    durações 120–200ms (micro) / 250–350ms (painéis); easing padrão; respeitar prefers-reduced-motion
```
Uma cor primária forte + neutros bem escalonados rende mais que uma paleta com muitas cores.

## 3. Hierarquia e composição
- Cada tela tem **uma** ação primária visualmente dominante; as secundárias aparecem como ghost/outline.
- Crie hierarquia com tamanho, peso e espaço antes de recorrer a cor e caixas.
- Alinhe tudo a um grid (12 colunas no desktop, 4 no mobile). Quanto menos eixos de alinhamento, melhor.
- Agrupe por proximidade: o espaço entre grupos deve ser maior que o espaço dentro do grupo.
- Densidade adequada ao uso: telas de trabalho diário devem ser densas e escaneáveis, não "landing pages".
- Números alinhados à direita e com `tabular-nums`; datas e valores no formato pt-BR quando o público for brasileiro.

## 4. Estados de cada tela (todos desenhados, não só citados)
| Estado | O que mostrar |
|---|---|
| Vazio (primeiro uso) | Explicação curta + ação primária para começar |
| Vazio (filtro sem resultado) | O que foi buscado + como limpar ou ajustar |
| Carregando | Skeleton no carregamento inicial; feedback contextual nas atualizações, preservando conteúdo útil; indicador indeterminado com texto quando não houver progresso mensurável |
| Erro | O que aconteceu, em linguagem humana, + como resolver + "tentar novamente" |
| Sucesso | Feedback discreto (toast/inline), próximo passo provável e confirmação real para ações sensíveis |
| Pendente / sincronização | Mostrar alteração pendente, falha de sincronização ou dado desatualizado quando relevante; não confundir com sucesso |
| Sem permissão / offline | Motivo + a quem recorrer / o que ainda funciona |
| Conteúdo extremo | Textos longos, 0 itens, 1 item, 1.000 itens |

## 5. Responsividade
Breakpoints de referência: **375** (mobile), **768** (tablet), **1280** (desktop). Para cada tela, defina o que muda: colunas, navegação (sidebar → bottom bar/drawer), tabelas (→ cards ou scroll horizontal com a primeira coluna fixa) e alvos de toque com no mínimo 44×44px.

## 6. Acessibilidade mínima
Contraste AA; foco visível em todos os interativos; ordem de tabulação lógica; rótulos em todos os campos; nunca usar só a cor para transmitir estado; textos alternativos; navegação completa pelo teclado.

Priorize a densidade útil desktop-first em telas operacionais, sem ocultar ações recorrentes. Respeite teclado, toque, foco, estabilidade visual e movimento reduzido; não dependa exclusivamente de hover.

## 7. Anti-padrões de "interface genérica de IA"
- Gradiente roxo/azul sem relação com a marca
- Grade de 3 cards iguais com ícone + título + texto como solução para tudo
- Tudo centralizado, inclusive formulários e tabelas
- Sombras pesadas e bordas em todos os elementos ao mesmo tempo
- Emojis no lugar de ícones consistentes
- Lorem ipsum, "Título aqui", números redondos falsos (100, 1.000)
- Botões primários concorrendo entre si na mesma tela
- Fonte padrão sem decisão consciente

## 8. Modelo: seção "UX/UI" da spec
```markdown
## UX/UI
### Direção visual
<nome> — <por que serve a este usuário e contexto>
### Design tokens
<tabela ou bloco com tipografia, espaçamento, cores (com contraste), forma, movimento>
### Inventário de telas
| Tela | Objetivo | Ação primária | Estados cobertos | Mockup (caminho verificado) |
### Jornadas
<fluxos ponta a ponta, incluindo retorno, cancelamento e recuperação de erro>
### Responsivo
<o que muda em 375 / 768 / 1280>
### Textos da interface
<títulos, rótulos, mensagens de erro/vazio reais>
### Performance, usabilidade e eficiência operacional
| Tela/fluxo | Regras aplicáveis (IDs 1 a 23) | Comportamento previsto | Critério de aceite testável | Dependências | Regras não aplicáveis + motivo |
|---|---|---|---|---|---|
<agrupe telas equivalentes; compare custo de interação nos fluxos frequentes; defina condições representativas de teste, riscos e exceções>
### Arquitetura de navegação e padrões de interação
<arquitetura global, rotas, localização ativa, retorno, sidebar/cabeçalho, busca, atalhos, teclado e adaptação por breakpoint conforme aplicável>
| Módulo / fluxo | Padrões aplicáveis (N01–N12) | Comportamento desktop/mobile | Critério de aceite testável | Não aplicáveis + motivo |
|---|---|---|---|---|
<registros globais uma vez; agrupe módulos equivalentes; referencie regras 7, 11, 17, 18 e 22 de UX quando já contempladas>
### Auditoria heurística (H01–H10)
<registro ou caminho verificado da auditoria inicial: evidências, achados, severidade 0–4, correções e critérios testáveis; explicite bloqueios, N/A e verificações pendentes; ver usability-heuristics.md>
### Critérios visuais de aceite
- [ ] Apenas tokens da spec são usados (sem valores avulsos)
- [ ] Todos os estados da tabela de inventário renderizados
- [ ] Contraste AA verificado
- [ ] Screenshots em 375/768/1280 sem quebra, sobreposição ou scroll horizontal indevido
- [ ] Uma ação primária por tela
```

## 9. Verificação visual (orçamento de capturas)
Cada screenshot analisado custa tokens. Capture só o que vai servir de evidência:

| Fase | Capturas por tela |
|---|---|
| Mockup | 3: o estado principal em 375, 768 e 1280 |
| QA após a implementação | as 3 acima + 1 por estado crítico (vazio, erro), só em 375 |

Os outros estados são conferidos no código/HTML (o elemento existe e tem o texto certo), sem captura. Recapture uma tela só depois de corrigir um defeito que apareceu nela.

QA após a implementação:
1. Rodar o app e abrir cada tela do inventário.
2. Fazer as capturas da tabela acima.
3. Comparar com o mockup aprovado e com os tokens; listar as divergências.
4. Executar os testes de comportamento e eficiência definidos na spec (validação, foco, feedback, recuperação, estados assíncronos, uso do teclado, navegação, localização ativa, retorno e links diretos, preservação de contexto, concorrência e segurança quando aplicáveis). Screenshots não substituem testes funcionais.
5. Reavaliar H01–H10 na interface implementada, retestar correções e verificar o gate de severidade de `usability-heuristics.md`. Em menus em cascata, executar os cenários N12 da spec.
6. Registrar o resultado no `PROJECT_STATUS.md`. Uma divergência ou falha de aceite aberta impede marcar a entrega como aprovada.
