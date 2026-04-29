#!/bin/bash
echo "Instalando NVM y Node.js..."
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"

nvm install --lts
nvm use --lts

node -v
npm -v


echo "Instalando LAMP..."
apt install -y apache2 mysql-server php libapache2-mod-php php-mysql

systemctl enable apache2
systemctl start apache2

systemctl enable mysql
systemctl start mysql
echo "LAMP instalado correctamente"


echo "Generando historial..."
{
    echo "HISTORIAL DE INSTALACIÓN"
    echo "Fecha: $(date)"
    echo "Node instalado: $(node -v)"
    echo "NPM instalado: $(npm -v)"
} >> ~/log.txt

echo "Instalación terminada. Revisa ~/log.txt"