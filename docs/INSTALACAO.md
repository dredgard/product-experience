# Manual de instalação: Product Experience

A skill funciona em quatro ambientes. Cada um é instalado de um jeito diferente:

| Ambiente | Como instalar | Alcance | Superpowers disponível? |
|---|---|---|---|
| **Claude Code** (terminal, extensão VS Code/JetBrains, aba Code do app desktop) | Plugin via GitHub | Por máquina: repita em cada computador | Sim |
| **claude.ai** (web, app desktop, celular) | Upload do ZIP | Por conta: vale em todos os dispositivos | Não |
| **ChatGPT** (web, app desktop) | Plugin (ZIP `-plugin`) **ou** Projeto | Por conta: vale em todos os dispositivos | Não |
| **Codex CLI** (opcional) | Cópia da pasta | Por máquina | Não |

> Repositório: https://github.com/dredgard/product-experience. Se estiver usando um fork, troque `dredgard` pelo seu usuário nos comandos.

---

## 1. Claude Code (recomendado: plugin)

Faça isso **uma vez em cada máquina**. O plugin fica salvo em `~/.claude/` e vale para todos os projetos e sessões daquela máquina.

### 1.1 Superpowers (recomendado, para o fluxo completo)
Dentro de uma sessão do Claude Code:
```
/plugin marketplace add obra/superpowers-marketplace
/plugin install superpowers@superpowers-marketplace
```

### 1.2 Product Experience
```
/plugin marketplace add dredgard/product-experience
/plugin install product-experience@product-experience
```
Feche e abra uma nova sessão.

### 1.3 Atualizar
```
/plugin marketplace update product-experience
```
Depois, abra uma nova sessão e confirme se a skill está na versão 3.7.0 ou posterior. Se ainda estiver na versão anterior, use o gerenciador de plugins do Claude Code para atualizar o plugin instalado.

### Alternativa sem plugin (cópia manual)
Use esta opção se não puder usar o sistema de plugins. **Escolha só uma das duas formas**: instalar como plugin e por cópia ao mesmo tempo duplica a skill.
```bash
git clone https://github.com/dredgard/product-experience.git
cd product-experience
sh scripts/install.sh                                  # macOS / Linux
powershell -ExecutionPolicy Bypass -File scripts\install.ps1   # Windows
```
Para atualizar: `git pull` e rode o script de novo.

### Verificar
Numa sessão nova, pergunte: *"quais skills você tem disponíveis?"*. `product-experience` precisa aparecer na lista. Teste também com: *"quero desenhar a tela de cadastro de clientes"*. O Claude deve usar a skill sem que você precise citá-la.

---

## 2. claude.ai: web, app desktop e celular\n\n**Atenção para a versão 3.7.0:** o ZIP individual abaixo contém apenas a coordenadora. A execução com cinco especialidades e suas referências entre pastas não foi validada em uploads individuais no claude.ai. Para a arquitetura completa, prefira o plugin no Claude Code; não considere esse ZIP uma instalação completa.

Faça isso **uma vez por conta**. A skill passa a valer em todos os dispositivos em que você entra com essa conta.

1. Baixe `product-experience.zip` na página **Releases** deste repositório. Se preferir gerar o arquivo você mesmo, rode `sh scripts/build-zip.sh` ou `scripts\build-zip.ps1`.
   - O ZIP precisa ter a **pasta** `product-experience/` no topo, com o `SKILL.md` dentro. Não compacte só os arquivos soltos.
2. Em **Settings → Capabilities**, ative **Code execution / Create and edit files**. Em planos Team/Enterprise, quem ativa é o administrador.
3. Vá em **Customize → Skills → + → Create skill → Upload a skill** e envie o ZIP. Em versões mais antigas da interface, o caminho é **Settings → Capabilities → Skills**.
4. Confirme que a skill aparece ativada na lista.

**Limitações no claude.ai:**
- O Superpowers não existe aqui. A skill segue a mesma ordem de fases sozinha e gera os mockups na conversa.
- Para atualizar, remova a skill antiga e envie o ZIP novo.
- A `description` precisa ter no máximo 200 caracteres. A desta skill já respeita esse limite.

---

## 3. ChatGPT: web e app desktop

Faça isso **uma vez por conta**. Você tem duas opções; use a A se ela estiver disponível no seu plano.

### Opção A: plugin (testado no plano Plus, em dez/2026)
1. Baixe `product-experience-plugin.zip` na página **Releases**. **Atenção:** é o arquivo com `-plugin` no nome. O `product-experience.zip` é recusado pelo ChatGPT.
2. No ChatGPT, abra **Plugins** na barra lateral e clique em **Adicionar** (canto superior direito).
3. Na janela **Novo plugin**, clique em **Escolher arquivo**, selecione o ZIP e depois **Adicionar plugin**.
4. Para atualizar, remova o plugin antigo e envie o ZIP novo.

Se a área **Plugins** não aparecer no seu plano, use a Opção B.

### Opção B: Projeto (funciona em qualquer plano com Projetos)
1. Crie um Projeto chamado **Product Experience**.
2. Nas **instruções do Projeto**, cole o conteúdo de `skills/product-experience/SKILL.md`, sem o bloco `---` do início.
3. Adicione também os cinco arquivos `SKILL.md` das especialidades com nomes distintos e mantenha suas referências identificáveis. A resolução automática entre arquivos de Projeto não foi verificada. Nos **arquivos do Projeto**, adicione `visual-quality.md`, `ux-performance.md`, `navigation-patterns.md`, `usability-heuristics.md`, `motion-design.md`, `ux-psychology.md`, `interaction-design.md` e `project-status-template.md`. O SKILL.md faz referência a eles pelo nome.
4. Inicie as conversas de produto **dentro desse Projeto**. Fora dele, a skill não vale.

**Limitações no ChatGPT:**
- Não há Superpowers. As referências a ele valem como ordem de fases.
- Na Opção B, as instruções só valem dentro do Projeto. Para atualizar, cole o texto novo e substitua os arquivos.

---

## 4. Codex CLI (opcional)\n```bash\nmkdir -p ~/.agents/skills\ncp -R skills/. ~/.agents/skills/
```
Para atualizar no Codex CLI, faça `git pull --ff-only` no clone e execute novamente o comando de cópia. Em uma nova sessão, confirme que as seis skills estão instaladas, que a versão está atualizada e que `ux-performance.md`, `navigation-patterns.md`, `usability-heuristics.md`, `motion-design.md`, `ux-psychology.md` e `interaction-design.md` estão presentes.

---

## Verificação da versão 3.7.0\n- Confirme as cinco especialidades: `produto-fluxos`, `design-visual`, `componentes-interacoes`, `navegacao-responsividade` e `auditoria-ux-ui`. Teste uma solicitação completa e uma especialidade isolada.
- Confirme a versão no `SKILL.md` e a presença de `ux-performance.md`, `navigation-patterns.md`, `usability-heuristics.md`, `motion-design.md`, `ux-psychology.md` e `interaction-design.md` junto dele.
- Em uma nova sessão, solicite uma tela ou página de produto digital e confirme que a spec registra as regras e padrões N01–N12 aplicáveis, exceções justificadas, critérios testáveis e auditoria H01–H10 com evidências e severidade, e motion M01–M19 selecionado pelo contexto.
- Se houver instalações manuais e via plugin simultâneas, escolha apenas uma para evitar versões conflitantes.

## Problemas comuns

| Sintoma | Causa provável | Solução |
|---|---|---|
| Upload no claude.ai recusado | ZIP sem a pasta no topo ou `description` com mais de 200 caracteres | Gere o ZIP pelo script; não edite a description para além de 200 caracteres |
| A skill aparece em dobro no Claude Code | Instalada como plugin e também por cópia | Remova `~/.claude/skills/product-experience` ou desinstale o plugin |
| A skill não é usada sozinha durante o brainstorming | O Claude não associou os pedidos à skill | Adicione ao `CLAUDE.md` do projeto ou ao `~/.claude/CLAUDE.md`: *"Em qualquer funcionalidade com interface, use a skill product-experience junto com o superpowers:brainstorming."* |
| Não aparece em outra máquina | O Claude Code instala por máquina | Repita o item 1 nessa máquina |
| ChatGPT ignora as regras | Conversa iniciada fora do Projeto (Opção B) | Abra a conversa dentro do Projeto |
