# UTN-DevOps

# Práctica 3 – Instalación de Jenkins mediante Puppet

## Objetivo

El objetivo de esta práctica es introducir los conceptos básicos de **gestión de configuración y aprovisionamiento de infraestructura mediante Puppet**, utilizando Jenkins como aplicación de ejemplo.

A través de la definición de manifiestos (`.pp`), se busca automatizar la instalación, configuración y administración de las dependencias y servicios necesarios para ejecutar Jenkins, declarando el estado deseado del entorno y permitiendo que Puppet aplique los cambios correspondientes.

La práctica utiliza una máquina virtual Ubuntu administrada mediante Vagrant, donde se implementan Puppet Master y Puppet Agent en el mismo entorno para comprender su funcionamiento y el mecanismo de comunicación entre ambos.

## Tecnologías utilizadas

- **Vagrant:** administración y ejecución del entorno virtual.
- **Ubuntu 22.04:** sistema operativo de la máquina virtual.
- **Puppet:** automatización del aprovisionamiento y gestión de configuración.
- **Jenkins:** herramienta de automatización de integración continua y despliegue (CI/CD).

## Actividades realizadas

- Preparación y puesta en marcha del entorno virtual con Vagrant.
- Instalación y configuración de Puppet Master y Puppet Agent.
- Establecimiento de la comunicación y validación de certificados entre Master y Agent.
- Análisis de la estructura de módulos y manifiestos de Puppet.
- Creación y ejecución de directivas para instalar y configurar Jenkins.
- Configuración del servicio Jenkins para utilizar el puerto `8082`.
- Verificación del funcionamiento de Jenkins desde su interfaz web.

## Resultado esperado

Obtener una instancia funcional de Jenkins instalada y configurada automáticamente mediante Puppet, comprendiendo cómo utilizar manifiestos para declarar el estado deseado de un entorno y automatizar la administración de sus componentes.

**Alcance:** esta práctica contempla la instalación inicial de Jenkins y sus complementos sugeridos. No incluye la configuración de pipelines ni la ejecución de Jobs, ya que esos contenidos corresponden a etapas posteriores del curso.
