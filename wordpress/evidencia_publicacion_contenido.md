# Evidencia de Publicación de Contenido

## Acceso al Panel de Administración

1. Navegar a http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com/wp-admin
2. Iniciar sesión con:
   - **Usuario**: admin
   - **Contraseña**: Admin12345
3. Captura de pantalla del dashboard: `../evidencias/capturas_servicios/wp-dashboard.png`

## Publicación de un Artículo

### Paso 1: Crear nueva entrada
1. En el menú lateral, ir a **Entradas → Añadir nueva**
2. Ingresar título y contenido del artículo
3. Insertar una imagen desde la biblioteca de medios
4. Captura de pantalla del editor: `../evidencias/capturas_servicios/wp-editor-post.png`

### Paso 2: Publicar
1. Hacer clic en **Publicar**
2. Confirmar la publicación
3. Captura de pantalla del post publicado: `../evidencias/capturas_servicios/wp-post-published.png`

### Paso 3: Verificar en el frontend
1. Visitar la URL del sitio para ver el artículo publicado
2. Captura de pantalla: `../evidencias/capturas_servicios/wp-frontend-post.png`

## Subida de Medios a S3

1. Los archivos multimedia se almacenan localmente en `/var/www/html/wp-content/uploads/`
2. La configuración con S3 permite mover estos archivos al bucket `comercial-nova-media`
3. Verificación de subida a S3:
   ```bash
   aws s3 ls s3://comercial-nova-media/ --recursive
   ```
4. Captura de pantalla: `../evidencias/capturas_servicios/s3-media-files.png`

## Resultados Esperados

| Componente | Estado | Evidencia |
|------------|--------|-----------|
| Login al panel admin | Exitoso | `capturas_servicios/wp-login.png` |
| Dashboard de WordPress | Visible | `capturas_servicios/wp-dashboard.png` |
| Creación de entrada | Funcional | `capturas_servicios/wp-editor-post.png` |
| Publicación | Exitosa | `capturas_servicios/wp-post-published.png` |
| Visualización frontend | Correcta | `capturas_servicios/wp-frontend-post.png` |
| Medios en S3 | Almacenados | `capturas_servicios/s3-media-files.png` |

## Notas

- Si el plugin S3 Offload Media no está instalado, los medios se almacenan localmente en el disco EBS de la instancia EC2.
- Para habilitar el almacenamiento directo en S3, se recomienda instalar el plugin "WP Offload Media Lite" desde el repositorio de plugins de WordPress.
