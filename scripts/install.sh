echo "Instalando Nginx..."
sudo apt update
sudo apt install -y nginx

echo "Copiando site..."
sudo mkdir -p /var/www/tf01
sudo cp -r website/* /var/www/tf01

echo "Configurando permissões..."
sudo chown -R www-data:www-data /var/www/tf01
sudo chmod -R 755 /var/www/tf01

echo "Configurando Nginx..."
sudo cp nginx/site.conf /etc/nginx/sites-available/tf01
sudo ln -s /etc/nginx/sites-available/tf01 /etc/nginx/sites-enabled/

sudo rm /etc/nginx/sites-enabled/default

sudo systemctl restart nginx
sudo systemctl enable nginx

echo "Deploy finalizado! Acesse: http://localhost"