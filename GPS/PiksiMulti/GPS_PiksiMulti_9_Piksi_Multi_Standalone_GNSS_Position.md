#### Piksi Multi - Posición independiente.

Precaución: Piksi Multi utiliza un potente procesador que puede generar una cantidad significativa de calor. Tenga cuidado al manipular la placa, ya que los componentes pueden alcanzar más de 60 ° C. Este procedimiento debe realizarse al aire libre y no requiere conexión a Internet.

#### Descripción general

Este artículo proporciona instrucciones para obtener una solución de posición de punto único utilizando hardware del kit de evaluación múltiple de Piksi®. Es importante mencionar que esto también es posible con Duro. Asegúrese de completar todos los requisitos previos antes de continuar con la guía.
Prerrequisitos

[Instalación de la consola Swift](http://support.swiftnav.com/customer/en/portal/articles/2756825)

[Instalación de controladores de adaptador USB a serie](
http://support.swiftnav.com/customer/en/portal/articles/2757197)

[Alimentando Piksi Multi](http://support.swiftnav.com/customer/en/portal/articles/2746937)

[Conexión a Piksi Multi - USB al adaptador serie](
http://support.swiftnav.com/customer/en/portal/articles/2747195)

[Actualizando Piksi Multi Firmware](
http://support.swiftnav.com/customer/en/portal/articles/2757403)

[Pautas para la colocación de la antena GNSS](
http://support.swiftnav.com/customer/en/portal/articles/2770372)

##### Posición GNSS independiente
Nota: Una solución de posición de punto único es una solución autónoma de posición GNSS autónoma, con una precisión de pocos metros. Los SBAS son sistemas de aumentación basados ​​en satélites que proporcionan correcciones para obtener una mejor precisión que el SPP. Tanto SPP como SBAS proporcionan una posición absoluta y solo se requiere un receptor Piksi Multi.

##### Objetivo
En esta sección, utilizará un Piksi Multi para mostrar una posición de punto único o una posición corregida por SBAS en la consola Swift.

##### Configuración de hardware.

1. Coloque la antena GNSS en un trípode o en otra estructura estable con una vista del cielo sin obstáculos. (Ver las pautas de colocación de la antena GNSS) Se recomienda asegurar Piksi Multi y la radio al trípode o estructura de la antena.
2. Conecte la antena GNSS a Piksi Multi.
  * Conecte el cable adaptador corto MMCX a SMA al conector de antena principal en el módulo Piksi Multi GNSS.
  * Conecte el cable SMA a TNC al conector hembra SMA del cable MMCX a SMA.
  * Conecte el conector TNC a la antena GNSS.
3. Conecte la placa de evaluación a su computadora.
  * Conecte el cable del adaptador USB a serie al puerto RS232 1 de la placa de evaluación.
  * Conecte el extremo opuesto del cable USB a Serial a su computadora.
4. Conecte la alimentación al sistema.
  * Conecte el divisor de adaptador de alimentación incluido a la radio y la placa de evaluación.
  * Conecte su fuente de alimentación al divisor.

  Una vez encendido, los indicadores LED de Piksi Multi se iluminarán.

##### Diagrama de cableado - Descripción general
IMAGEN
##### Ejecutando el software de la consola Swift:
1. Iniciar la Consola Swift usando como se describe en la sección anterior.
2. Seleccione el dispositivo de comunicaciones y la velocidad en baudios para su Piksi Multi en el menú desplegable.
3. Asegúrate de que tienes deshabilitado el modo de simulación

##### Comprobación de señales de satélite
IMAGEN

Abra la pestaña Seguimiento. Si una señal de satélite se ha adquirido con éxito, se asignará a un canal de seguimiento y pasará al modo de seguimiento. En la pestaña Seguimiento, verá una línea agregada a la gráfica que indica la intensidad de la señal de ese satélite (las señales L1 y L2 del mismo satélite se mostrarán por separado). Espere hasta que al menos 4 satélites estén rastreando con potencias de señal superiores a 33 dB-Hz.

Los controles para la pantalla de seguimiento se pueden encontrar directamente debajo del gráfico. El tipo de señales que se muestran se pueden ocultar o mostrar con las casillas de verificación en la leyenda.
##### Soluciones de posición de visualización

Una vez que se rastreen las señales de los satélites, Piksi Multi recibirá los datos que necesita para calcular la solución de posición. Estos datos se denominan efemérides y su recopilación demora aproximadamente 30 segundos. Abra la pestaña Solución y debería ver las soluciones de posición de salida de Piksi representadas como puntos azules en el gráfico (para soluciones SPP) o puntos verdes (para soluciones SBAS).

Sugerencia: el indicador LED de POS amarillo en la placa Piksi Multi le brinda información sobre el estado de la solución de posición. Un LED POS intermitente indica que se está rastreando satélites, pero aún no hay una solución de posición disponible. Un indicador POS naranja fijo indica una posición válida.
