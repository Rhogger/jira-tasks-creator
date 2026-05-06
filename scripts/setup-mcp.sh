#!/bin/bash
set -e

# Cores para o output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

MCP_DIR="$HOME/dev/mcps"
echo -e "${BLUE}📁 Criando diretório em $MCP_DIR...${NC}"
mkdir -p "$MCP_DIR"

SETTINGS_FILE="$MCP_DIR/settings.json"

if [ ! -f "$SETTINGS_FILE" ]; then
    echo -e "${BLUE}📄 Criando template de settings.json...${NC}"
    cat <<EOF > "$SETTINGS_FILE"
{
  "mcpServers": {
    "mcp-atlassian": {
      "command": "uvx",
      "args": [
        "mcp-atlassian"
      ],
      "env": {
        "JIRA_URL": "https://SUA_INSTANCIA.atlassian.net",
        "JIRA_USERNAME": "seu-email@dominio.com",
        "JIRA_API_TOKEN": "SEU_TOKEN_AQUI"
      }
    }
  }
}
EOF
    echo -e "${GREEN}✅ Arquivo $SETTINGS_FILE criado com template.${NC}"
else
    echo -e "ℹ️ Arquivo $SETTINGS_FILE já existe. Pulando criação."
fi

echo -e "${BLUE}📦 Instalando uv (gerenciador de pacotes Python)...${NC}"
curl -LsSf https://astral.sh/uv/install.sh | sh

# Garante que o uv está no PATH para a sessão atual
export PATH="$HOME/.local/bin:$PATH"

echo -e "${BLUE}📥 Fazendo pull do mcp-atlassian...${NC}"
uvx mcp-atlassian --help > /dev/null

echo -e "\n${GREEN}---------------------------------------------------${NC}"
echo -e "${GREEN}🚀 MCP Atlassian configurado parcialmente!${NC}"
echo -e "${GREEN}---------------------------------------------------${NC}"
echo -e "Passos Finais Necessários:"
echo -e "1. Acesse: ${BLUE}https://id.atlassian.com/manage-profile/security/api-tokens${NC}"
echo -e "2. Clique em 'Create API token' e dê um nome (ex: Gemini CLI)"
echo -e "3. Copie o token IMEDIATAMENTE."
echo -e "4. Edite o arquivo ${BLUE}$SETTINGS_FILE${NC} e preencha as credenciais."
echo -e "5. Certifique-se de que o seu MCP host (ex: Claude Desktop ou Gemini CLI config) aponta para este arquivo ou servidor."
echo -e "${GREEN}---------------------------------------------------${NC}"
