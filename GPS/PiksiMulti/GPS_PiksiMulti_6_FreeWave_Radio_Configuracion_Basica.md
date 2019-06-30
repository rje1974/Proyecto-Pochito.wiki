#### Configuración básica de la radio FreeWave

##### Visión general

Swift Navigation distribuye radios FreeWave 900 MHz o 2.4 GHz para su uso durante la evaluación de nuestros receptores GNSS. Esos radios deben configurarse correctamente antes de usarlos en un sistema. Este artículo describe los pasos de configuración para radios RTK base (transmisor) y RTK cliente (receptor).

Las radios se pueden configurar mediante un simple programa de terminal en serie o FreeWave Tool Suite. Este artículo utiliza el programa de terminal. Para obtener más información sobre Tool Suite, vaya al sitio de FreeWave.

La programación de radio de 900 MHz y 2.4 GHz es idéntica. En los ejemplos siguientes se utilizan radios de 900 MHz.

##### Programa terminal

En Swift, recomendamos CoolTerm como un programa de terminal gratuito. Se puede descargar desde aquí y está disponible para Windows y OSX. Para Linux, usamos GtkTerm que puede instalarse en Ubuntu a través de apt.


```
$ sudo apt-get install gtkterm
```
También se pueden utilizar otros programas terminales.

Configuración de hardware de radio

Para la configuración, las radios deben conectarse a su computadora a través del puerto RS-232 con un cable RS-232 directo. Si no hay un puerto RS-232 en su computadora, use un adaptador USB a RS-232. Las radios de onda libre requieren una fuente de alimentación de 6 a 30 V CC. Use el adaptador de corriente de pared incluido con las radios, o una batería de 12 V, para encender la radio durante la configuración.

Fig 1. Radio de 900 MHz en modo de programación.
Entrando en el modo de programación de radio

Siga estos pasos para configurar la radio en el modo de programación.

    Conecte la antena a la placa de radio. La radio nunca debe encenderse sin la antena conectada.
    Conecte el puerto RS-232 de la radio a la PC, use un adaptador USB a RS-232 si es necesario
    Enciende la radio
    Abra el programa del terminal y configure los parámetros del puerto a 19200 bps, 8 bits, sin paridad, 1 bit de parada, sin control de flujo.

    En CoolTerm, haga clic en el botón Opciones, establezca los parámetros y luego haga clic en el botón Conectar.
    En GtkTerm, haga clic en Configuración -> Puerto (Shift + Ctrl + s)

    Presione el botón de programación de la radio ubicado junto a la entrada de alimentación en la placa de la radio (vea la Fig. 1). Los tres LED en la placa deben mostrar un color verde continuo y se le presentará el siguiente menú en la pantalla del terminal:

Fig 2. Pantalla de programación de radio de 900 MHz en CoolTerm

GtkTerm_Freewave_main_menu.png

Fig 3. Pantalla de programación de radio de 900 MHz en GtkTerm

Radio de programación para la estación base RTK

Siga estos pasos para programar la radio como un transmisor de las correcciones de la estación base RTK. Esta radio funcionará como un maestro punto a multipunto. Podrá transmitir correcciones a múltiples rovers simultáneamente.

    Ingrese al modo de programación de radio como se describe en la sección anterior del Modo de programación de radio.
    Presione 0 (Configurar modo de operación)

    Presione 2 (Point to MultiPoint Master)
    Pulsa Esc para volver al menú principal.

    Presione 1 (Establecer velocidad de transmisión)

    Presione 1 (115,200)
    Pulsa Esc para volver al menú principal.

    Presione 5 (Editar Parámetros MultiPoint)

    Presione 0 (Número de Repetidores)

    Presione 0

    Presione 1 (Repetición del paquete maestro)

    Presione 0

    Presione 2 (Max Slave Reintentar)

    Presione 0

    Presione 6 (ID de red)

    Ingrese el valor de ID de red deseado en el rango de 0 a 4095 excepto 255 y presione Entrar (el valor 255 habilitará Call Book en lugar de Network ID). Se recomienda utilizar los últimos tres o cuatro dígitos (cuando sean inferiores a 4095) del Número de Radio de la estación base como la ID de la red.

    Pulsa Esc para volver al menú principal.

    Opcionalmente, para cambiar la salida de potencia de la radio, presione 3 (Editar características de transmisión de radio)

    Presione 5 (RF Xmit Power)

    En la radio de 900 MHz, ingrese el nivel de potencia deseado en el rango de 0 a 10 (0 = 5 mW, 3 = 80 mW, 5 = 230 mW, 7 = 480 mW, 10 = 1W)
    En la radio de 2.4 GHz ingrese el nivel de potencia deseado en dBm (20 dBm = 0.1W, 27 dBm = 0.5 W)

    Pulsa Esc para volver al menú principal.

    Presione Esc para salir de la configuración
    Apague la radio. Los ajustes se guardan en la memoria no volátil de la radio. La radio está lista para la operación RTK.

Programación de Radio para RTK Rover

Siga estos pasos para programar la radio como un receptor de correcciones RTK. Esta radio funcionará como un esclavo punto a multipunto. No podrá transmitir ningún dato. Solo recibelo. Use la misma configuración de radio para todas las radios móviles en el sistema con múltiples móviles.

    Ingrese al modo de programación de radio como se describe en la sección anterior del Modo de programación de radio.
    Presione 0 (Configurar modo de operación)

    Presione 3 (apuntar a MultiPoint Slave)
    Pulsa Esc para volver al menú principal.

    Presione 1 (Establecer velocidad de transmisión)

    Presione 1 (115,200)
    Pulsa Esc para volver al menú principal.

    Presione 5 (Editar Parámetros MultiPoint)

    Presione 0 (Número de Repetidores)

    Presione 0

    Presione 1 (Repetición del paquete maestro)

    Presione 0

    Presione 2 (Max Slave Reintentar)

    Presione 0 (Nota: si se requiere la transmisión desde el móvil a la base, configure Max Slave Reintentar a 1)

    Presione 3 (Reintentar Probabilidades)

    Presione 0

    Presione 6 (ID de red)

    Ingrese el mismo valor de ID de red según lo establecido en el radio de la estación base RTK arriba y presione <Entrar>

    Pulsa Esc para volver al menú principal.

    Presione Esc para salir de la configuración
    Apague la radio. Los ajustes se guardan en la memoria no volátil de la radio. T
