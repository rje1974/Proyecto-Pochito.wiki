Esta es una lista del software que vamos a instalar y esta ordenada en su uso.

### BalenaEtcher.

Lo pongo primero porque, si vamos a arrancar de cero tenemos que descargar y quemar la imagen de ubuntu para poder instalar la misma. Por esto siempre es muy IMPORTANTE tener una buena herramienta para quemar imágenes, ya sea en disco o en memorias sd.

Agregamos el repositorio:

    echo "deb https://deb.etcher.io stable etcher" | sudo tee /etc/apt/sources.list.d/balena-etcher.list

Agregamos la llave:

    sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 379CE192D401AB61

Actualizamos e instalamos:

    sudo apt-get update

    sudo apt-get install balena-etcher-electron

### ubuntu vrs 16.04.

La descargue desde la pagina y en formato torrent. Personalmente me da mas garantías de que no este corrupta y entrar en un loop de quemado de imágenes equivocadas. Balena hace el chequeo del hash así que estaríamos "seguros".

### Terminator.

Como vamos a correr muchas ventanas de terminal a la vez, el terminal básico de ubuntu no nos va a andar. Es por esto que instalamos Terminator.

    sudo apt install terminator

### Atom.

Lo poco que sé, lo aprendí en el.

    sudo add-apt-repository ppa:webupd8team/atom

    sudo apt-get update

    sudo apt-get install atom

### VisualCode.

Es muy similar a atom pero la diferencia principal es que tiene un plugin para ROS.

    curl https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg

    sudo install -o root -g root -m 644 packages.microsoft.gpg /usr/share/keyrings/

    sudo sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/vscode stable main" > /etc/apt/sources.list.d/vscode.list'

    sudo apt-get install apt-transport-https

    sudo apt-get update

    sudo apt-get install code # or code-insiders

Despues debemos instalar las siguiente extenciones con el objeto de tenes una vida mas sencilla.

ROS plugin y ROS Bag.

## Arduino.

La instalación consta de dos partes: el IDE de Arduino y el plugin para manejar la teensy. Me resulto complicada.

### Arduino IDE.

Instalamos los paquetes necesarios para que la instalación se desarrolle de forma correcta.

    sudo aptitude install gcc gcc-avr avrdude avr-libc default-jre libjna-java librxtx-java

Descargamos la version que nos corresponde del IDE de arduino. Por como esta planteada la descarga de la pagina es muy posible que nos guarde la misma en la carpeta de descargas. Lo ideal es ponerla en nuestra carpeta. En mi caso termine descargando la vrs arduino-1.8.9-linux64.tar.xz

    https://www.arduino.cc/en/Main/Software

Una vez terminada la descarga movemos el archivo de descargas a nuestra carpeta y lo descomprimimos.

    tar -xJvf arduino-1.8.9-linux64.tar.xz

    mv arduino-1.8.9/ arduino

    cd arduino

    sudo ./install.sh

### teensy plugin.

    wget https://www.pjrc.com/teensy/td_147/TeensyduinoInstall.linux64

    wget https://www.pjrc.com/teensy/49-teensy.rules

    sudo cp 49-teensy.rules /etc/udev/rules.d/

    chmod +x TeensyduinoInstall.linux64

    ./TeensyduinoInstall.linux64

### Prueba.

Una vez terminado y para ver que tenemos todo OK, vamos a hacer una prueba básica haciendo que parpadee un led. Esto esta pendiente de documentar pero tengo algunas capturas de pantallas que estan un poco sucias.

### Observaciones.

No fue nada sencilla la instalacion. La mayoria de la informacion y ajuste lo saque de esta pagina. <https://baheyeldin.com/linux/how-to-install-arduino-ide-and-teensy-on-ubuntu-1604.html>

### platformIO.

Para subir un programa a la teensy desde la RPi usamos PlatformIO y lo instalamos así:

    pip install -U platformio

El archivo de configuracion esta en la RPi en el directorio

    ~/firmware/platform.io

Para subir el programa este necesita esta en:

    ~/firmware/src/main.cpp

y despues ejecutamos:

    ~/firmware$ sudo platformio run --target upload

## zerotier

    curl -s https://install.zerotier.com | sudo bash

Agregamos nuestra base a la red.

    sudo zerotier-cli join 3efa5cb78aba755f

## Adicionales

Algunas herramientas utiles.

    sudo apt-get install realpath

    sudo apt-get install locate

rqt_graph pide las siguiente libreria de python

    pip install pydot

    pip install lz4

    pip install lz4
