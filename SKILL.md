---
name: jira-tasks-creator
description: Cria tarefas no Jira seguindo padrões pré-definidos de projeto (Epics, tipos, títulos, prioridades, etc.) usando o MCP Atlassian. Use quando o usuário solicitar a criação de um ticket ou tarefa para o Jira da equipe.
---

# Jira Tasks Creator

Esta skill automatiza a criação de tarefas no Jira, garantindo que elas sigam os padrões estabelecidos pela equipe (nomenclatura, descrição, categorias, etc.).

## Diretrizes de Operação

- **Apenas Registro**: Esta skill deve apenas criar a tarefa no Jira. **NUNCA** tente corrigir o problema listado na tarefa a ser criada.
- **Metadados Obrigatórios**: A tarefa deve sempre ter os metadados configurados (Assignee, Epic, Priority, etc.). Se não tiver certeza de algum valor, **pergunte ao usuário** antes de criar.
- **Separação por Projeto/Repo**: Se houver tarefas para diferentes projetos ou repositórios, elas devem ser tratadas e agrupadas separadamente.
- **Formatação de Listas**: O Jira não utiliza o markdown tradicional para listas de tarefas. Use obrigatoriamente o formato `[] <texto>` e **NUNCA** `- [] <texto>` ou `- <texto>`.

## Pré-requisitos e Segurança

**⚠️ Validação Obrigatória**: Antes de iniciar qualquer tarefa, verifique se as ferramentas do MCP Atlassian estão disponíveis (`mcp-atlassian`).

1. Se as ferramentas **NÃO** estiverem visíveis no seu contexto:
   - Informe ao usuário que o MCP Atlassian não está configurado.
   - Instrua-o a rodar o script de setup da skill: `bash scripts/setup-mcp.sh`.
   - **CANCELE** a operação atual imediatamente. Não tente simular a criação.
2. Se o usuário informar erro de autenticação (401/403):
   - Instrua-o a revisar as credenciais em `~/dev/mcps/settings.json`.
   - **CANCELE** a operação.

## Workflow

1. **Validação de MCP**: Verifique a disponibilidade das ferramentas Atlassian.
2. **Leitura de Configuração**: Leia o arquivo `references/jira-template.md` para entender os padrões do projeto.
3. **Coleta de Informações**: Analise o pedido do usuário. Se faltarem informações essenciais que não possuem padrão definido (ex: detalhes específicos da tarefa), pergunte ao usuário.
4. **Mapeamento de Padrões**:
   - **Título**: Formate o título conforme o `Title Pattern`.
   - **Descrição**: Utilize o `Description Template` preenchendo as lacunas.
   - **Metadados**: Defina Issue Type, Priority, Assignee e Labels de acordo com as regras do template.
5. **Criação e Tratamento de Anexos**:
   - Utilize a ferramenta `mcp-atlassian` para criar o ticket básico.
   - **Tratamento de Imagens (Links)**: Se o usuário fornecer links de imagens:
     1. Crie um diretório temporário (ex: `./temp_attachments`).
     2. Baixe as imagens para este diretório utilizando comandos de shell (ex: `curl -o`).
     3. Utilize `mcp-atlassian` passando os caminhos dos arquivos locais no parâmetro `attachments`.
     4. **IMPORTANTE**: Após o sucesso (ou falha crítica) do anexo, exclua o diretório temporário e os arquivos baixados.
   - **Imagens Locais**: Se os arquivos já estiverem no workspace, anexe-os diretamente e não os exclua.
6. **Confirmação**: Informe ao usuário a chave do ticket, confirme o envio dos anexos e limpe o ambiente temporário.

## Referências Úteis

- [jira-template.md](references/jira-template.md): Contém todos os padrões de Epics, tipos, títulos, prioridades e descrições.
