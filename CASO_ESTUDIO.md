# Universidad Peruana Unión
## Escuela Profesional de Ingeniería de Sistemas
### Curso: Virtualización de servicios tecnológicos

---

# Caso de Estudio Final - Implementación de WordPress en AWS

## Contexto del caso

Una empresa en crecimiento llamada **Comercial Nova** necesita implementar su nuevo portal web corporativo y de contenidos en la nube usando WordPress. La empresa busca mejorar disponibilidad, seguridad, escalabilidad y control de costos. El equipo técnico solicita una solución funcional y demostrable en AWS.

Tu equipo actuará como consultor de infraestructura y deberá desplegar una solución integral para WordPress que incluya cómputo, red, almacenamiento, base de datos, seguridad, monitoreo y análisis de costos.

## Objetivo de evaluación

Evaluar la capacidad del estudiante para:
- Implementar y poner en producción un sitio WordPress funcional en AWS.
- Configurar servicios de cómputo, almacenamiento, base de datos y red para WordPress.
- Implementar alta disponibilidad, seguridad y monitoreo.
- Justificar decisiones técnicas con enfoque en eficiencia y escalabilidad.
- Presentar un análisis de costos y optimización de la inversión cloud.

---

## Requisitos técnicos mínimos

El caso debe incluir, como mínimo, lo siguiente:

### 1. Cómputo
- Al menos 2 instancias EC2 para la capa de WordPress (web/app) o para una arquitectura con alta disponibilidad.
- Estrategia de balanceo o distribución de carga (cuando aplique).

### 2. Red
- Arquitectura de red segmentada (VPC/VNet, subred pública y privada).
- Reglas de acceso claramente definidas (Security Groups/NSG/NACL o equivalente).

### 3. Almacenamiento
- Almacenamiento persistente para contenido de WordPress (medios), respaldos o logs.
- Política básica de respaldo y retención.

### 4. Base de datos
- Implementar base de datos para WordPress (preferentemente MySQL o MariaDB administrada en RDS).
- Definir estrategia de disponibilidad y respaldo.

### 5. Alta disponibilidad y escalabilidad
- Incluir una medida real de HA (Multi-AZ, réplicas, redundancia por zonas, autohealing, etc.).
- Justificar cómo la arquitectura escala ante aumento de demanda.

### 6. Seguridad
- Aplicar principio de mínimo privilegio (IAM/permisos).
- Cifrado en reposo y/o en tránsito (según servicios usados).
- Evidenciar controles de acceso y endurecimiento básico.

### 7. Monitoreo y observabilidad
- Implementar al menos un tablero o conjunto de métricas.
- Configurar una alerta operacional relevante (CPU, memoria, latencia, errores, etc.).

### 8. Costos y optimización
- Estimar costo mensual de la arquitectura.
- Proponer al menos 3 acciones concretas de optimización de costos.
- Incluir comparación breve entre arquitectura inicial vs optimizada.

---

## Implementación obligatoria en AWS (detalle por servicio)

Para esta evaluación, el caso debe implementarse en AWS (preferentemente en AWS Academy) y estar orientado a una solución WordPress funcional. El equipo debe demostrar configuración y uso real de los siguientes servicios:

### 1. Amazon VPC (opcional)
- Crear 1 VPC propia (opcional, recomendado para mayor puntaje en arquitectura y redes).
- Crear mínimo 2 subredes en diferentes zonas de disponibilidad (1 pública y 1 privada).
- Configurar Internet Gateway y tabla(s) de rutas.
- Si usan recursos privados con salida a internet, justificar uso de NAT Gateway o alternativa.

### 2. Amazon EC2 (obligatorio)
- Desplegar mínimo 2 instancias EC2 para la capa de aplicación (o 1 aplicación + 1 apoyo, por ejemplo bastión/worker).
- Instalar y configurar stack web para WordPress (Linux + Apache/Nginx + PHP).
- Usar Security Groups con puertos mínimos necesarios.
- Endurecimiento básico: acceso SSH restringido por IP o Session Manager cuando esté disponible.
- Evidenciar estado saludable de las instancias y acceso exitoso al sitio WordPress.

### 3. Amazon S3 (obligatorio)
- Crear al menos 1 bucket para medios de WordPress, respaldos o logs.
- Configurar políticas de acceso seguras (no público, salvo caso justificado y documentado).
- Habilitar versionado o definir política de retención/ciclo de vida.
- Evidenciar carga y recuperación de al menos un archivo de prueba.

### 4. Amazon RDS (obligatorio)
- Crear una instancia RDS para WordPress (MySQL o MariaDB).
- Configurar red privada y acceso solo desde capa de aplicación (EC2).
- Habilitar respaldo automático y documentar ventana de backup.
- Realizar prueba funcional en WordPress: instalación completa, inicio de sesión y publicación de contenido almacenado en base de datos.

### 5. Elastic Load Balancing y/o Auto Scaling (obligatorio)
- Integrar Application Load Balancer para distribuir tráfico entre EC2.
- Configurar Auto Scaling Group con política simple por CPU o métrica equivalente.
- Si una de las dos opciones no está disponible por limitaciones de AWS Academy, debe implementarse la otra y justificar con evidencia técnica la restricción.

### 6. IAM y seguridad (obligatorio)
- Definir usuarios/roles con principio de mínimo privilegio.
- Evitar uso de credenciales root para operaciones diarias.
- Documentar permisos clave para EC2, S3 y RDS.

### 7. CloudWatch (obligatorio)
- Crear al menos 1 dashboard con métricas de EC2 y RDS.
- Configurar al menos 1 alarma (CPU alta en EC2 o almacenamiento/CPU en RDS).
- Mostrar evidencia de alarma configurada y su umbral.

### 8. AWS Cost Explorer o estimación equivalente (obligatorio)
- Presentar estimación de costo mensual de la solución.
- Identificar componentes de mayor costo.
- Proponer optimizaciones concretas (rightsizing EC2, almacenamiento S3 IA, horarios de apagado).

---

## Entregable obligatorio (Repositorio GitHub)

Cada equipo/estudiante deberá entregar un repositorio de GitHub con la siguiente estructura mínima:

```
/
├── README.md
├── arquitectura/
│   ├── diagrama.png (o .drawio/.pdf)
│   └── justificacion_arquitectura.md
├── wordpress/
│   ├── instalacion_configuracion.md
│   └── evidencia_publicacion_contenido.md
├── infraestructura/
│   └── scripts/ (opcional: Terraform, CloudFormation, CLI)
├── seguridad/
│   └── matriz_accesos.md
├── monitoreo/
│   ├── dashboard_metricas.png
│   └── alertas_configuradas.md
├── costos/
│   ├── estimacion_costos.xlsx (o .csv/.md)
│   └── optimizacion_costos.md
├── aws/
│   ├── inventario_recursos_aws.md
│   └── evidencias_ec2_s3_rds_cloudwatch.md
└── evidencias/
    ├── capturas_servicios/
    └── pruebas_funcionamiento.md
```

### Contenido mínimo del README.md

El README debe incluir:
- Integrantes y roles.
- Problema planteado y alcance.
- Arquitectura propuesta (resumen + enlace al diagrama).
- Servicios cloud utilizados y por qué.
- Pasos para desplegar o reproducir.
- URL o evidencia de acceso al WordPress desplegado.
- Evidencias de funcionamiento.
- Estrategia de seguridad, monitoreo y costos.
- Evidencias específicas de AWS: VPC, EC2, S3, RDS, IAM y CloudWatch.
- Limitaciones conocidas y mejoras futuras.

---

## Indicaciones adicionales

- **Fecha límite de entrega:** hoy a las 11:59 p.m.
- El enlace del repositorio debe ser público o compartido con permisos de lectura para el docente.
- Se evaluará la trazabilidad del trabajo en commits (no subir todo en un solo commit final).
- Todo recurso desplegado debe estar identificado y documentado.
- Incluir evidencias propias (capturas y explicaciones técnicas), no solo imágenes de referencia.
- Entregar un informe en **PDF** con capturas de pantalla del despliegue y pruebas.
- En cada captura debe verse claramente el **nombre del estudiante** y la **hora del sistema**.
- El informe debe incluir evidencia de WordPress funcional: pantalla de instalación completada, panel de administración y al menos una entrada publicada.
- Si se usan plantillas de terceros, citar la fuente y explicar las adaptaciones.
- Al finalizar, agregar una sección de **lecciones aprendidas**.

---

## Uso de AWS Academy

Se permite y recomienda utilizar AWS Academy para desarrollar este caso.

**Sugerencias prácticas para AWS Academy:**
- Priorizar servicios elegibles dentro del laboratorio asignado.
- Verificar límites de presupuesto y cuotas del entorno antes de desplegar.
- Apagar/eliminar recursos no utilizados para evitar sobrecostos.
- Registrar en el README cualquier restricción del laboratorio que afecte el diseño.

**Checklist mínimo de entrega en AWS Academy:**
- Captura de VPC y subredes creadas.
- Captura de EC2 en ejecución (instancias y Security Groups).
- Captura de bucket S3 con configuración principal.
- Captura de RDS disponible y prueba de conexión desde EC2/app.
- Captura del sitio WordPress en ejecución y panel de administrador.
- Captura de dashboard y alarma en CloudWatch.
- Resumen de costos estimados y acciones de optimización.
- Todas las capturas deben mostrar nombre del estudiante y hora visible.

---

## Criterios de evaluación (Rúbrica sugerida)

| # | Criterio | Peso |
|---|----------|------|
| 1 | Diseño de arquitectura cloud | **15%** |
| 2 | Implementación técnica en AWS (EC2, S3, RDS, ELB y/o Auto Scaling; VPC opcional) | **25%** |
| 3 | Seguridad aplicada (IAM, redes, acceso mínimo) | **15%** |
| 4 | Alta disponibilidad y escalabilidad | **15%** |
| 5 | Monitoreo y alertamiento con CloudWatch | **10%** |
| 6 | Análisis y optimización de costos | **15%** |
| 7 | Calidad del repositorio, informe y documentación | **5%** |

---

## Evidencia de cierre esperada

- URL del repositorio GitHub.
- Video corto (3-7 min, opcional/recomendado) mostrando arquitectura y funcionamiento.
- Validación de que los servicios principales operan correctamente.

> **Nota para estudiantes:** No se califica solo "que funcione"; se califica la capacidad de argumentar decisiones de arquitectura, seguridad, disponibilidad y costo con evidencia técnica.
