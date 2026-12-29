# Instrução permanente: performance, usabilidade e eficiência operacional

**Aplicação:** sistemas web/desktop, aplicativos móveis, sites, landing pages, e-commerce e demais produtos digitais.  
**Referência:** Product Experience v3.4.0

## Índice
- [Diretriz geral](#1-diretriz-geral)
- [23 regras de UX e critérios de aceite](#2-repertório-de-regras-de-ux)
- [Diretrizes transversais](#3-diretrizes-transversais)
- [Aplicação no fluxo Product Experience](#4-aplicação-no-fluxo-product-experience)
- [Prioridades](#5-prioridades-de-aplicação)
- [Limites](#6-limites-não-negociáveis)
- [Princípio final](#7-princípio-final-de-decisão)

## 1. Diretriz geral

Avalie as 23 regras como repertório de soluções em qualquer produto digital. Adote as que favoreçam a tarefa e o contexto; preserve os princípios universais de clareza, acessibilidade, integridade e feedback verdadeiro. Não force componentes nem fluxos que não tragam benefício.

Considere três pilares complementares:

- **Performance real:** quanto tempo o sistema efetivamente demora para processar uma operação (queries, cache, payload, infraestrutura e renderização).
- **Performance percebida:** quanto tempo o usuário sente que a operação demorou.
- **Eficiência operacional:** quanto tempo e esforço o usuário precisa empregar para alcançar seu objetivo.

Escolha a abordagem pelo público, dispositivos, frequência, objetivos e ambiente: mobile-first, desktop-first, responsiva ou adaptativa conforme evidências. Sistemas operacionais densos, aplicativos móveis, sites editoriais e landing pages têm necessidades distintas.

A interface deve ser rápida, clara, previsível e confortável. Em fluxos operacionais, priorize a redução de cliques, digitações, rolagens, deslocamentos do mouse e mudanças de contexto; em experiências de conteúdo, descoberta e conversão, use espaço, hierarquia e narrativa conforme o propósito. Não confunda simplicidade estética com eficiência operacional: esconder uma ação frequentemente utilizada pode deixar uma tela visualmente mais limpa, mas piorar seu uso.

Nenhuma regra substitui a integridade dos dados, a segurança, a acessibilidade ou a necessidade de performance real.

## 2. Repertório de regras de UX

### Regra 1. Lei de Postel na entrada de dados

Aceite variações naturais na maneira como o usuário digita informações e normalize os dados para o formato do sistema.

- Aceite identificadores, códigos postais, telefone, datas e valores quando digitados em formatos locais válidos, sem máscara, com espaços ou símbolos usuais (ex.: CPF e CEP no Brasil).
- Permita colar conteúdos e editar partes do campo sem prejudicar o posicionamento do cursor.
- Formate durante a digitação quando isso facilitar o preenchimento; normalize e valide antes de persistir.
- Não interprete silenciosamente datas, valores monetários ou dados sensíveis ambíguos. Solicite confirmação ou indique explicitamente o formato esperado.
- Valide também no servidor. Aceitar formatos diferentes não significa aceitar valores inválidos.

**Critério de aceite:** um identificador válido digitado somente com números ou com pontuação prevista no formato local resulta no mesmo valor normalizado, sem travar a digitação.

### Regra 2. Progresso visível e feedback contextual

Em esperas superiores a aproximadamente 1 segundo, mostre o que o sistema está fazendo por meio de mensagens ou estágios reais.

- Utilize mensagens específicas, como "Buscando resultados...", "Gerando PDF..." ou "Enviando...".
- Evite spinner genérico sem contexto em operações prolongadas.
- Quando não for possível medir o avanço, use um indicador indeterminado acompanhado de uma descrição verdadeira.
- Evite indicadores que aparecem e desaparecem em uma fração de segundo, causando piscadas.
- Nunca invente estágios, estimativas ou informações sobre o processamento.

**Critério de aceite:** durante uma operação simulada de vários segundos, o usuário consegue identificar o que está em andamento.

### Regra 3. Validação na hora

Valide cada campo ao sair dele (onBlur) e, quando fizer sentido, durante a digitação.

- Apresente erros junto ao campo, em linguagem simples, indicando como corrigi-los.
- Não interrompa o preenchimento normal nem apresente um erro prematuro enquanto o usuário ainda está digitando.
- Verifique requisitos, duplicidades e dependências assim que houver informação suficiente.
- Preserve os dados preenchidos quando ocorrer um erro.
- Valide novamente no envio e no servidor, independentemente da validação visual.

**Critério de aceite:** um valor inválido é identificado antes do envio do formulário, quando verificável naquele momento, sem apagar os demais campos.

### Regra 4. Divulgação progressiva (Progressive Disclosure)

Priorize as ações, informações e campos mais relevantes para a atividade atual. Disponibilize opções secundárias em áreas recolhíveis, menus contextuais, painéis ou configurações avançadas.

- Não esconda ações recorrentes apenas para reduzir a quantidade de elementos visíveis.
- Evite destacar todas as opções com a mesma hierarquia.
- Mantenha informações relevantes, inclusive financeiras e operacionais relevantes acessíveis no momento da decisão.
- Use a frequência e a importância da ação para definir sua visibilidade.

**Critério de aceite:** a ação principal está diretamente acessível e ações secundárias permanecem localizáveis, sem navegação desnecessária.

### Regra 5. Tela esqueleto (Skeleton)

Durante o carregamento inicial de listagens, dashboards, fichas e outras telas com conteúdo estruturado, apresente skeletons compatíveis com o layout final.

- Evite telas vazias e spinners centrais em carregamentos de conteúdo estruturado.
- Não substitua desnecessariamente uma tela já carregada por um skeleton durante atualizações periódicas.
- Preserve o conteúdo existente quando ainda for útil e identifique quando estiver sendo atualizado ou puder estar desatualizado.
- Reserve espaço para os elementos que serão carregados, reduzindo mudanças de layout.

**Critério de aceite:** ao simular um carregamento inicial lento, a estrutura da tela aparece antes dos dados, sem deslocamentos relevantes quando eles chegam.

### Regra 6. Interface otimista (Optimistic UI)

Em operações reversíveis e de baixo risco, apresente imediatamente o resultado esperado enquanto o servidor processa a alteração.

- Exemplos: favoritar, marcar uma tarefa como feita, arquivar lembrete ou mover um item não crítico.
- Diferencie, quando relevante, uma alteração pendente de uma alteração confirmada pelo servidor.
- Em caso de falha, reverta o estado de forma consistente e informe claramente o que não foi salvo.
- Trate alterações concorrentes e evite sobrescrever silenciosamente dados mais recentes.
- Não utilize confirmação otimista para pagamentos, exclusões irreversíveis, envios a destinatários, registros sensíveis definitivos ou outras operações sensíveis.

**Critério de aceite:** ao simular uma falha do servidor, a alteração otimista é revertida sem perda indevida de outras alterações, e o usuário recebe uma mensagem clara.

### Regra 7. Resposta imediata às interações (Regra dos 100 ms)

Tenha como alvo uma resposta visual perceptível em até 100 ms após uma interação válida, em condições representativas de uso.

- Utilize estado pressionado, seleção, abertura imediata de um painel ou indicação de processamento conforme o contexto.
- O resultado do servidor pode demorar, mas o reconhecimento da interação deve ser imediato.
- Quando uma ação não puder ser repetida durante o processamento, impeça cliques duplicados e indique o estado atual.
- Não desabilite toda a tela quando somente uma operação precisa ser bloqueada.
- Não exiba loading quando a interação for concluída imediatamente.

**Critério de aceite:** nas operações críticas, medir o tempo entre a interação e a primeira resposta visual e verificar a prevenção de envios duplicados.

### Regra 8. Padrões inteligentes (Smart Defaults)

Preencha ou pré-selecione valores plausíveis e úteis para reduzir trabalho repetitivo.

- Exemplos: data de hoje, usuário logado, última opção válida utilizada ou configuração padrão da organização.
- A escolha deve respeitar o contexto, a organização, o perfil de acesso e a operação atual.
- Facilite a alteração do valor sugerido.
- Não transplante automaticamente informações sensíveis entre registros de pessoas.
- Não pré-selecione escolhas de risco, custo, compromisso ou consequências relevantes sem torná-las explícitas ao usuário.

**Critério de aceite:** um formulário recorrente abre com valores padrão adequados e editáveis, sem herdar dados sensíveis de outro contexto.

### Regra 9. Espera mensurável

Em exportações, relatórios, backups, importações e operações em lote, apresente progresso real sempre que o processamento permitir.

- Utilize percentual, contagem de registros ou etapas verificáveis (ex.: "37 de 120").
- Mostre estimativa de tempo restante apenas quando existir uma base razoável para calculá-la.
- Se o progresso não puder ser medido, apresente um estado indeterminado com contexto.
- Ao terminar, informe sucesso, falhas parciais ou falha total e a ação disponível.
- Não considere a operação finalizada antes da confirmação real.

**Critério de aceite:** os indicadores correspondem ao processamento real e a conclusão só é exibida após confirmação.

### Regra 10. Navegação por teclado (Keyboard Navigation)

As operações frequentes devem poder ser realizadas eficientemente em computadores, sem dependência exclusiva do mouse.

- Defina uma ordem lógica de Tab e Shift+Tab e mantenha o foco visível.
- Utilize Enter, Esc e setas conforme as convenções do componente e o contexto da operação.
- Posicione o foco no campo prioritário ao abrir formulários quando isso for útil, sem provocar abertura indesejada do teclado em dispositivos móveis.
- Ofereça atalhos descobríveis para operações frequentes. Evite conflitos com atalhos do navegador, sistema operacional e digitação em campos.
- Ao fechar modais, menus ou painéis, devolva o foco ao elemento de origem quando apropriado.

**Exemplo de aplicação:** cadastrar um cliente utilizando o teclado na maior parte do fluxo.

**Critério de aceite:** executar o fluxo principal somente com o teclado, sem perder o foco ou ficar preso em um componente.

### Regra 11. Preservação do contexto (State Persistence)

Preserve o contexto de trabalho sempre que o usuário navegar entre telas e retornar.

- Mantenha buscas, filtros, ordenação, paginação, abas, visualização e posição de rolagem quando aplicável.
- Preserve preferências de interface de forma compatível com a sessão e o perfil.
- Atualize dados que mudaram sem apagar desnecessariamente o estado de navegação.
- Não misture contextos entre organizações, usuários ou registros de pessoas.
- Permita limpar filtros e restaurar a visualização padrão.

**Exemplo de aplicação:** retornar da ficha de um registro à listagem exatamente no ponto em que o usuário estava trabalhando, respeitando a atualização dos registros.

**Critério de aceite:** navegar para uma ficha e retornar sem perder os filtros e a posição previamente selecionados.

### Regra 12. Ações sem abandonar a tela (Contextual Navigation)

Evite fragmentar fluxos simples em várias páginas ou telas independentes.

- Priorize edição inline para alterações simples.
- Utilize painéis laterais (drawers) para consultas e edições de média complexidade.
- Utilize popovers e menus contextuais para pequenas escolhas ou informações complementares.
- Utilize modais quando for necessário concentrar a atenção em uma tarefa delimitada.
- Reserve páginas independentes para operações cuja complexidade realmente justifique espaço ou contexto próprio.
- Não empilhe modais desnecessariamente. Adapte o padrão ao tamanho da tela.

**Critério de aceite:** uma alteração simples pode ser concluída sem abandonar a tela principal ou perder seu contexto.

### Regra 13. Atualização localizada (Partial UI Update)

Ao modificar um dado, atualize somente os componentes afetados, incluindo os dados derivados e indicadores relacionados.

- Evite recarregar a página inteira quando apenas uma linha, um card ou um indicador foi alterado.
- Preserve foco, rolagem, filtros e estado dos demais componentes.
- Mantenha consistência entre informações relacionadas e não esconda dados potencialmente desatualizados.

**Exemplo de aplicação:** ao confirmar um pagamento, atualizar o saldo e o status financeiro do pedido sem reconstruir toda a ficha.

**Critério de aceite:** a alteração é refletida nos componentes dependentes sem recarregamento integral nem perda do contexto de navegação.

### Regra 14. Carregamento antecipado (Prefetching)

Quando houver vantagem comprovável, antecipe o carregamento dos recursos e dados que o usuário provavelmente acessará em seguida.

- Exemplos: recursos de uma tela frequentemente utilizada, próxima página de uma listagem ou rota com sinais de intenção de navegação.
- Utilize cache e prefetch somente quando compatíveis com a atualidade dos dados, autorização de acesso e segurança.
- Evite consultas indiscriminadas, consumo excessivo de rede ou trabalho desnecessário no servidor.
- Adapte a estratégia a dispositivos e conexões com recursos limitados.

**Critério de aceite:** quando adotado, o prefetch reduz a latência da navegação sem provocar requisições desnecessárias relevantes nem expor dados indevidos.

### Regra 15. Operações em segundo plano (Non-blocking UI)

Operações demoradas não devem impedir o usuário de realizar outras atividades independentes.

- Quando necessário, utilize processamento assíncrono real, com acompanhamento independente da tela de origem.
- Apresente status, progresso e resultado das operações em andamento de forma acessível.
- Permita acessar o resultado ao final, inclusive após navegar para outra tela, quando tecnicamente suportado.
- Ofereça cancelamento quando a operação for cancelável e informe suas consequências.
- Não permita novas operações incompatíveis com a tarefa em processamento.

**Exemplo de aplicação:** continuar utilizando o sistema enquanto um relatório financeiro é gerado.

**Critério de aceite:** navegar para outra área durante uma exportação sem perder o processamento ou a possibilidade de consultar seu resultado.

### Regra 16. Desfazer em vez de confirmar (Undo Pattern)

Para ações reversíveis e de baixo risco, prefira a possibilidade de desfazer à interrupção constante por pedidos de confirmação.

- Exiba uma confirmação contextual e opção de desfazer durante um intervalo apropriado, quando houver reversão efetiva.
- Garanta que a reversão alcance também o estado persistido e trate possíveis conflitos.
- Reserve caixas de confirmação para ações irreversíveis ou com consequências relevantes, financeiras, de privacidade ou de segurança.
- Não prometa desfazer uma ação que já produziu efeitos externos não reversíveis.

**Exemplo de aplicação:** arquivar um lembrete e oferecer a opção "Desfazer".

**Critério de aceite:** usar "Desfazer" restaura o estado correto, inclusive após a confirmação da operação original no servidor.

### Regra 17. Busca inteligente e tolerante (Frictionless Search)

Faça com que os mecanismos de busca se adaptem às variações naturais de digitação.

- Ignore diferenças de maiúsculas, minúsculas e acentuação quando aplicável.
- Aceite nomes incompletos e nomes intermediários omitidos.
- Aceite CPF, telefone e outros identificadores com ou sem formatação.
- Ofereça sugestões durante a digitação quando apropriado, com diferenciação de homônimos.
- Controle a frequência de requisições (debounce quando necessário) e descarte respostas antigas que possam sobrescrever resultados mais recentes.
- Informe quando não houver resultados e ofereça recuperação da busca.
- Respeite permissões e exposição mínima de dados pessoais.

**Exemplo de aplicação:** pesquisar "Maria Silva" e encontrar "Maria Aparecida da Silva".

**Critério de aceite:** variações razoáveis da consulta retornam os registros autorizados correspondentes, sem que respostas atrasadas substituam a busca atual.

### Regra 18. Proteção contra perda de trabalho (Draft Recovery)

Proteja formulários extensos e atividades em andamento contra perda acidental de informações.

- Utilize rascunhos, salvamento automático ou aviso de alterações não salvas conforme o risco e a natureza da operação.
- Diferencie claramente rascunho, salvamento em andamento, registro confirmado e falha de sincronização.
- Permita recuperar trabalho quando houver mecanismo seguro de recuperação.
- Impeça que salvamentos automáticos produzam efeitos financeiros ou outros efeitos sensíveis definitivos, salvo se o fluxo explicitamente exigir e autorizar isso.
- Não armazene indiscriminadamente informações sensíveis em armazenamento local do navegador.
- Considere sessões expiradas, múltiplas abas, alterações concorrentes e isolamento entre organizações.

**Critério de aceite:** simular uma falha de conexão ou saída acidental em um formulário extenso e verificar a recuperação segura do rascunho ou o aviso preventivo apropriado.

### Regra 19. Aproveitamento inteligente da tela (Responsive / Adaptive)

Utilize o espaço disponível de maneira eficiente, mantendo adaptação a diferentes dispositivos.

- Em sistemas operacionais desktop, considere tabelas compactas, formulários em múltiplas colunas e agrupamentos coerentes; em mobile, priorize alvos de toque, leitura e alcance; em sites/landing pages, ajuste ritmo, respiro e composição à narrativa.
- Mantenha ações frequentes próximas dos dados a que se referem.
- Utilize cabeçalhos fixos quando úteis em tabelas extensas e menus laterais retráteis quando necessário.
- Evite desperdício de espaço e rolagem injustificada em tarefas recorrentes; espaço em branco, cards amplos e rolagem narrativa são válidos quando servem à hierarquia, à leitura ou à conversão.
- Preserve legibilidade, contraste, áreas clicáveis adequadas e hierarquia visual.
- Em telas pequenas, adapte a organização sem simplesmente reduzir proporcionalmente a versão desktop.
- Evite depender exclusivamente de hover: também disponibilize ações por teclado e toque.

**Critério de aceite:** testar a tela em larguras representativas de notebook, desktop e celular, sem sobreposição, corte de informações essenciais ou necessidade de rolagem desnecessária.

### Regra 20. Redução do custo de interação (Interaction Cost)

Minimize o esforço necessário para concluir operações frequentes sem comprometer a segurança.

- Analise quantidade de cliques, digitações, deslocamentos do mouse, rolagens, mudanças de tela e tempo para conclusão.
- Elimine confirmações redundantes, preenchimentos repetitivos e etapas sem função.
- Permita atalhos operacionais, duplicação contextual e reaproveitamento seguro de valores quando úteis.
- Não sacrifique clareza, contexto ou prevenção de erros apenas para reduzir um clique.

**Critério de aceite:** nos fluxos de alta frequência, comparar a solução proposta com alternativas plausíveis e justificar as etapas mantidas.

### Regra 21. Operações em massa (Bulk Actions)

Quando uma mesma ação for repetida sobre múltiplos registros, avalie a possibilidade de realizá-la em lote.

- Utilize seleção individual e múltipla com contagem clara dos itens.
- Diferencie selecionar a página atual de selecionar todos os resultados de um filtro.
- Mostre quais registros, ou qual conjunto de registros, será afetado antes de executar operações relevantes.
- Preserve permissões, regras de negócio e validações de cada registro.
- Informe falhas individuais ou parciais e permita tentar novamente somente os itens que falharam, quando seguro.
- Ações em lote críticas exigem confirmação adequada.

**Exemplos de aplicação:** atribuir responsável, alterar status de tarefas e exportar registros selecionados.

**Critério de aceite:** a ação afeta somente o conjunto autorizado e selecionado, e o resultado distingue registros processados dos que falharam.

### Regra 22. Estabilidade visual (Layout Stability)

Evite mudanças inesperadas de posição, tamanho ou estado de elementos durante a interação.

- Reserve espaço para conteúdo carregado de forma assíncrona.
- Utilize skeletons compatíveis com o layout final.
- Mantenha a largura dos botões e elementos quando seus textos ou indicadores de loading mudarem.
- Evite reposicionamentos automáticos de tabelas enquanto o usuário estiver trabalhando, salvo quando indispensáveis e claramente sinalizados.
- Utilize notificações que não desloquem inesperadamente os controles da tela.
- Evite transições que dificultem a leitura ou interação.

**Critério de aceite:** simular latência e atualizações assíncronas enquanto o usuário interage, sem deslocamento acidental de alvos clicáveis.

### Regra 23. Prevenção de erros (Error Prevention)

Sempre que possível, impeça que um erro aconteça em vez de somente informar que aconteceu.

- Identifique duplicidades e incompatibilidades antes de confirmar a operação, quando verificáveis.
- Exiba contexto suficiente para confirmar a identidade da pessoa, organização, registro ou destinatário correto.
- Mostre valores e consequências relevantes antes de confirmar ações financeiras, sensíveis ou irreversíveis.
- Explique por que uma ação está indisponível e indique como prosseguir.
- Trate conflitos de edição simultânea sem sobrescrever dados silenciosamente.
- Proteja contra operações duplicadas também no servidor, utilizando idempotência, restrições e mecanismos transacionais quando necessários.
- Mantenha regras de negócio e controles de acesso no servidor, não somente na interface.

**Critério de aceite:** testar duplicidades, concorrência, erros de identificação e tentativas de envio repetido nos fluxos sensíveis, verificando que não resultem em registros indevidos.

## 3. Diretrizes transversais

### Acessibilidade

Todas as regras devem respeitar princípios de acessibilidade. Sempre que aplicável, adote WCAG 2.2 nível AA como referência de projeto e teste.

- Contraste legível e hierarquia visual clara.
- Foco visível, navegação por teclado e associação entre rótulos, campos e mensagens de erro.
- Não comunicar informação exclusivamente por cor, ícone ou animação.
- Suporte a leitores de tela nos fluxos relevantes, incluindo anúncios apropriados de mudanças de status.
- Respeito à preferência de movimento reduzido.
- Áreas de interação compatíveis com o dispositivo de entrada.

### Consistência e reutilização

- Adote a identidade visual e os componentes existentes de cada projeto.
- Partindo de um componente padrão, mantenha comportamento consistente nas demais telas.
- Crie componentes reutilizáveis quando não houver solução adequada no sistema existente.
- Evite adicionar bibliotecas ou dependências desnecessárias para resolver necessidades simples de interface.
- Não introduza novos padrões visuais em uma tela isolada sem justificativa.

### Segurança dos dados e situações de falha

- Diferencie estados vazios, carregamento, ausência de resultados, erro, perda de conexão, falta de permissão, dados desatualizados e sucesso confirmado.
- Sempre ofereça uma maneira clara de tentar novamente ou recuperar a operação, quando possível e seguro.
- Não permita que cache, prefetch, rascunhos ou estados otimistas exponham dados de outras organizações, usuários ou registros de pessoas.
- Priorize privacidade, isolamento de dados, integridade dos registros e confirmação real de operações sensíveis.

## 4. Aplicação no fluxo Product Experience

### Etapa de brainstorming e PRD

- Identifique os principais usuários, dispositivos de utilização e operações de alta frequência.
- Descreva objetivos de performance real, performance percebida e eficiência operacional adequados ao projeto.
- Identifique fluxos críticos, riscos e limitações que impeçam determinados padrões de UX.
- Priorize os fluxos de maior impacto e risco; se houver operações diárias, reduza seu custo de interação.

### Etapa de UX/UI

Inclua uma seção **"Performance, usabilidade e eficiência operacional"** na entrega de UX/UI.

Para cada tela ou fluxo relevante:

1. Identifique as regras aplicáveis.
2. Descreva como serão implementadas.
3. Explique as dependências, restrições e exceções relevantes.
4. Indique, em uma linha, por que cada regra não aplicável foi dispensada. Agrupe telas equivalentes quando compartilharem o mesmo padrão, evitando documentação redundante.
5. Avalie a eficiência do fluxo em quantidade de cliques, digitações, mudanças de contexto, rolagens e tempo de execução, sobretudo nas operações frequentes.

Teste nos dispositivos e modalidades de entrada prioritários e nas variações suportadas. Não transforme a avaliação em burocracia sem benefício prático.

### Etapa de especificação técnica

- Transforme cada regra aplicável em critérios de aceite observáveis ou mensuráveis.
- Defina estados de interface e transições, considerando sucesso, atraso, erro, concorrência e interrupção da operação.
- Indique onde será necessário trabalho de frontend, backend, cache, processamento assíncrono ou persistência.
- Defina condições representativas de teste para objetivos de tempo, incluindo dispositivo e condições de rede quando relevantes.

**Exemplo de critério:** ao clicar em Salvar, o botão apresenta resposta visual em até 100 ms nas condições de teste definidas, impede envios duplicados quando necessário e informa o resultado somente após a confirmação do servidor.

### Etapa de implementação

- Prefira componentes e padrões já existentes no projeto, como skeletons, botões, toasts, máscaras, painéis e estados de formulário.
- Caso não existam, desenvolva soluções reutilizáveis.
- Não altere indiscriminadamente a identidade ou arquitetura do projeto para cumprir uma regra.
- Implemente primeiro as melhorias com maior impacto no uso diário, e não necessariamente as mais chamativas.
- Não use soluções simuladas em produção para fingir progresso, sucesso ou persistência.

### Etapa de testes e revisão

Nos testes E2E, cubra as regras realmente aplicáveis, incluindo, no mínimo:

- Validação de campos e preservação do preenchimento ao ocorrer um erro.
- Resposta visual do botão, estados de loading e prevenção de envios duplicados.
- Reversão de interface otimista em caso de erro do servidor, quando utilizada.
- Navegação por teclado e gerenciamento de foco nos principais fluxos.
- Preservação de filtros e contexto após consultar uma ficha, quando aplicável.
- Comportamento em latência, falha de conexão e respostas fora de ordem.
- Proteção contra perda de trabalho em formulários extensos, quando aplicável.
- Confirmação real e integridade das ações sensíveis.
- Responsividade e estabilidade do layout nos dispositivos prioritários.

Complementarmente, utilize testes unitários e de integração para validação, normalização, permissões, concorrência e regras de negócio.

Na revisão de telas existentes, identifique violações, informe seus impactos e organize as recomendações por prioridade **antes de sugerir um redesenho**.

## 5. Prioridades de aplicação

A prioridade abaixo é ilustrativa para um sistema operacional de alta frequência, não um ranking universal. Reavalie conforme objetivos, dispositivos, frequência, riscos e necessidades do público; em landing pages, por exemplo, carregamento, estabilidade, acessibilidade e clareza do CTA podem ter prioridade.

| Regras | Prioridade |
| --- | --- |
| 1, 3, 7, 10, 11, 12, 13, 17, 18, 19, 20, 23 | Muito alta |
| 2, 4, 5, 6, 8, 9, 15, 16, 21, 22 | Alta, quando aplicável |
| 14 | Moderada, dependente de benefício técnico demonstrável |

Para priorizar melhorias em telas existentes, considere:

1. Risco de erro, perda de dados ou comprometimento da segurança.
2. Frequência da operação no cotidiano.
3. Impacto no tempo e esforço do usuário.
4. Quantidade de usuários e fluxos afetados.
5. Custo e complexidade da implementação.

## 6. Limites não negociáveis

- Performance percebida não pode esconder erros, fingir progresso, simular sucesso ou induzir o usuário a conclusões equivocadas.
- Confirmação real, integridade, privacidade e segurança dos dados prevalecem sobre velocidade e redução de cliques.
- Não adicione animações ou efeitos que atrasem o uso, causem instabilidade ou poluam a tela.
- Não imponha padrões de UX em situações nas quais eles não trazem benefício ou introduzem riscos.
- Não confunda densidade de informação com poluição visual.
- Não confunda uma interface rápida de navegar com uma interface acessível e compreensível.
- Não esconda problemas de performance real utilizando somente técnicas de performance percebida.

## 7. Princípio final de decisão

Antes de considerar uma tela ou fluxo concluído, avalie não apenas se a funcionalidade está correta, mas se a operação pode ser realizada de maneira mais rápida, natural e com menor esforço cognitivo.

Para operações de alta frequência, compare alternativas considerando cliques, digitações, mudanças de contexto, necessidade de rolagem, deslocamentos do mouse e tempo de execução.

Em tarefas repetidas, pequenas ineficiências acumulam impacto; em experiências ocasionais, compreensão, confiança e facilidade de descoberta podem ser mais importantes do que a contagem de cliques.

Atue com postura consultiva. Questione decisões que prejudiquem a produtividade, apresente alternativas melhores quando houver justificativa e não execute mudanças de interface meramente por tendência estética.

Toda decisão de interface deve contribuir para clareza, eficiência, segurança ou conforto de utilização.

**O objetivo é construir sistemas rápidos de verdade, rápidos de perceber e fáceis de operar, sem enfeites desnecessários.**
