#### Configuración básica de la radio FreeWave

##### Visión general

Swift Navigation distribuye radios FreeWave 900 MHz o 2.4 GHz para su uso durante la evaluación de nuestros receptores GNSS. Esos radios deben configurarse correctamente antes de usarlos en un sistema. Este artículo describe los pasos de configuración para radios RTK base (transmisor) y RTK cliente (receptor).

Las radios se pueden configurar mediante un simple programa de terminal en serie o FreeWave Tool Suite. Este artículo utiliza el programa de terminal. Para obtener más información sobre Tool Suite, vaya al sitio de FreeWave.

La programación de radio de 900 MHz y 2.4 GHz es idéntica. En los ejemplos siguientes se utilizan radios de 900 MHz.

##### Programa terminal

Swift, recomienda CoolTerm como un programa de terminal gratuito. Se puede descargar desde [aquí](http://freeware.the-meiers.org/#CoolTerm) y está disponible para Windows y OSX; pero siempre esta [Putty](https://www.putty.org/). Para Linux, usamos GtkTerm que puede instalarse en Ubuntu a través de apt.


```
$ sudo apt-get install gtkterm
```
También se pueden utilizar otros programas terminales.

##### Configuración de hardware de radio

Para la configuración, las radios deben conectarse a su computadora a través del puerto RS-232 con un cable RS-232 directo. Si no hay un puerto RS-232 en su computadora, use un adaptador USB a RS-232. Las radios de banda libre (liberadas) requieren una fuente de alimentación de 6 a 30 V CC. Use el adaptador de corriente de pared incluido con las radios, o una batería de 12 V, para encender la radio durante la configuración.

Fig 1. Radio de 900 MHz en modo de programación.

##### Entrando en el modo de programación de radio

Siga estos pasos para configurar la radio en el modo de programación:
1. Conecte la antena a la placa de radio. La radio nunca debe encenderse sin la antena conectada.
2. Conecte el puerto RS-232 de la radio a la PC, use un adaptador USB a RS-232 si es necesario.
3. Enciende la radio.
4. Abra el programa del terminal y configure los parámetros del puerto a 19200 bps, 8 bits, sin paridad, 1 bit de parada, sin control de flujo.
  1. En CoolTerm, haga clic en el botón Opciones, establezca los parámetros y luego haga clic en el botón Conectar.
  2. En GtkTerm, haga clic en Configuración -> Puerto (Shift + Ctrl + s)
5. Presione el botón de programación de la radio ubicado junto a la entrada de alimentación en la placa de la radio (vea la Fig. 1). Los tres LED en la placa deben mostrar un color verde continuo y se le presentará el siguiente menú en la pantalla del terminal:

Fig 2. Pantalla de programación de radio de 900 MHz en CoolTerm

GtkTerm_Freewave_main_menu.png

Fig 3. Pantalla de programación de radio de 900 MHz en GtkTerm

##### Radio de programación para la estación base RTK

Siga estos pasos para programar la radio como un transmisor de las correcciones de la estación base RTK. Esta radio funcionará como un maestro punto a multipunto. Podrá transmitir correcciones a múltiples rovers simultáneamente:
1. Ingrese al modo de programación de radio como se describe en la sección anterior del Modo de programación de radio.
2. Presione 0 (Configurar modo de operación)
  1. Presione 2 (Point to MultiPoint Master)
  2. Pulsa Esc para volver al menú principal.
3. Presione 1 (Establecer velocidad de transmisión)
  1. Presione 1 (115,200)
  2. Pulsa Esc para volver al menú principal.
4. Presione 5 (Editar Parámetros MultiPoint)
  1. Presione 0 (Número de Repetidores)
    * Presione 0.
  2. Presione 1 (Repetición del paquete maestro)
    * Presione 0.
  3. Presione 2 (Max Slave Reintentar)
    * Presione 0
  4. Presione 6 (ID de red)
    * Ingrese el valor de ID de red deseado en el rango de 0 a 4095 excepto 255 y presione Entrar (el valor 255 habilitará Call Book en lugar de Network ID). Se recomienda utilizar los últimos tres o cuatro dígitos (cuando sean inferiores a 4095) del Número de Radio de la estación base como la ID de la red.
  5. Pulsa Esc para volver al menú principal.
  6. OPCIONAL. Opcionalmente, para cambiar la salida de potencia de la radio, presione 3 (Editar características de transmisión de radio)
    * Presione 5 (RF Xmit Power)
        * En la radio de 900 MHz, ingrese el nivel de potencia deseado en el rango de 0 a 10 (0 = 5 mW, 3 = 80 mW, 5 = 230 mW, 7 = 480 mW, 10 = 1W)
        * En la radio de 2.4 GHz ingrese el nivel de potencia deseado en dBm (20 dBm = 0.1W, 27 dBm = 0.5 W)
    * Pulsa Esc para volver al menú principal.
  7. Presione Esc para salir de la configuración.
  8. Apague la radio. Los ajustes se guardan en la memoria no volátil de la radio. La radio está lista para la operación RTK.

###### Programación de Radio para RTK Rover

Siga estos pasos para programar la radio como un receptor de correcciones RTK. Esta radio funcionará como un esclavo punto a multipunto. No podrá transmitir ningún dato. Solo recibelo. Use la misma configuración de radio para todas las radios móviles en el sistema con múltiples móviles.
1. Ingrese al modo de programación de radio como se describe en la sección anterior del Modo de programación de radio.
2. Presione 0 (Configurar modo de operación)
  * Presione 3 (apuntar a MultiPoint Slave)
  * Pulsa Esc para volver al menú principal.
3. Presione 1 (Establecer velocidad de transmisión)
  * Presione 1 (115,200).
  * Pulsa Esc para volver al menú principal.
4. Presione 5 (Editar Parámetros MultiPoint)
  * Presione 0 (Número de Repetidores)
    * Presione 0
  * Presione 1 (Repetición del paquete maestro)
    * Presione 0
  * Presione 2 (Max Slave Reintentar)
    * Presione 0 (Nota: si se requiere la transmisión desde el móvil a la base, configure Max Slave Reintentar a 1)
  * Presione 3 (Reintentar Probabilidades)
    * Presione 0
  * Presione 6 (ID de red)
  * Ingrese el mismo valor de ID de red según lo establecido en el radio de la estación base RTK arriba y presione <Entrar>
  * Pulsa Esc para volver al menú principal.
5. Presione Esc para salir de la configuración.
6. Apague la radio. Los ajustes se guardan en la memoria no volátil de la radio. La radio está lista para la operación RTK.

###### Indicadores LED

Si la radio se ha configurado correctamente, los LED deberían iluminarse como se muestra en la tabla a continuación.

##### Información Adicional

Para obtener información adicional sobre el funcionamiento y la programación de la radio, lea el Manual del usuario y la Guía de referencia disponibles en el sitio de FreeWave (el sitio de FreeWave deberá registrarse para descargar el documento):
* MM2 (900 MHz)      [Link Descarga](https://support.freewave.com/knowledge-base/mm2-t-mm2-lv-t-mm2-mr-user-manual/)
* GXM (2.4 GHz)      [Link Descarga](https://support.freewave.com/knowledge-base/gxm-user-manual/)

###### Solución de problemas

Para que las radios se comuniquen con otras radios en la misma red, las siguientes cinco configuraciones deben coincidir en todas las radios: Id. De red, Clave de frecuencia, Velocidad de datos de RF, Tamaño mínimo de paquete, Tamaño máximo de paquete. Si alguna de esas configuraciones no coincide, las radios no se enlazarán.

En el caso de problemas de enlace de radio, se recomienda configurar primero las radios a la configuración predeterminada y luego ajustar solo la configuración en las instrucciones anteriores. Use el programa [FreeWave Tool Suite](https://www.freewave.com/resource-center/tool-suite/) para configurar la radio a la configuración predeterminada. Las instrucciones se encuentran en la página 10 del manual de Tool Suite.

Para aumentar el aislamiento entre varias redes en la misma vecindad, use diferentes Claves de frecuencia y Tamaños de paquetes mínimo / máximo en cada red.
