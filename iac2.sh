#!/bin/bash

# Infraestrutura como Código - Provisionamento de um Servidor Web (Apache)
# Uso (como root): ./iac2.sh
# Atualiza o sistema, instala o Apache e publica uma aplicação web de exemplo.

set -e

SITE_ZIP_URL="https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip"
WEB_ROOT="/var/www/html"
TMP_DIR="/tmp/site-dio"

if [ "$(id -u)" -ne 0 ]; then
  echo "Execute este script como root (sudo ./iac2.sh)."
  exit 1
fi

echo "Atualizando o servidor..."
apt-get update
apt-get upgrade -y

echo "Instalando o Apache, unzip e wget..."
apt-get install -y apache2 unzip wget

echo "Baixando a aplicação web..."
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"
cd "$TMP_DIR"

if wget -q "$SITE_ZIP_URL" -O site.zip && unzip -q site.zip; then
  echo "Copiando os arquivos da aplicação para $WEB_ROOT..."
  rm -rf "${WEB_ROOT:?}"/*
  cp -R linux-site-dio-main/* "$WEB_ROOT"/
else
  echo "Não foi possível baixar a aplicação. Publicando uma página padrão..."
  cat > "$WEB_ROOT/index.html" <<'HTML'
<!DOCTYPE html>
<html lang="pt-BR">
<head><meta charset="UTF-8"><title>Servidor Web provisionado</title></head>
<body>
  <h1>Servidor Apache provisionado com sucesso!</h1>
  <p>Esta máquina foi configurada automaticamente pelo script iac2.sh (Infraestrutura como Código).</p>
</body>
</html>
HTML
fi

echo "Ajustando permissões..."
chown -R www-data:www-data "$WEB_ROOT"

echo "Habilitando e iniciando o Apache..."
systemctl enable apache2 >/dev/null 2>&1 || true
systemctl restart apache2 2>/dev/null || service apache2 restart

rm -rf "$TMP_DIR"

IP=$(hostname -I 2>/dev/null | awk '{print $1}')
echo "Fim! Acesse http://${IP:-localhost} no navegador."
