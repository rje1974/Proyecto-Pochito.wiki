### Descripción general
Se requiere una interfaz serial RS-232 para programar las radios FreeWave utilizadas en el Kit de Evaluación Piksi® Multi y este también se puede usar para recibir y enviar datos al receptor GNSS de Piksi. Si su PC no tiene dicha interfaz, use el adaptador USB a Serial incluido en el kit. Utilice las instrucciones a continuación para instalar el controlador de dispositivo adecuado para su sistema operativo.

#### Windows
Descargue (http://www.ftdichip.com/Drivers/VCP.htm) e instale los controladores VCP de FTDI para comunicarse con el Kit de Evaluación Piksi® Multi utilizando el cable USB a Serial proporcionado.

#### Mac OS
Para Mac OS v10.12 Sierra o posterior, no es necesario instalar el controlador FTDI. Para Mac OS v10.11 El Capitan o anterior, siga las siguientes instrucciones:

Instale la versión 2.2.18 del controlador VCP de FTDI.

Notas:
* Hay dos controladores disponibles: VCP y D2XX. Sólo necesitas el controlador VCP. IMPORTANTE: No instale el controlador D2XX.
* Piksi requiere la versión 2.2.18 del controlador FTDI, no la versión 2.3.
* Cuando ejecute el instalador, elija la opción para OS X versiones 10.4—10.7 (no 10.3).
* Si [Gatekeeper](https://en.wikipedia.org/wiki/Gatekeeper_(macOS) muestra una advertencia de "desarrollador no identificado" e impide que se instale el controlador, es posible que deba abrir el archivo .dmg del controlador como se explica [aquí](https://support.apple.com/kb/PH14369?locale=en_US).

Después de instalar el controlador VCP FTDI, debe descargar el controlador Apple y cargar el controlador FTDI ejecutando los siguientes comandos desde la aplicación Terminal:
```
$ sudo kextunload /System/Library/Extensions/IOUSBFamily.kext/Contents/PlugIns/AppleUSBFTDI.kext
```
```
$ sudo kextload /System/Library/Extensions/FTDIUSBSerialDriver.kext
```

Después de descargar el controlador de Apple, es posible que aparezca uno de los mensajes a continuación en la ventana de comandos.
```
(kernel) Kext com.apple.driver.AppleUSBFTDI not found for unload request.
Failed to unload com.apple.driver.AppleUSBFTDI (libkern/kext) not found.
```
o
```
Can't open CFBundle for /System/Library/Extensions/IOUSBFamily.kext/Contents/PlugIns/AppleUSBFTDI.kext
```
Ignore esos mensajes y cargue el controlador FTDI, "Swift Console" seguirá funcionando como debería.

#### Linux

Las versiones recientes de Linux (kernel> 3.0) tienen soporte de kernel nativo incorporado para los dispositivos FTDI y no requieren los controladores anteriores.

A continuación no dedicaremos a [resolver la alimentación](GPS/PiksiMulti/GPS_PiksiMulti_3_Alimentando_PiksiMulti.md) de la Piksi Multi.
