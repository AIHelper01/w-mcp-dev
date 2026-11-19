FROM node:24.22.0-alpine

WORKDIR /mcp

# Upgrade the SDK used by the HTTP transport as well as the one used by 12306.
RUN npm init -y >/dev/null \
    && npm pkg set \
    'dependencies.12306-mcp=0.3.10' \
    'overrides.@modelcontextprotocol/sdk=1.32.1' \
    && npm install --no-audit --no-fund
