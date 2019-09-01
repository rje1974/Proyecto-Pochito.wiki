### Descripción general

Swift Console es un programa de interfaz gráfica de usuario (GUI) que se ejecuta en su computadora y le permite comunicarse con Piksi® Multi. Muestra la posición y la información de estado y también le permite cambiar la configuración del receptor. Adjunto solo imagenes en Ubuntu porque es lo que tengo intalado en mí máquina.

### Descargar e instalar la consola Swift

#### Windows

![Opciones de descarga](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/opcionesdedescargaconsolaswift.png)

Descargue e instale el instalador de Swift Console para Windows desde: https://swiftnav.com/latest/swift-console y una vez completada la descarga, ejecute el instalador.

Después de que se inicie el instalador, puede elegir una ubicación para instalar. Por defecto, esta ubicación es:
```
$ C: \ Archivos de programa (x86) \ Swift Navigation \ Swift Console \.
```
Haga clic en Instalar. Cuando la instalación haya finalizado, haga clic en Cerrar. Después de la instalación, Swift Console se puede iniciar haciendo doble clic en el icono en el escritorio.

#### Mac OS

Descargue e instale el "OS X Console Installer" desde el siguiente enlace: https://swiftnav.com/latest/swift-console. Asegúrese de arrastrar la aplicación Swift Console a su carpeta de Aplicaciones. Más adelante, cuando intente ejecutar la consola, ejecútelo desde el ícono de Swift Console ubicado en su Carpeta de aplicaciones.

#### Linux

Descargue la última versión de los binarios en formato tar de Swift Console desde el siguiente enlace: https://swiftnav.com/latest/swift-console. Al 29/06/2019 que es cuando estoy escribiendo y realizando los procesos la versión era la 2.3.17 y la descargas con este comando:

```
$ wget https://www.swiftnav.com/resource-files/Swift%20Console/v2.3.17/Installer/swift_console_v2.3.17_linux.tar.gz
```
Es pesadita, son unos 179 mg comprimida, asi que buen momento para acomodar el mate. Extraiga el archivo tar en una ubicación donde tenga permisos de lectura y escritura, yo lo hice en el raiz mio con el comando:
```
$ tar xvfz swift_console_v2.3.17_linux.tar.gzcdswift_console_v2.3.17_linux
```
A continuación, deberá ajustar los permisos en el dispositivo serie para que se pueda acceder desde el espacio de usuario. Se incluye un  convenientes script con la consola, que agrega una regla udev para que todos los usuarios del grupo "plugdev" tengan acceso a los dispositivos Swift. Aquí están las instrucciones para usar el script para configurar su puerto serie.
```
$ cd swift_console_v2.3.17_linux
```
```
$ sudo ./configure_udev_rules.sh
```
Por último, cierre la sesión y vuelva a iniciarla como usuario para que el nuevo grupo "plugdev" de su usuario tenga efecto. Cuando su usuario tenga acceso de escritura al puerto serie, debería poder ejecutar la consola ejecutable desde el directorio.

```
$ cd swift_console_v2.3.17_linux
```
```
$ ./console
```


![HOE](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/funcionalaconsolaswift.png)

El binario proporcionado debería funcionar en la mayoría de las distribuciones de Linux de 64 bits y se ha probado en Ubuntu 14.04 LTS y Ubuntu 16.06. Si está ejecutando una distribución de Linux diferente, o si desea ejecutar la Consola Swift desde el origen, siga las instrucciones en el archivo readme.rst en el repositorio de las Herramientas Piksi de Swift: https://github.com/swift-nav/piksi_tools

A continuación continuamos con la [instalacion de los drivers USB A Serial](GPS/PiksiMulti/GPS_PiksiMulti_2_Instalando_Drivers_USBaSERIAL.md)
