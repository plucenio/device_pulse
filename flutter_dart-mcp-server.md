O servidor MCP configurado aqui (`flutter_dart-mcp-server`) expõe **14 ferramentas** com os seguintes comandos:

### 1. Análise de Código e LSP
- **`analyze_files`**: Analisa arquivos específicos ou o projeto inteiro em busca de erros e avisos (aceita `applyFixes: true` para aplicar correções rápidas).
- **`lsp`**: Recursos do Language Server Protocol do Dart:
  - `hover` — documentação e tipos em uma linha/coluna
  - `signatureHelp` — assinatura de parâmetros em uma posição
  - `resolveWorkspaceSymbol` — busca fuzzy de símbolos pelo nome
- **`roots`**: Gerencia os diretórios raiz do projeto (`add`, `remove`).

### 2. Pacotes e `pub.dev`
- **`pub`**: Executa subcomandos do gerenciador de pacotes (`add`, `deps`, `get`, `outdated`, `remove`, `upgrade`).
- **`pub_dev_search`**: Pesquisa pacotes no `pub.dev` (suporta filtros como `sdk:`, `topic:`, `publisher:`, `dependency:`, `updated:`, `has:executable`).
- **`read_package_uris`**: Lê arquivos ou lista diretórios de dependências usando URIs `package:` (a partir de `lib/`) ou `package-root:` (a partir da raiz do pacote).
- **`rip_grep_packages`**: Busca padrões com `ripgrep` dentro do código de pacotes dependentes.

### 3. Conexão com App em Execução (DTD e VM Service)
- **`dtd`**: Conecta ao Dart Tooling Daemon (pré-requisito para interagir com apps rodando):
  - `listDtdUris` — lista instâncias DTD disponíveis
  - `connect` — conecta a uma URI DTD
  - `listConnectedApps` — lista apps conectados
  - `disconnect` — desconecta de uma instância DTD
- **`vm_service`**: Interage diretamente com o VM Service (`connect`, `disconnect`, `callMethod`, `listRegisteredServices`).

### 4. Hot Reload, Restart e Erros de Runtime
- **`hot_reload`**: Executa hot reload no app Flutter ativo (opcionalmente limpando erros anteriores).
- **`hot_restart`**: Executa hot restart no app Flutter ativo (apenas Flutter; reinicia o estado).
- **`get_runtime_errors`**: Obtém os erros de runtime mais recentes do app conectado.

### 5. Inspeção e Automação de UI (Flutter)
- **`widget_inspector`**: Interage com o Widget Inspector:
  - `get_widget_tree` — obtém a árvore de widgets (opcional `summaryOnly`)
  - `get_selected_widget` — retorna o widget selecionado
  - `set_widget_selection_mode` — ativa/desativa o modo de seleção
- **`flutter_driver_command`**: Executa comandos do Flutter Driver no app ativo:
  - `get_health`, `screenshot`, `get_diagnostics_tree`, `get_offset`, `get_text`
  - `tap`, `enter_text`, `send_text_input_action`, `scroll`, `scrollIntoView`
  - `waitFor`, `waitForAbsent`, `waitForTappable`
  - `set_frame_sync`, `set_semantics`, `set_text_entry_emulation`