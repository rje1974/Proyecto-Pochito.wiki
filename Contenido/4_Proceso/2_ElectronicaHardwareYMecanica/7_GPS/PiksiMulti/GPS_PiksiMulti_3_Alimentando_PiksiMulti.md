### Alimentación Eléctrica Piksi Multi
Precaución: Piksi Multi utiliza un potente procesador que puede generar una cantidad significativa de calor. Tenga cuidado al manipular la placa, ya que los componentes pueden alcanzar más 60 °C.

### Descripción general
Piksi® Multi puede recibir alimentación eléctrica de distintas formas. Este artículo describe algunas de las opciones posibles.

Rangos de tensión de alimentación:
* Módulo Piksi Multi GNSS: 5 a 15 V DC.
* Piksi Multi Evaluation Board: 9 a 40 V DC

Para pruebas y evaluaciones, para mayor comodidad se recomienda usar la placa de evaluación provista dentro del kit Piksi Multi. Esta se alimenta a través de un conector cilíndrico de 5,5 / 2,1 mm.

IMAGEN

 "A Campo", tenemos una variedad de recomendaciones las cuales se detallan a continuacion:

##### De una batería recargable portátil

Hay muchas baterías pequeñas recargables con tomas de CC de 2.1 mm. Recomendamos el siguiente producto: http://amzn.com/B00MF70BPU. Esto debería proporcionar algunas horas de tiempo de campo para el kit de evaluación y se conectará directamente a la placa de evaluación.

IMAGEN

##### De un vehículo
Con el kit de evaluación múltiple de Piksi se incluye un enchufe tipo “encendedor de cigarrillos” de 12 voltios para enchufes de vehículos. Esta es la estrategia de potencia perfecta para pruebas y evaluaciones basadas en vehículos.
IMAGEN

##### De un "paquete de salto"
Este mismo adaptador de alimentación de 12 voltios se puede usar con los paquetes de energía de los consumidores estilo "paquete de salto" con tomas de 12 V que están disponibles en cualquier tienda de automóviles.
IMAGEN
Here are a few models to consider:
* http://a.co/20Vz1SJ
* http://a.co/j708gyO
* http://www.autozone.com/test-scan-and-specialty-tools/battery-booster-jump-starter-pack/duralast-jump-starter/193250_0_0/

##### Desde un tomacorriente.
El paquete de módulos incluye un adaptador de alimentación de "pared" con los distintos tipos de fichas ultilizadas en el mundo. Junto con un cable de extensión o un tomacorriente exterior resistente a la intemperie, es posible alimentar su kit de evaluación Piksi desde la pared durante la prueba y la evaluación. Esto es especialmente conveniente para la estación base. Un buen enfoque es colocar la antena de la estación base en el techo del edificio o un punto alejado del edificio, pero alimentar la estación base desde la pared.

##### De su propia batería o fuente de energía
El kit de evaluación Piksi incluye un cable adaptador de corriente corto que se puede usar para enchufarlo a su propia batería o fuente de alimentación. Llegado el caso usted podría considerar el armado de un cable para baterías aptas para hobby con conectores XT60 o similares, o crear un cable con pinzas de cocodrilo para usar en una batería de automóvil o linterna.

##### Sin el kit de Evaluación
Si no puede utilizar "El kit" en su prueba y evaluación, se recomienda una fuente de alimentación de CC limpia que no pueda exceder el voltaje máximo del módulo que es de 15 voltios. Se recomienda un suministro de 6 voltios y es el voltaje utilizado en el kit de evaluación. En el extremo inferior del rango de potencia (a 5 voltios y hasta 4,75 voltios), la polarización de CC para la antena comienza a disminuir, por lo que no se recomienda una fuente de alimentación de 5 V CC para las antenas que necesitan al menos 4.5 voltios de polarización de CC para operación.

Esta fuente de alimentación de CC se puede conectar a través del cable de cinta suministrado en el paquete de accesorios del módulo.

Para aplicaciones en robotica o UAVs, se recomienda alimentar el módulo Piksi Multi desde el bus de alimentación de CC principal en lugar de una fuente de alimentación de 5 V en el vehículo, siempre que cumpla con las especificaciones. No alimente el módulo Piksi Multi desde una salida "PWM" de un controlador de motor.

Superar el voltaje de alimentación para el Piksi Multi más allá de 15.0 V, dañará la placa y dicho daño no está cubierto por la garantía.

A continuacion [nos conectaremos al Piksi por medio del USB Serial](GPS/PiksiMulti/GPS_PiksiMulti_4_Conectandose_A_Piksi_Multi_USB_A_Serial_Adaptador.md).
