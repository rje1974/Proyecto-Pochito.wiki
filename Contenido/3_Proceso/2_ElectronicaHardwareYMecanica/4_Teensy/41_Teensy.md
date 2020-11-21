La teensy es re BRIOSA. Fue lo que mas problemas nos dio, pero tambien es donde sucede la mayoria de la configuracion. Aca voy a ir tirando muchas de las configuracion y los scripts que trabajamos asi lo organizo duespues.

### Flasheado de la teesy
El mismo tiene dos etapas. La incial y la montada. En la inicial lo hacemos desde nuestra CPU y con el programa de arduino y el plugin de teensy para este; pero cuando ya esta montada en el tractor lo podemos hacer por medio de la RPI y para esto fue que instalamos el platformio en ella.

```
ssh ubuntu@tractor
```
Caemos al directorio **home** de la RPI y hacemos un **ls** para ver que tenemos ahí..
```
ls
```
Nos debería arrojar algo parecido a esto..
```
Descargas  Documentos  Escritorio  Im??genes  M??sica  Plantillas  P??blico  V??deos  catkin_ws  firmware  joy_setup  main.cpp  software_install.txt
```
para poder ejecutar correctamente el platformio, necesitamos esta en el directorio **firmware**..
```
cd firmware
```
Estando en el lo ejecutamos con permisos adiministrador..
```
sudo platformio run --target upload
```
el proceso nos deberia ir tirando en la cosola algo parecido a los siguiente:
```
/usr/local/lib/python2.7/dist-packages/requests/__init__.py:83: RequestsDependencyWarning: Old version of cryptography ([1, 2, 3]) may cause slowdown.
  warnings.warn(warning, RequestsDependencyWarning)
Processing teensy31 (platform: teensy; board: teensy31; framework: arduino)
---------------------------------------------------------------------------------------------------------------------------------------------------------
/usr/local/lib/python2.7/dist-packages/requests/__init__.py:83: RequestsDependencyWarning: Old version of cryptography ([1, 2, 3]) may cause slowdown.
  warnings.warn(warning, RequestsDependencyWarning)
Verbose mode can be enabled via `-v, --verbose` option
CONFIGURATION: https://docs.platformio.org/page/boards/teensy/teensy31.html
PLATFORM: Teensy 4.4.0 > Teensy 3.1 / 3.2
HARDWARE: MK20DX256 72MHz, 64KB RAM, 256KB Flash
DEBUG: Current (jlink) External (jlink)
PACKAGES: framework-arduinoteensy 1.147.0 (1.47), tool-teensy 1.21.1, toolchain-gccarmnoneeabi 1.50401.0 (5.4.1)
LDF: Library Dependency Finder -> http://bit.ly/configure-pio-ldf
LDF Modes: Finder ~ chain, Compatibility ~ soft
Found 90 compatible libraries
Scanning dependencies...
Dependency Graph
|-- <TimerOne>
|-- <ros_lib>
|   |-- <Ethernet>
|   |   |-- <SPI> 1.0
|   |-- <SPI> 1.0
Compiling .pio/build/teensy31/src/main.cpp.o
Linking .pio/build/teensy31/firmware.elf
Building .pio/build/teensy31/firmware.hex
Checking size .pio/build/teensy31/firmware.elf
Memory Usage -> http://bit.ly/pio-memory-usage
DATA:    [=         ]  10.6% (used 6944 bytes from 65536 bytes)
PROGRAM: [==        ]  20.4% (used 53516 bytes from 262144 bytes)
Configuring upload protocol...
AVAILABLE: jlink, teensy-cli, teensy-gui
CURRENT: upload_protocol = teensy-cli
Rebooting...
Uploading .pio/build/teensy31/firmware.hex
Teensy Loader, Command Line, Version 2.1
Read ".pio/build/teensy31/firmware.hex": 53528 bytes, 20.4% usage
Soft reboot performed
Waiting for Teensy device...
 (hint: press the reset button)
Found HalfKay Bootloader
Read ".pio/build/teensy31/firmware.hex": 53528 bytes, 20.4% usage
Programming.....................................................
Booting
============================================================= [SUCCESS] Took 17.77 seconds =============================================================

*********************************************************************************************************************************************************
There is a new version 4.0.2 of PlatformIO available.
Please upgrade it via `platformio upgrade` or `pip install -U platformio` command.
Changes: https://docs.platformio.org/en/latest/history.html
*********************************************************************************************************************************************************
```

.. y ya está..


La vida no es tan sencilla como arriba y esto es lo que me paso..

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
y esto  no estoy seguro

http://i.imgur.com/nQa0Wcd.png

pio lib install "openagriculturefoundation/rosserial_arduino"


![Solución error pio run 1](http://i.imgur.com/s6cV7NQ.png
 "Solución error pio run 1")

y nuevamente..


     ~/firmware$ pio run --target upload

y ahora si obtenemos este resultado....

![Salida pio run --target upload 1](http://i.imgur.com/SfjvNX4.png "Salida pio run --target upload  1")

![Salida pio run --target upload 2](http://i.imgur.com/ulqRWoy.png "Salida pio run --target upload 2")

![Salida pio run --target upload 3](http://i.imgur.com/ndkWmBE.png "Salida pio run --target upload 3")

Tambien use el trabajo de Al Jones https://docs.google.com/document/d/1POPZjOQ3dYgu_R2K8GN43gm_dJkSjhZGP-b0CjYPG9E/edit?usp=sharing



Estas son los archivos de código que voy a usar para testear la teensy.

https://drive.google.com/file/d/1EPrnRT3vahgVneoRXLqzgWBfLprlfJft/view?usp=sharing
