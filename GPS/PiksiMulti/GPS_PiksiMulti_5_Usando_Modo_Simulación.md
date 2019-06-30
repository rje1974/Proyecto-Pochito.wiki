### Piksi Multi - Usando el modo de simulación

Esto se puede hacer en interiores y no requiere una conexión a Internet.

#### Descripción general.

El modo de simulación le permitirá familiarizarse con la operación de la Swift Console antes de realizar pruebas en el exterior con Piksi® Multi recibiendo señales GNSS reales. En el modo de simulación, Piksi Multi emitirá soluciones de posición simulada, información de estado y correcciones diferenciales como si Piksi Multi estuviera montado en un vehículo que volaba en un círculo grande.

#### Prerrequisitos
* [Guía de instalación del controlador USB a serie:](http://support.swiftnav.com/customer/portal/articles/2757197)
* [Instalación de la Swift Console .](http://support.swiftnav.com/customer/portal/articles/2756825)
* [Alimentando Piksi Multi.](http://support.swiftnav.com/customer/en/portal/articles/2746937)
* [Conexión a Piksi Multi - USB al adaptador de serie.](http://support.swiftnav.com/customer/en/portal/articles/2747195)

#### Habilitando el modo de simulación

Con Piksi Multi conectado a su computadora y "Swift Console ejecutando": Haga clic en la pestaña Configuración. En la sección Simulador, verá un valor para habilitado. Haga clic en este. Establezca el valor de habilitado en Verdadero seleccionando Verdadero en la parte derecha del menú desplegable de la pestaña.

Tu Piksi Multi ahora se ejecutará en modo de simulación. Si ve las pestañas Seguimiento, Solución y Línea de base, ahora puede ver la salida simulada.

Para obtener más información sobre la configuración de Piksi Multi, consulte el Manual de configuración de Piksi Multi Software que se encuentra en el Artículo de especificaciones de Piksi Multi.

#### Soluciones de posición de visualización

En este conjunto de soluciones simuladas, el vehículo móvil simulado se desplaza en sentido contrario a las agujas del reloj alrededor de la estación base simulada en un círculo de 100 metros de radio. La forma de ver estos resultados es a través de tres pantallas principales en la Consola Swift: Seguimiento, Solución y Línea de Base.
Pestaña de seguimiento

Esta pestaña muestra las señales que Piksi Multi está siguiendo. Cada señal está representada por una línea de color en el gráfico, y la posición de la línea en el gráfico representa la intensidad de la señal del satélite a lo largo del tiempo.

El eje x es el tiempo y el eje y es la relación portadora / ruido (C / No), en dB-Hz, que es la intensidad de la señal del satélite. La hora más reciente está en el lado derecho y el gráfico se desplaza hacia la izquierda.
Pestaña de soluciones

Esta pestaña muestra la solución de posición de Piksi Multi. El tipo de solución está indicado por el color:

    SPP - azul
    DGPS - cian
    Flotador RTK - Púrpura
    RTK fijo - naranja

En el modo de simulación, Piksi Multi tiene una solución RTK fija, que aparecerá como un círculo naranja en la pantalla.
Pestaña de línea de base

Esta pestaña muestra la línea de base RTK de Piksi Multi, una solución de posición GPS de alta precisión, con una precisión de posición relativa de unos pocos centímetros. Esta visualización de datos mostrará la estación base como una cruz roja y la ruta del rover en naranja o azul.

El Piksi que está conectado a la Consola es siempre el Rover y el Piksi remoto (no conectado directamente a esta Consola) siempre es la Base. Además, la base siempre se considera que está en la coordenada [0,0,0].

Los datos de posición del móvil son un vector relativo entre la base y el móvil, dado como una distancia Norte (graficado en el eje vertical, en metros), Este (graficado en el eje horizontal, en metros), y Abajo (no graficado).
Deshabilitando el modo de simulación

Desactive el modo de simulación cambiando el valor habilitado de nuevo a Falso en la pestaña Configuración.
