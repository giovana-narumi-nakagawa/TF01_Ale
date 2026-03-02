# Configuração do Servidor

## Segurança
- Permissões 755 nos arquivos
- Usuário www-data como dono dos arquivos
- Nginx rodando como serviço gerenciado

## Logs
- Acesso: /var/log/nginx/tf01_access.log
- Erros: /var/log/nginx/tf01_error.log

## Inicialização Automática
- systemctl enable nginx