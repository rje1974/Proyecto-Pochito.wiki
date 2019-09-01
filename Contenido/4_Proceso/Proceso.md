Esta es la hoja de ruta detallada del proyecto, donde se detallan todos los pasaso para lograr el prototipo.

-   Requisitos.
    -   Conocimientos.
    -   Herramientas.
    -   Insumos.
-   Software.
    - Herramientas.
    - ROS Lawn Base.
    - ROS Lawn Tractor.
    - GPS RTK.
        -   [Instalación](https://github.com/rje1974/ros_lawn_tractor/wiki/Instalacion).
        -   [Configuracion](https://github.com/rje1974/ros_lawn_tractor/wiki/Configuracion)
        -   [Simulador](https://github.com/rje1974/ros_lawn_tractor/wiki/Simulador).


        1. - [X] ROS.
            1. - [X] [Instalar ROS en una laptop corriendo Ubuntu 16.04](https://github.com/linorobot/rosme).
            2. - [ ] Ver los tutoriales de ROS [Ver 1](http://wiki.ros.org/ROS/Tutorials/) [Ver 2](https://www.youtube.com/watch?v=ehtUb55Rmmg&list=PLk51HrKSBQ8-jTgD0qgRp1vmQeVSJ5SQC&index=1  )
            2. - [ ] Simulación.
                - [X]  [Instalar Turtlesim y Stage](http://wiki.ros.org/action/show/turtlebot/Tutorials/indigo/Turtlebot%20Installation?action=show&redirect=turtlebot%2FTutorials%2Findigo%2FInstallation) con gamepad en una laptop. (Opcional)
                - [ ] Instalar Turtlebot en una laptop.(Opcional):
                - [ ] [Instalar lawn_tractor simulator, modelaje y testeo de navegacion 2d para autos](https://github.com/ros-agriculture/ros_lawn_tractor#local-install).
            3. - [ ] Pruebas de manejo y navegación.
                1. - [ ] Prueba de manejo usando gamepad (xbox360 ?) en Stage.
                2. - [ ] Prueba de navegación usando rviz y puntos GPS		Incompleto		Steps 1-4.3 can be tested in a single download with docker container https://github.com/ros-agriculture/ros_lawn_tractor

        4. - [ ] RPi.
            1. - [ ] Descargar la imagen de Ubiquity Robot y ROS. [Descargar](https://downloads.ubiquityrobotics.com/pi.html)
            1. - [ ] Cargar la imagen de Ubiquity Robot y ROS.

            2. - [ ] Configurar una VPN con acceso para la RPi y la laptop.


        3. - [ ] Mecánica.
            - [ ] [Prueba de banco del motor, el manejador del motor y teensy](https://github.com/ros-agriculture/ros_lawn_tractor/wiki/Steering-Motor-Controller	).
            - [ ] Cargar Teensy  con el codigo y probar el controlador del motor.
            - [ ] Probar motor.
          2. - [ ] [Probar el potenciómetro de prueba usado para medir el angulo de giro de la direccion](https://github.com/ros-agriculture/ros_lawn_tractor/wiki/Steering-Motor-Controller#steer-angle-sensor)
          2. - [ ] Probar controlar el motor usando comandos twist (..?)
          2. - [ ] Poner orden para GPS, IMU y herramientas relacionadas.
          2. - [ ] Probar funcionamiento, la conectividad y los paquetes inclueyento la localizacion del robot.
        2. - [ ] En prueba alterna de vehiculo, logear el archivo ROS bag





        2. - [ ] Mecánica 1.
          1. - [ ] Fabricar los topes para el motor de dirección, los sensores odometricos y el sensor de angulo de dirección.
          2. - [ ] Fabricar los topes para el motor de dirección.
          2. - [ ] Fabricar el encastre para el sensor de angulo.
          2. - [ ] Probar controlar los ocho canales de relay desde la RPi.
          2. - [ ] Instalar el motor de dirección.
          2. - [ ] Instalar el sensor de ángulo.
          2. - [ ] Instalar el actuador del control de transimision.
        2. - [ ] Pruebas 1.
          1. - [ ] Probar el control de columna de dirección.
          2. - [ ] Probar el control de la transmisión.
          2. - [ ] Ordenar el equipacmiento para capturar la odometría.
          2. - [ ] Instalar el equipo de captura de información odométrica.
          2. - [ ] Probar recolección del sensor de velocidad de rueda / odometría.
        2 - [ ] Mecánica 2
          2. - [ ] Hacer el cableado de las plaquetas e entrono.
          2. - [ ] Instalar estop.
          2. - [ ] Instalar el tanque de combustible, baeria y la valvula de control de combustible.
        2. - [ ] Pruebas 2.
          1. - [ ] Probar arranque del motor y los controles.
          2. - [ ] Actualizar el archivo URDF usando la planilla de ayuda URDF.
          2. - [ ] Probar el control de la columna de direccion y capturar información del comportamiento de la dirección.
        2. - [ ] Mecánica 3.
          1. - [ ] Instalar el actuador del control del cebador del motor.
        2. - [ ] Pruebas 3.
          1. - [ ] Actualizar la localización y los datos odométricos.
          2. - [ ] Probar el desempeño de la linea AB.
          2. - [ ] Probar un nodo mas robusto de diagnostico (ver el trabajo de Sojin's sobre control y prueba de giro de ruedas)

        ### Lista Secundaria.
        3. - [ ] Configurar las comunicaciones (Radio, Celular, Hombre muerto o semáforo de banderas (?). Talvez con VPN, Tal vez con productos Ubiquiti o Microtik. Entonces deberemos fijar un estándar. Nota rje1974: En mi opinión creo que hay que usar las tecnologías con las que estamos mas familiarizados y están mas extendidas en Argentina y seguramente en el resto de latinoamérica. Ubiquiti esta muy extendida y para redes celulares no tengo una opinión en firme, si se que hoy en dia empieza a haber problemas entre estructuras 2G (EDGE) y las 4G por experiencias en Salta donde por ausencia de tecnología

        ## Lista terciaria.
        4. - [ ] Buy components to get started.
        4. - [ ] Mount electrical components on control board
        4. - [ ] Remove un-needed parts from vehicle
        4. - [ ] Mount steering motor
        4. - [ ] Mount transmision control actuator
        4. - [ ] Install safety kill switches
        4. - [ ] Download the RPi ubiquity image; Install vncserver; Set up wi-fi;

        4. - [ ] In the visualizer, use keyboard teleop nodes to drive the tractor
        4. - [ ] In the visualizer, use Logitech gampad to drive the tractor
        4. - [ ] In the visualizer, use Logitec gampad connected to an Rpi to drive the tractor visualized on my laptop on the same wi-fi network
        4. - [ ] Connect GPS and show the tractor in the visualizer at my current GPS position
        4. - [ ] Connect IMU and visualize the results
        4. - [ ] Test localization combining IMU and GPS data using simple GPS
        4. - [ ] Test steering using ROS published steering commands
        4. - [ ] Test reading analog data from JRK of the potentiometer
        4. - [ ] Log the angular and forward velocity of my tractor from the IMU - To log data: $ rosbag record -a   (records all topics) /vel /imu; To play back with RQT: $ rosbag play -l <filename> $ rqt
        Confirm kill switch operates
        4. - [ ] Connect GPS to laptop on the rover and confirm GPS signal is being received.
        What vehicle specific parameters need to be known and input at this point?
        4. - [ ] Run 2 waypoint AB line test with 2 lat/lon cooridinates with only steering control while I sit on the tractor for safety while logging data.  The cross track error should be +/- 2 inches.
        4. - [ ] Replay AB line test with the ability to look at key variables (e.g. cross track error and steering PWM signals that were sent)
        4. - [ ] Run a multi waypoint test with at least 10 lat/lon cooridinates with only steering control while I'm on the tractor for safety while logging data.
        4. - [ ] Connect the Arduino to my companion computer and test throttle control using the gamepad
        4. - [ ] Craft a mission plan for a field giving basic information about the field and the type of path I want to run.
        4. - [ ] Simulate running  a mission plan for a given field.
        4. - [ ] Run a multi waypoint test with at least 10 lat/lon cooridinates with steering control and throttle while I'm on the tractor for safety while logging data.
        4. - [ ] Run a multi waypoint test with at least 10 lat/lon cooridinates with steering, throttle and brake control while I'm on the tractor for safety while logging data.
        4. - [ ] Run a defined mission with steering, throttle and brake control.
        4. - [ ] Test the joystick to move the actuator.
        4. - [ ] Get Andrew's compass and compare to Tinkerforge with green calibration
        4. - [ ] Bench test the Tinkerforge, show photos and confirm the IMU is showing green for calibration
        4. - [ ] Fabricate beam to hold storage unit for components and install the storage unit
        4. - [ ] Run 12 volt to the storage unit
        4. - [ ] Configure one drawer as a distribution point for 12 volt and 5 volt supplies (e.g. use multi-port cigarette to USB)
        4. - [ ] Run 5 volt to RPi; Run 5 volt to RTK
        4. - [ ] Pner IMU y RPi en el primer canasto (bin).
        4. - [ ] Put RTK in second bin (remove RS232 cable; Cut hole in back for antenae; Cut hole for 12 volt in; Cut hole for RS232; Decide where to fasten the antenae for CORS correction)
        4. - [ ] Can I run a test with ROS driving the JRK with only the heading?
        4. - [ ] Probar IMU en el tractor
        4. - [ ] Get my Tinkerforge working correctly
        4. - [ ] Install camera feed into RPi and check CPU utilization
        4. - [ ] Mount components on board to go on top of tractor
        4. - [ ] Buy and install mu-metal to shield IMU
        4. - [ ] Instalar un enrutador USB de 12 voltios.
        4. - [ ] Create a board to hold 7 JRK units (steering, clutch, brake, throttle, implement, PTO, ??)
        4. - [ ] Instalar mejor RS232 a USB para la señal GPS.
        4. - [ ] Precintar componentes en la placa.
        4. - [ ] Mount 5 pin connectors to the JRK units
        4. - [ ] Get the solution from zeromechatronics
        4. - [ ] Run a simulation showing an example tractor running 4 waypoints with a Google map or similar visual.  Similar to this example in Dronekit http://python.dronekit.io/examples/guided-set-speed-yaw-demo.html  (e.g. Have a launch file it reads WPs in a config file and would automatically start the drive.  This could be a Jupyter notebook that has a run/play button or just a launch file.)  The user might be encouraged to input their own wps for fun.)




[Inicio WIKI](home) &lt; Anterior --- Siguiente > [Hoja de Ruta](HojaDeRuta)
