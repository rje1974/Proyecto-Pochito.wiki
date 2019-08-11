### Conectando a Piksi Multi

#### Adaptador USB a Serial

Precaución: Piksi Multi utiliza un potente procesador que puede generar una cantidad significativa de calor. Tenga cuidado al manipular la placa, ya que los componentes pueden alcanzar más de 140 ° F (60 ° C).
Visión general

El adaptador USB a serie del Piksi® Multi Evaluation Kit se puede utilizar para comunicarse con Piksi Multi a través de los puertos RS2323 en la placa de evaluación.

Se desaconseja encarecidamente ejecutar Swift Console en una máquina virtual (por ejemplo, VMWare, VirtualBox, Parallels). Esto se debe a las imperfecciones en la funcionalidad de paso a través del USB, que pueden provocar síntomas como la congelación durante las actualizaciones de firmware y las fallas en el funcionamiento regular.

Asegúrese de que el módulo Piksi Multi GNSS esté conectado a la placa de evaluación. ¡Tenga cuidado al acoplar Piksi Multi a la placa de evaluación! El acoplamiento descuidado de los conectores puede dañar el Piksi Multi y / o la placa de evaluación. Cuando retire el Piksi Multi de la placa de evaluación, asegúrese de levantarlo hacia arriba.

#### Prerrequisitos

* [Guía de instalación del controlador USB a serie](http://support.swiftnav.com/customer/portal/articles/2757197).
* [Instalación de la consola Swift](http://support.swiftnav.com/customer/portal/articles/2756825)
* [Alimentando Piksi Multi](http://support.swiftnav.com/customer/en/portal/articles/2746937)

#### Conexiones

* Conecte el conector USB del adaptador USB a serie a la computadora
* Conecte el conector DE9 del USB al adaptador serie al puerto RS232 1 de la placa de evaluación
* Conecte una fuente de alimentación a la placa de evaluación
* Iniciar la consola swift
* Seleccione la interfaz Serial / USB
* Seleccione el puerto serie del menú desplegable
* Seleccione la velocidad en baudios de la conexión (por defecto: 115200)
* Seleccione Control de flujo (el valor predeterminado es Ninguno) y haga clic en Aceptar
![Imagén](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/pasted%20image%200.png)

Una vez que el Piksi está conectado y el "Swift Console" se está ejecutando, verifique que los datos estén fluyendo correctamente al verificar el indicador de estado ubicado en la esquina inferior derecha de la Consola. Si este indicador es azul fijo, entonces las comunicaciones funcionan como se espera.



![Conectividad Azul](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/status_blue.png)
![Conectividad Gris](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/status_gray.png)


##### Diagrama de Cableado

![Cableado](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/piksi_multi_gsg_serial_to_usb.png)
