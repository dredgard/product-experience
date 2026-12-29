# Arquitetura de navegação e padrões de interação profissional

Introduzido na Product Experience v3.2.0, atualizado na v3.3.0 com N12 e generalizado na v3.4.0. Complementa `visual-quality.md` e as 23 regras de `ux-performance.md`; não substitui nem duplica seus critérios.

## Diretriz

Projete a navegação conforme propósito, público, dispositivo e modalidade de entrada. Sistemas complexos podem usar sidebar e atalhos; apps móveis podem usar navegação inferior e gestos nativos; sites e landing pages podem usar cabeçalho, âncoras e navegação simples. Avalie os doze padrões como repertório, adote os que trazem benefício, sem introduzir componentes desnecessários. Preserve a identidade visual e os padrões existentes do projeto; não imponha redesenho global sem escopo aprovado.

## Índice

- N01: Cabeçalho compactável
- N02: Ação principal expansível
- N03: Atalhos contextuais no menu
- N04: Busca sempre ao alcance
- N05: Sidebar recolhível
- N06: Feedback imediato de navegação
- N07: Command Palette
- N08: Registros recentes e favoritos
- N09: Navegação hierárquica
- N10: Deep Linking e histórico
- N11: Preferências de navegação persistentes
- N12: Navegação inteligente em submenus (Menu Aim / Safe Triangle)
- Limites e integração ao fluxo

## N01. Cabeçalho compactável (Collapsing Header)

Em listagens e fichas longas, permita que o cabeçalho inicial se transforme em uma faixa compacta, fixa ou sticky, ao rolar.

- Quando o tamanho da tela permitir, mantenha o título contextual, a busca pertinente à tela e a ação principal visíveis. Priorize o que for necessário à tarefa em viewports menores.
- Não duplique cabeçalhos grandes nem use espaço vertical desproporcional.
- Em telas que já têm cabeçalho compacto, não adicione um estágio expansível sem benefício.
- Garanta que a compactação não desloque inesperadamente os controles, o foco ou a rolagem, nem cubra conteúdo. Respeite movimento reduzido.

**Aceite:** em uma tela longa, ao rolar e retornar ao topo, as informações e ações essenciais permanecem acessíveis, sem saltos de layout; em notebook e celular, o cabeçalho não obstrui a tarefa.

## N02. Ação principal expansível (Split Button)

Quando houver uma ação principal frequente e até quatro ações secundárias relacionadas, prefira um botão dividido: a área principal executa a ação mais frequente e uma seta abre um menu de ações relacionadas.

- Não obrigue o usuário a abrir o menu para executar a ação principal.
- Não utilize o padrão para esconder ações independentes, frequentes ou críticas que mereçam visibilidade própria.
- Ofereça rótulos claros, teclado, toque, foco visível, Esc e retorno de foco. Dê nome acessível à seta.
- Quando não houver ações relacionadas, mantenha um botão simples.

**Aceite:** a ação principal é executável com um clique e por teclado; as secundárias estão acessíveis pelo menu e não criam ações primárias concorrentes.

## N03. Atalhos contextuais no item de navegação

Quando houver tarefas recorrentes de um módulo, ofereça atalhos complementares, por exemplo: Novo, Buscar e Últimos registros.

- Clique com botão direito no desktop ou toque prolongado no mobile são caminhos opcionais, nunca exclusivos.
- Ofereça alternativa visível ou descobrível por teclado e toque, como menu contextual acessível; não dependa exclusivamente do hover.
- Não substitua desnecessariamente o menu nativo do navegador nem prejudique seleção de texto, links, abertura em nova aba ou gestos do sistema operacional.
- Respeite permissões de cada ação.

**Aceite:** todas as ações têm um caminho normal e alternativa acessível; abrir o menu contextual não altera o módulo ou impede uso esperado dos links.

## N04. Busca sempre ao alcance

Em sistemas com múltiplos módulos e busca global útil, mantenha a entrada visível ou acessível persistentemente no cabeçalho e disponibilize Ctrl+K (Windows/Linux) ou Cmd+K (macOS) quando viável.

- Diferencie busca global de busca contextual da tabela ou ficha.
- Não capture atalhos incompatíveis com controles em edição ou com outros fluxos; ofereça acesso visível alternativo.
- No celular, considere busca inferior quando o uso com uma mão justificar, mas não obrigue a posição. Não conflite com teclado virtual, áreas seguras, navegação ou rolagem.
- A busca deve respeitar escopo da organização/conta, perfil, autorização e minimização de dados. Siga a regra 17 de `ux-performance.md` para tolerância a digitação e respostas assíncronas.

**Aceite:** localizar a busca a partir de qualquer módulo relevante por um caminho visível e pelo atalho quando adotado, sem interferir em preenchimento ou expor resultados não autorizados.

## N05. Sidebar recolhível

Em produtos desktop com vários módulos, use uma barra lateral que possa ser recolhida intencionalmente para uma faixa de ícones, liberando largura para o conteúdo.

- Mantenha item ativo evidente, grupos compreensíveis, ícones consistentes e rótulos acessíveis. No modo compacto, use tooltips também acessíveis por foco.
- Não expanda a sidebar automaticamente no hover nem provoque deslocamento inesperado de tabelas. A mudança de largura acionada explicitamente pelo usuário é permitida e deve ser estável.
- Em telas menores, utilize drawer acionável ou outra navegação adequada ao contexto. Uma barra inferior ou flutuante pode ser adequada quando facilita navegação sem obstrução, desperdício de espaço ou prejuízo à acessibilidade.
- Preserve a preferência individual quando apropriado (N11).

**Aceite:** alternar entre estados expandido e compacto sem perda de contexto, mantendo identificação, foco e acessibilidade; a versão mobile preserva acesso aos módulos.

## N06. Feedback imediato de navegação

Aplicar à navegação a regra 7 (resposta visual perceptível em até 100 ms como alvo) e a regra 22 (estabilidade visual) de `ux-performance.md`.

- Reconheça a interação prontamente, sem confundir estado pressionado, carregamento, seleção efetiva e falha de navegação.
- Use transições curtas, discretas e que não bloqueiem novas operações; não adie resposta apenas para completar uma animação.
- O item ativo deve refletir a rota efetiva, não um destino cuja navegação falhou.
- Preserve foco e respeite movimento reduzido.

**Aceite:** a interação recebe resposta visual imediata nas condições representativas acordadas, e a navegação concluída mantém a localização correta evidente; não invente um segundo limite de tempo separado da regra 7.

## N07. Central de comandos (Command Palette)

Em sistemas com muitos módulos ou tarefas frequentes, avalie uma interface de busca de comandos acionável por Ctrl+K/Cmd+K, conforme N04.

- Permita localizar páginas, registros autorizados e ações rápidas relevantes, distinguindo categorias e indicando contexto.
- Suporte digitação, setas, Enter, Esc, foco visível, leitor de tela e acesso por toque.
- Não efetive pagamentos, exclusões, envios a destinatários ou outras ações sensíveis definitivas diretamente por um comando sem o fluxo de confirmação apropriado.
- Não confunda seleção de um comando com confirmação de ação sensível.
- Se uma busca simples cumprir o objetivo com menor complexidade, não implemente uma central de comandos apenas pelo efeito estético.

**Aceite:** um usuário autorizado acessa páginas e ações frequentes por teclado e/ou toque; nenhum resultado ou comando contorna permissões, validação ou confirmação de risco.

## N08. Registros recentes e favoritos

Quando houver consultas recorrentes, ofereça atalhos para registros recentemente consultados (ex.: últimos itens consultados) e módulos favoritos.

- Apresente nome/contexto suficiente para identificação segura, sem dados pessoais desnecessários.
- Separe preferências por usuário e organização/conta; não compartilhe históricos entre pessoas ou organizações.
- Filtre novamente as permissões e a existência de um registro ao abrir o atalho. Remova ou sinalize atalhos inválidos.
- Não reorganize o menu principal automaticamente conforme frequência de uso. Mantenha uma área explícita de favoritos/recente.
- Ofereça controle sobre remoção de favoritos e, quando pertinente, limpeza do histórico.

**Aceite:** os atalhos reduzem o custo de acesso em consultas repetidas; registros removidos, de outra organização ou sem autorização não são expostos nem abertos indevidamente.

## N09. Navegação hierárquica (Breadcrumbs)

Em fluxos com múltiplos níveis, mostre um caminho contextual, como Catálogo > Eletrônicos > Produto.

- O usuário deve reconhecer a seção ativa e poder retornar ao nível anterior por um caminho claro.
- Utilize breadcrumbs quando houver hierarquia real; não repita a informação em páginas simples.
- No celular, compacte os níveis preservando a forma de retornar e o contexto necessário.
- Não utilize breadcrumbs como substituto do histórico do navegador.
- Trate alterações não salvas conforme a regra 18 de `ux-performance.md`.

**Aceite:** o usuário identifica onde está e retorna ao nível superior sem perder indevidamente dados ou contexto de trabalho.

## N10. Navegação diretamente para o conteúdo (Deep Linking e histórico)

Quando adequado, associe uma rota estável a cada módulo, ficha, aba ou registro importante.

- Permita acesso por URL, abertura em nova aba, atualização da página e navegação Voltar/Avançar do navegador.
- Recupere estado navegável e aplique filtros/abas quando pertinente, de acordo com a regra 11 de `ux-performance.md`.
- Não exponha nomes, identificadores pessoais, dados sensíveis, segredos, credenciais ou outros dados sensíveis em URLs. Utilize identificadores não sensíveis e valide acesso no servidor em toda abertura.
- Resolva links inválidos, registros removidos e falta de permissão com feedback adequado.
- Preserve alterações pendentes conforme a regra 18; não bloqueie gestos nativos do navegador ou do sistema operacional.

**Aceite:** nas rotas aplicáveis, abrir diretamente, recarregar e usar Voltar/Avançar recupera a localização correta, respeita acesso e não descarta trabalho indevidamente.

## N11. Preferências de navegação persistentes

Quando houver preferências individuais relevantes, preserve sidebar expandida/recolhida, favoritos, densidade, ordenação, visualização e última aba pertinente.

- A regra 11 de `ux-performance.md` é a fonte primária para preservação de contexto; este padrão trata especificamente de preferências de navegação.
- Persista somente dados apropriados, com escopo por usuário e organização/conta quando pertinente.
- Respeite dispositivo, tamanho da tela e estado atual. Não force configuração desktop incompatível em celular.
- Ofereça uma forma de restaurar os padrões. Nunca preserve uma permissão, seleção crítica ou informação de outra pessoa indevidamente.

**Aceite:** reabrir a sessão mantém preferências legítimas, sem misturar usuários/organizações, e permite restaurar padrões.


## N12. Navegação inteligente em submenus (Menu Aim / Safe Triangle)

Obrigatório quando houver submenus em cascata acionados por hover, como menus de ações, categorias e submódulos. Não crie menus em cascata apenas para aplicar este padrão.

- Ao abrir o submenu, acompanhe posições recentes do ponteiro e a direção do deslocamento. Forme uma zona de proteção entre a posição de origem do cursor e os cantos da borda de entrada do submenu aberto (direita, esquerda ou outra direção conforme seu posicionamento real).
- Enquanto o ponteiro seguir uma trajetória em direção ao submenu dentro da zona, preserve o submenu atual mesmo passando sobre outras categorias. Use uma janela curta, de aproximadamente 300 ms como referência, ajustável e limitada; não reinicie indefinidamente o prazo de uma troca pendente.
- Se o ponteiro sair da zona ou se afastar do submenu, cancele a proteção e ative imediatamente o item sob ele. Se parar sobre outra categoria, finalize a troca dentro do prazo de referência. Não aplique um atraso fixo a todas as trocas.
- Permita atravessar um pequeno espaço entre menu e submenu sem fechamento acidental. Mantenha dimensões e posição estáveis durante a interação; recalcule a geometria quando houver redimensionamento, rolagem, reposicionamento ou inversão do lado de abertura.
- Clique ou toque intencional tem prioridade sobre a proteção: abra/navegue imediatamente conforme o tipo de item, cancelando temporizadores pendentes. No toque, não dependa de hover; no teclado, setas, Enter e Esc navegam, abrem/fecham e devolvem o foco de forma previsível, com foco visível. Preserve a semântica acessível do componente.
- Ações críticas ou destrutivas devem ter caminho visível ou acionado explicitamente por clique/toque, com as confirmações aplicáveis. Hover nunca é o único caminho.
- Priorize componentes existentes que ofereçam esse comportamento. Evite renderizações desnecessárias a cada evento de movimento do ponteiro; encerre escutas e temporizadores quando o menu fechar/desmontar.

**Aceite:** em menus principais com cascata, o teste E2E movimenta o ponteiro diagonalmente de uma categoria ao submenu, cruzando outras categorias e eventual pequeno espaço, sem troca acidental durante a travessia protegida; ao se dirigir a outra categoria e permanecer nela, a troca ocorre em até aproximadamente 300 ms (limite explicitado na spec). Cubra abertura à direita/esquerda quando aplicável, saída da zona, clique imediato, teclado, toque, foco e reposicionamento. Verifique que nenhuma troca permanece bloqueada indefinidamente e que ações importantes continuam acessíveis.

## Limites de navegação

- Considere gestos de navegação quando adequados à plataforma, com alternativa explícita acessível; não crie gestos personalizados de deslizar para trocar abas ou voltar quando conflitarem com tabelas, formulários, seleção, rolagem ou preservação de trabalho. Preserve os gestos nativos do navegador e do sistema.
- Evite navegação flutuante que desperdice espaço ou oculte conteúdo, e sidebar que se expanda inesperadamente. Navegação flutuante funcional é válida quando contextual, acessível e não obstrutiva.
- Não use animações que atrasem a tarefa ou escondam a localização atual. Mantenha item ativo claro e retorno identificável.
- Não esconda ações indispensáveis em hover, clique direito ou toque prolongado; ofereça caminhos visíveis e acessíveis.
- Não reorganize itens do menu principal automaticamente por frequência de uso. Ofereça favoritos separados.
- Não abra modais nem exija retornar à Home quando a tarefa puder ser concluída diretamente sem prejudicar segurança ou compreensão.
- Não force nenhum padrão em um módulo que não se beneficie dele. Justifique as exceções.

## Aplicação no Product Experience

1. No brainstorming/PRD, identificar módulos, tipos de usuários, dispositivos, frequência de uso, níveis de navegação, rotas e tarefas recorrentes.
2. Na etapa UX/UI, definir arquitetura de navegação, componentes globais e comportamento por breakpoint. Registrar quais padrões N01–N12 se aplicam a cada módulo e caso específico e justificar em uma linha os não aplicáveis. Agrupar módulos equivalentes e indicar padrões globais uma única vez.
3. Na spec, incluir matriz de padrões, comportamento e critérios de aceite verificáveis, além de dependências frontend/backend (rotas, busca, permissões, persistência). Integrar aos critérios das 23 regras sem duplicação.
4. No plano e implementação, referenciar os critérios de navegação em tarefas correspondentes, reutilizar componentes e deixar explícitas as decisões que não foram aprovadas.
5. No QA, verificar fluxos entre módulos, foco/teclado/toque, localização ativa, breadcrumbs/retorno quando aplicáveis, links diretos, preservação de estado, isolamento de dados e responsividade. Nos menus em cascata, testar N12 por trajetórias reais de ponteiro, clique, teclado e toque. Testar os padrões efetivamente adotados; não declarar sucesso sem evidências.

Modelo de matriz:

| Módulo / fluxo | Padrões aplicáveis (N01–N12) | Comportamento desktop/mobile | Critérios de aceite e evidência esperada | Não aplicáveis + motivo |
|---|---|---|---|---|
| <módulo ou grupo de módulos equivalentes> | <IDs> | <comportamento> | <verificação mensurável/observável> | <IDs + justificativa> |

O objetivo é reduzir esforço, manter a orientação espacial e permitir que o usuário trabalhe com fluidez, sem sacrificar segurança, previsibilidade nem acessibilidade.
