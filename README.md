# Práctica 2 - Docker

## Descripción

En esta práctica trabajaremos con Docker para implementar una arquitectura basada en contenedores.

Utilizaremos Vagrant para levantar una máquina virtual Ubuntu y Docker Compose para ejecutar dos contenedores:

- **Apache + PHP 7.4:** servidor web.
- **MySQL:** servidor de base de datos.

También trabajaremos con volúmenes para compartir y persistir los archivos de la aplicación.

## Requisitos

- Git
- VirtualBox o VMware
- Vagrant
- Máquina virtual Ubuntu configurada en la práctica anterior.

## Ejecución

### 1. Actualizar el repositorio

```bash
cd UTN-DevOps/utn-devops
git pull
git checkout unidad-2-docker
```

### 2. Iniciar la máquina virtual

```bash
vagrant up --provision
vagrant ssh
```

### 3. Iniciar los contenedores Docker

Ingresar al directorio de Docker:

```bash
cd /vagrant/docker/
```

Ejecutar los contenedores:

```bash
sudo docker-compose up -d
```

Verificar que estén funcionando:

```bash
sudo docker ps
```

### 4. Configurar la aplicación

Ingresar al contenedor Apache:

```bash
sudo docker exec -it apache2_php /bin/bash
```

Ejecutar:

```bash
cd /var/www/html/myapp
composer install --no-scripts --prefer-dist
chmod -R 777 storage bootstrap/cache
```

Salir del contenedor:

```bash
exit
```

### 5. Configurar la base de datos

Ingresar al contenedor MySQL:

```bash
sudo docker exec -it mysql /bin/bash
```

Ejecutar el script SQL:

```bash
mysql -uroot -proot devops_app < /tmp/script.sql
```

Salir del contenedor:

```bash
exit
```

### 6. Acceder a la aplicación

Abrir el navegador e ingresar a:

http://127.0.0.1:8081/

## Comandos útiles

**Detener los contenedores:**

```bash
sudo docker-compose down
```

**Volver a iniciar los contenedores:**

```bash
sudo docker-compose up -d
```

**Ver los contenedores activos:**

```bash
sudo docker ps
```

**Apagar la máquina virtual:**

```bash
exit
vagrant halt
```

## Objetivos de la práctica

- Instalar y utilizar Docker.
- Crear y ejecutar contenedores.
- Trabajar con Docker Compose.
- Configurar servicios Apache, PHP y MySQL.
- Utilizar volúmenes para compartir información entre el host y los contenedores.