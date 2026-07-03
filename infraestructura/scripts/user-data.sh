#!/bin/bash
# User Data Script para instancias EC2 de WordPress
# Comercial Nova - AWS Deployment

set -e

# Variables
DB_NAME="wordpress"
DB_USER="admin"
DB_PASS="admin123"
DB_HOST="comercial-nova-db.cbmfksc9tota.us-east-1.rds.amazonaws.com"
WP_URL="http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com"
WP_TITLE="Comercial Nova"
WP_ADMIN_USER="admin"
WP_ADMIN_PASS="Admin12345"
WP_ADMIN_EMAIL="admin@comercialnova.com"

echo "[$(date)] Iniciando instalacion de WordPress..."

# Actualizar sistema
apt update -y && apt upgrade -y

# Instalar Apache, PHP y extensiones necesarias
apt install -y apache2 php libapache2-mod-php \
    php-mysqli php-mysqlnd php-pdo-mysql \
    php-curl php-gd php-mbstring php-xml php-zip php-imagick \
    unzip wget curl

# Instalar wp-cli
curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp

# Descargar WordPress
wget https://wordpress.org/latest.tar.gz -O /tmp/latest.tar.gz
tar -xzf /tmp/latest.tar.gz -C /var/www/
chown -R www-data:www-data /var/www/wordpress

# Configurar Apache
cat > /etc/apache2/sites-available/wordpress.conf << 'EOF'
<VirtualHost *:80>
    DocumentRoot /var/www/wordpress
    <Directory /var/www/wordpress>
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>
EOF

a2dissite 000-default.conf
a2ensite wordpress.conf
a2enmod rewrite
systemctl restart apache2

# Instalar WordPress via wp-cli
cd /var/www/wordpress

wp core download --force
wp config create \
    --dbname="$DB_NAME" \
    --dbuser="$DB_USER" \
    --dbpass="$DB_PASS" \
    --dbhost="$DB_HOST"

if wp core is_installed 2>/dev/null; then
    echo "WordPress ya instalado. Actualizando URL..."
    wp option update siteurl "$WP_URL"
    wp option update home "$WP_URL"
else
    wp core install \
        --url="$WP_URL" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASS" \
        --admin_email="$WP_ADMIN_EMAIL"
fi

# Regenerar claves de seguridad
wp config shuffle-salts

echo "[$(date)] Instalacion completada exitosamente."
