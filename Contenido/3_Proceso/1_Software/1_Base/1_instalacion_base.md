Esta es una lista del software que vamos a instalar y esta ordenada en su uso.

## BalenaEtcher.

Lo pongo primero porque, si vamos a arrancar de cero tenemos que descargar y quemar la imagen de ubuntu para poder instalar la misma. Por esto siempre es muy IMPORTANTE tener una buena herramienta para quemar imágenes, ya sea en disco o en memorias sd.

Agregamos el repositorio:

    echo "deb https://deb.etcher.io stable etcher" | sudo tee /etc/apt/sources.list.d/balena-etcher.list

Agregamos la llave:

    sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 379CE192D401AB61

Actualizamos e instalamos:

    sudo apt-get update

    sudo apt-get install balena-etcher-electron

## ubuntu vrs 16.04. para la base

Si bien para el robot hay una imagen especifica, para la base no. Usted podria usar un Ubuntu virtualizado dentro de w10 o instalar ubuntu en su máquina. Hay varias formas de virtualizar, pero las mas efectivas son [la que recomienda ubuntu](https://www.genbeta.com/paso-a-paso/esta-forma-rapida-sencilla-crear-maquina-virtual-ubuntu-dentro-windows-10) o [la que recomienda microsoft](https://docs.microsoft.com/en-us/windows/wsl/install-win10). Si Usted prefiere instalar el SO directamente, le  recomendamos que descargue el torrent y la baje así, pues personalmente me da más garantías de que no este corrupta, cosa que me ha pasado varias veces y entrar en un loop de quemado de imágenes equivocadas, es tremendamente desgastante. Balena hace el chequeo del hash así que estaríamos "seguros" y no deberia omitir ese paso.

## Terminator.

ROS y Terminator van de la mano. Vamos a correr muchas ventanas de terminal a la vez y el terminal básico de ubuntu no es lo mismo que Terminator.

    sudo apt install terminator

## Atom.

Lo poco que sé, lo aprendí en el.

    sudo add-apt-repository ppa:webupd8team/atom

    sudo apt-get update

    sudo apt-get install atom

## VisualCode.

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

Una vez terminado y para ver que tenemos todo OK, vamos a hacer una prueba básica haciendo que parpadee un led. Esto esta pendiente de documentar pero tengo algunas capturas de pantallas que están un poco sucias.

### Observaciones.

No fue nada sencilla la instalación. La mayoría de la información y ajuste lo saque de esta pagina. <https://baheyeldin.com/linux/how-to-install-arduino-ide-and-teensy-on-ubuntu-1604.html>

### platformIO.

Lo vamos a usar para flashear la teensy. Lo podemos hacer desde una laptop o desde la RPi; pero después si o si lo vamos a hacer desde la rpi pues de otra formar seria muy complicado. Por mi experiencia (7/11/2020) cada dos por tres me descajeta el control del potenciómetro de la dirección y tengo que volver a recalibrar. Ese proceso se hace flaseando nuevos parámetros a la teensy y es por esto que es inevitable tener la versión de la RPI, aunque la de la laptop se podría obviar. En el documento original, esto me había quedado mal redactado y debido a la continua necesidad de volver sobre mis errores me di cuenta que lo había documentado mal, principalmente por recostarme en el trabajo de Matt. Esos facilísimo siempre se pagan, así que esta parte es una guia sobre guía de rescate.

A PlatformIO lo instalamos así:

    pip install -U platformio

El archivo de configuracion esta en la RPi en el directorio

    /home/ubuntu/firmware/platformio.ini

y acá podemos ver el que [Matt tiene en el video](https://www.youtube.com/watch?v=kuduS0S3wO0&list=PL1VB67GrqH6z1e1VLwqItZaQCz_Hu5Ccb&index=6)

![alt text][logo]

[logo]: http://i.imgur.com/ZsqOdzP.png "Captura video Matt configuracion platformio.ini"

Entonces..

    $ cd /home/ubuntu/firmware/
    $ sudo nano platformio.ini

y pegamos esto..

    [env:teensy31]
    platform = teensy
    board = teensy31
    framework = arduino
    upload_port = /dev/tractorbase

y queda así..

![Configuración platformio.ini](http://i.imgur.com/rIjIWnJ.png "Configuración platformio.ini")


Para subir el programa main.cpp necesitamos que este en:

    ~/firmware/src/



y despues ejecutamos:

    ~/firmware$ pio run --target upload

pero me apareció este error

![Error pio run](http://i.imgur.com/BHpFgoD.png "Error pio run")

Despues de una busqueda en https://platformio.org/lib/search?query=header:ros.h llegue a esta solucion (creo)

    $ pio lib install "frankjoshua/Rosserial Arduino Library@^0.7.9"

![Solución error pio run 1](http://i.imgur.com/s6cV7NQ.png
 "Solución error pio run 1")

y nuevamente..


     ~/firmware$ pio run --target upload

y ahora si obtenemos este resultado....

![Salida pio run --target upload 1](http://i.imgur.com/SfjvNX4.png "Salida pio run --target upload  1")

![Salida pio run --target upload 2](http://i.imgur.com/ulqRWoy.png "Salida pio run --target upload 2")

![Salida pio run --target upload 3](http://i.imgur.com/ndkWmBE.png "Salida pio run --target upload 3")


## zerotier

    curl -s https://install.zerotier.com | sudo bash

Agregamos nuestra base a la red.

    sudo zerotier-cli join 3efa5cb78aba755f

## Adicionales

Algunas herramientas utiles.

### Realpath
Es una gran herramienta para la cli. La usamos para sacar la ubicacion de los archivos, muchas veces hay algun "espacio" en el nombre del directorio o un ascento.

    sudo apt-get install realpath

### Locate
Para buscar archivos en la consola. El segundo comando es para contruir la base de datos que en el caso de que no la construye.

    sudo apt-get install locate

    sudo updatedb

rqt_graph pide las siguiente libreria de python

    pip install pydot

    pip install lz4

    pip install lz4


## Tiempo
La info la saque de aca.. https://vitux.com/how-to-install-ntp-server-and-client-on-ubuntu/
La idea es que vamos a istalar un servidor de ntp y chronie. Porque..? Porque la rpi o las rpis en el sistema no tiene rtc y eso arma despelotes, encima ellas posiblemente no esten conectadas a la red asi que eso hace que todo sea mas complicado.

entonces..

    sudo apt install ntp sntp
