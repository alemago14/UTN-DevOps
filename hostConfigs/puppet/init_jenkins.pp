#

class jenkins {

    # Crear directorio para las claves
    file { '/etc/apt/keyrings':
        ensure => directory,
    }

    # Descargar clave oficial de Jenkins
    exec { 'install_jenkins_key':
        command => '/usr/bin/wget -O /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key',
        creates => '/etc/apt/keyrings/jenkins-keyring.asc',
        require => File['/etc/apt/keyrings'],
    }

    # Configurar repositorio Jenkins LTS
    file { '/etc/apt/sources.list.d/jenkins.list':
        ensure  => file,
        content => "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/\n",
        require => Exec['install_jenkins_key'],
    }

    # Actualizar repositorios
    exec { 'apt-get update':
        command     => '/usr/bin/apt-get update',
        refreshonly => true,
        subscribe   => File['/etc/apt/sources.list.d/jenkins.list'],
    }

    # Instalar dependencias y Jenkins
    $enhancers = [ 'fontconfig', 'openjdk-21-jre', 'jenkins' ]

    package { $enhancers:
        ensure  => installed,
        require => Exec['apt-get update'],
    }

    # Cambiar puerto Jenkins
    exec { 'replace_jenkins_port':
        command => "/bin/sed -i -- 's/JENKINS_PORT=8080/JENKINS_PORT=8082/g' /lib/systemd/system/jenkins.service",
        onlyif  => "/bin/grep -q 'JENKINS_PORT=8080' /lib/systemd/system/jenkins.service",
        require => Package['jenkins'],
    }

    # Recargar systemd
    exec { 'reload-systemctl':
        command => '/bin/systemctl daemon-reload',
        refreshonly => true,
        subscribe => Exec['replace_jenkins_port'],
    }

    # Iniciar Jenkins
    service { 'jenkins':
        ensure  => running,
        enable  => true,
        require => Package['jenkins'],
    }
}

