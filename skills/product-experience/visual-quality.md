# Qualidade visual: referência

Leia antes de propor layout, gerar mockup ou escrever a seção UX/UI da spec. Leia também `ux-performance.md`, `navigation-patterns.md`, `usability-heuristics.md` e `motion-design.md`: as decisões de eficiência, estados assíncronos e segurança fazem parte da mesma spec.

## 1. Escolher uma direção visual (antes de qualquer pixel)
Defina em uma frase **para quem**, **em que contexto** e **com que sensação**. Depois escolha uma direção e justifique-a:

| Direção | Quando faz sentido | Traços |
|---|---|---|
| Operacional densa | Backoffice, uso diário, muitos registros | Tabelas compactas, base 14px, pouca decoração, cor só para status |
| Editorial calma | Conteúdo, leitura, onboarding | Tipografia expressiva, muito respiro, largura de leitura de 60–75 caracteres |
| Produto amigável | App de consumo, primeira impressão | Raios maiores, ilustração/ícones, cor de marca presente, microanimações |
| Técnica precisa | Ferramentas dev, dados, dashboards | Mono para números/código, grid rígido, alto contraste, gráficos sóbrios |

Outras direções possíveis: narrativa de marca, cinematográfica, conversão editorial, catálogo visual ou utilitário mobile nativo. Não limite o repertório à tabela. Em sites, planeje conteúdo, navegação, CTA, ritmo e confiança; em apps, áreas seguras, gestos/retorno, toque, teclado virtual e estados de rede.

Com o visual companion disponível e uma decisão visual material, gere **2–3 direções lado a lado** com a mesma tela real e textos reais, e peça ao usuário que escolha uma delas.

## 2. Design tokens (obrigatórios na spec)
Papéis e consistência são requisitos; números, quantidades e famílias abaixo são exemplos adaptáveis, não uma estética universal.
```
Tipografia   família de títulos + família de texto (ex.: 1–2 famílias); escala ex. 12/14/16/20/24/32/40
             peso: 400 texto, 500–600 rótulos, 600–700 títulos; line-height 1.4–1.6 texto, 1.1–1.25 títulos
Espaçamento  base 4: 4/8/12/16/24/32/48/64. Exceções justificadas.
Cor          papéis, não nomes: bg, surface, surface-2, border, text, text-muted,
             primary, primary-contrast, success, warning, danger, info
             contraste: texto ≥ 4.5:1, texto grande/ícones ≥ 3:1 (WCAG AA)
Forma        raios (ex. 4/8/12/full), 2–3 níveis de elevação, espessura de borda
Movimento    tokens contextuais conforme motion-design.md; feedback 100–200ms, transições usuais 200–350ms; movimento reduzido
```
Escolha paleta e contraste de acordo com a marca, o conteúdo e os estados; uma primária com neutros é uma opção, não uma exigência.

## 3. Hierarquia e composição
- Cada tela ou seção tem hierarquia de ações clara; quando houver uma ação primária, dê destaque proporcional. Escolha estilos secundários conforme o sistema visual.
- Crie hierarquia com tamanho, peso e espaço antes de recorrer a cor e caixas.
- Alinhe elementos a um grid coerente com o projeto (12 colunas desktop e 4 mobile são referências, não exigência). Escolha composição e ritmo visual conforme o objetivo.
- Agrupe por proximidade: o espaço entre grupos deve ser maior que o espaço dentro do grupo.
- Densidade adequada ao uso: telas de trabalho diário devem ser densas e escaneáveis, não "landing pages".
- Em tabelas numéricas, alinhe quantidades à direita e use `tabular-nums` quando útil; datas, unidades e valores respeitam locale do público.

## 4. Estados de cada tela (todos os aplicáveis desenhados, não só citados)
| Estado | O que mostrar |
|---|---|
| Vazio (primeiro uso) | Explicação curta + ação primária para começar |
| Vazio (filtro sem resultado) | O que foi buscado + como limpar ou ajustar |
| Carregando | Skeleton no carregamento inicial estruturado quando útil; feedback contextual nas atualizações, preservando conteúdo útil; indicador indeterminado com texto quando não houver progresso mensurável |
| Erro | O que aconteceu, em linguagem humana, + como resolver + "tentar novamente" |
| Sucesso | Feedback discreto (toast/inline), próximo passo provável e confirmação real para ações sensíveis |
| Pendente / sincronização | Mostrar alteração pendente, falha de sincronização ou dado desatualizado quando relevante; não confundir com sucesso |
| Sem permissão / offline | Motivo + a quem recorrer / o que ainda funciona |
| Conteúdo extremo | Textos longos, 0 itens, 1 item, 1.000 itens |

## 5. Responsividade
Escolha dispositivos, breakpoints, orientação e modalidades de entrada conforme escopo e evidências. Para web responsiva, 375/768/1280 são referências, não exigências universais; teste também extremos relevantes. Para apps nativos, considere áreas seguras, retorno, teclado virtual e convenções da plataforma. Defina o que muda em navegação, conteúdo e ações; escolha alvos de toque adequados (44×44 como referência confortável, respeitando padrões aplicáveis).

## 6. Acessibilidade mínima
Contraste AA; foco visível em todos os interativos; ordem de tabulação lógica; rótulos em todos os campos; nunca usar só a cor para transmitir estado; textos alternativos; navegação completa pelo teclado.

Priorize densidade adequada à tarefa em sistemas operacionais, legibilidade e ergonomia em apps móveis e ritmo de conteúdo em sites, sem ocultar ações recorrentes. Respeite teclado, toque, foco, estabilidade visual e movimento reduzido; não dependa exclusivamente de hover.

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
### Componentes e interações por tela ou grupo equivalente
| Tela / componente | Aparência e hierarquia | Estados e gatilhos | Resposta, erro e recuperação | Desktop / tablet / celular | Motion e alternativa reduzida | Critério de aceite |
|---|---|---|---|---|---|---|
<avaliar sistematicamente todo o repertório vigente de interaction-design.md e demais referências; registrar decisões, exclusões justificadas e itens não verificados; agrupar equivalentes e vincular evidências>
### Responsivo
<dispositivos e breakpoints representativos; o que muda e por quê>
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
### Motion design e microinterações (M01–M19)
| Tela/fluxo | Motion adotado + intenção | Gatilho, estados e tokens | Alternativa com movimento reduzido | Critério de aceite |
|---|---|---|---|---|
<agrupar equivalentes; justificar exclusões relevantes; definir estratégia por formato de produto>
### Auditoria heurística (H01–H10)
<registro ou caminho verificado da auditoria inicial: evidências, achados, severidade 0–4, correções e critérios testáveis; explicite bloqueios, N/A e verificações pendentes; ver usability-heuristics.md>
### Critérios visuais de aceite
- [ ] Apenas tokens da spec são usados (sem valores avulsos)
- [ ] Todos os estados da tabela de inventário renderizados
- [ ] Contraste AA verificado
- [ ] Screenshots nos dispositivos e dimensões definidos sem quebra, sobreposição ou scroll horizontal indevido
- [ ] Hierarquia de ações clara, adequada à tarefa e à intenção da página
```

## 9. Verificação visual (orçamento de capturas)
Cada screenshot analisado custa tokens. Capture só o que vai servir de evidência:

| Fase | Capturas por tela |
|---|---|
| Mockup | Estado principal nos dispositivos representativos acordados (até 3 por padrão) |
| QA após a implementação | capturas representativas + 1 por estado crítico no dispositivo mais pertinente |

Os demais estados são conferidos em código/HTML e testes adequados; capturar quando a verificação visual for necessária. Recapture uma tela só depois de corrigir um defeito que apareceu nela.

QA após a implementação:
1. Rodar o app e abrir cada tela do inventário.
2. Fazer as capturas da tabela acima.
3. Comparar com o mockup aprovado e com os tokens; listar as divergências.
4. Executar os testes de comportamento e eficiência definidos na spec (validação, foco, feedback, recuperação, estados assíncronos, uso do teclado, navegação, localização ativa, retorno e links diretos, preservação de contexto, concorrência e segurança quando aplicáveis). Screenshots não substituem testes funcionais.
5. Verificar M01–M19 adotados, inclusive interrupção, movimento reduzido, feedback imediato e desempenho; reavaliar H01–H10 na interface implementada, retestar correções e verificar o gate de severidade de `usability-heuristics.md`. Em menus em cascata, executar os cenários N12 da spec.
6. Registrar o resultado no `PROJECT_STATUS.md`. Uma divergência ou falha de aceite aberta impede marcar a entrega como aprovada.
