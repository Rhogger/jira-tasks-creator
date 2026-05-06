# Configuração de Padrões do Jira

Preencha as informações abaixo para que a skill possa automatizar a criação de tarefas corretamente.

## Informações do Projeto
- **Project Key**: `[EX: PROJ]`
- **Default Issue Type**: `Task`

## Epics Disponíveis
Mapeamento de nomes amigáveis para Issue Keys de Epics.
- `[Nome Amigável]`: `[ISSUE-KEY]`
- `Desenvolvimento`: `PROJ-123`

## Padrão de Título (Title Pattern)
Exemplo: `[PREFIXO] - [Breve resumo]`
- **Padrão**: `[CATEGORIA]: [Resumo]`

## Prioridades
Mapeamento de criticidade.
- `Alta`: `High`
- `Média`: `Medium`
- `Baixa`: `Low`

## Responsáveis (Assignees)
Mapeamento de nomes ou papéis para Account IDs ou E-mails.
- `Tech Lead`: `accountid:...`
- `Dev Backend`: `email@company.com`

## Categorias (Labels/Components)
Lista de labels ou componentes padrão por tipo de tarefa.
- `Bug`: `bug, urgent`
- `Feature`: `enhancement, frontend`

## Anexos e Imagens
- **Bugs**: Sempre solicitar ou anexar prints/logs se disponíveis.
- **Formato**: Preferencialmente PNG ou JPEG para evidências visuais.

## Padrão de Descrição (Description Pattern)
Template em Markdown para o campo de descrição.

```markdown
## Contexto
[Descreva o porquê desta tarefa]

## Requisitos / Critérios de Aceite
- [ ] Item 1
- [ ] Item 2

## Notas Adicionais
[Qualquer outra informação relevante]
```
