# Instalación y Configuración de WordPress

## Stack Tecnológico

- **Sistema Operativo**: Ubuntu 22.04 LTS
- **Servidor Web**: Apache 2.4.66
- **PHP**: 8.5.4 con módulos mysqli, mysqlnd, pdo_mysql
- **WordPress**: 7.0 (latest)
- **Base de Datos**: MySQL 8.0 en Amazon RDS
- **Herramientas**: wp-cli, AWS CLI

## Método de Instalación

WordPress fue instalado de forma automatizada mediante **User Data** en las instancias EC2, asegurando que cada instancia nueva creada por el Auto Scaling Group tenga la misma configuración.

### Script User Data

```bash
#!/bin/bash
# Actualizar sistema
apt update -y && apt upgrade -y

# Instalar Apache, PHP y extensiones
apt install -y apache2 php php-mysqli php-mysqlnd php-pdo-mysql php-curl php-gd php-mbstring php-xml php-zip php-imagick unzip wget curl

# Instalar wp-cli
curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp

# Descargar WordPress
wget https://wordpress.org/latest.tar.gz -O /tmp/latest.tar.gz
tar -xzf /tmp/latest.tar.gz -C /var/www/
chown -R www-data:www-data /var/www/wordpress

# Configurar Apache
cat > /etc/apache2/sites-available/wordpress.conf << 'APACHE'
<VirtualHost *:80>
    DocumentRoot /var/www/wordpress
    <Directory /var/www/wordpress>
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>
APACHE

a2dissite 000-default.conf
a2ensite wordpress.conf
a2enmod rewrite
systemctl restart apache2

# Instalar WordPress vía wp-cli
cd /var/www/wordpress
wp core download --force
wp config create --dbname=wordpress --dbuser=admin --dbpass=admin123 --dbhost=comercial-nova-db.cbmfksc9tota.us-east-1.rds.amazonaws.com
wp core install --url=http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com --title="Comercial Nova" --admin_user=admin --admin_password=Admin12345 --admin_email=admin@comercialnova.com

# Regenerar claves de seguridad
wp config shuffle-salts
```

### Post-Instalación

1. Se sincronizaron las claves de autenticación entre instancias para permitir sesiones de usuario consistentes a través del ALB:
   - `AUTH_KEY`, `SECURE_AUTH_KEY`, `LOGGED_IN_KEY`, `NONCE_KEY`
   - `AUTH_SALT`, `SECURE_AUTH_SALT`, `LOGGED_IN_SALT`, `NONCE_SALT`

2. Se configuró `wp-config.php` con:
   - Conexión a RDS MySQL
   - Prefijo de tabla: `wp_`
   - Modo debug deshabilitado
   - Claves de seguridad únicas

## Acceso

- **URL del sitio**: http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com
- **URL admin**: http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com/wp-admin
- **Usuario**: admin
- **Contraseña**: Admin12345

## Verificación

```bash
# Verificar instalación vía wp-cli
wp core is_installed
# Devuelve: true

# Verificar conexión a base de datos
wp db check

# Verificar tablas instaladas
wp db tables
```
