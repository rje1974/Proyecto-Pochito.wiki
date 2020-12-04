
Básicamente lo que vamos a hacer es configurar la piksy para que mediante un servidor tcp exponga la información en formato RTCMv3, armar una cuenta en rtk2go y hacer script que revolee ese dato a esa cuenta.

### Configuracion Piksy

Abrimos la consola de swiftnav..

![Image](http://i.imgur.com/ilTCMkL.png)

en nuestro caso esta configurada para acceso por tcp ip

![image](http://i.imgur.com/GyjArBS.png)

y entramos a la interfase de la antena de corrección...

![image](http://i.imgur.com/7hdtVP4.png)

configuramos un servidor tcp para que la estacion base exporte los datos

![image](http://i.imgur.com/DQoxJym.png)

en este punto esta terminada la parte de la estacion. Algunas otras marcas poseen herramientas que exportan directamente, la swiftnav por ahora no y es por esto que necesitamos otro paso mas para publicar en la web de rtk2go.

### Armado de cuenta
La cuenta no la explico porque es sencilla, si esta bueno ver las recomendaciones que da para que no te baneen el ip y para los nombre..

### script

Armamos una cuenta de rtk2go

Instalamos rtklib

    $ sudo apt intall rtklib


 y con esto lo sacamos a rtk2go


    $ sudo str2str -in tcpcli://192.168.10.221:55556 -out ntrips://:hPzQFpDD@rtk2go.com:2101/trenquelauquen



![ejecuntando](http://i.imgur.com/zW8wk2P.png)


Desde [aqui](http://ntrip.use-snip.com:2101/SNIP::STATUS) podemos ver el status de todos los nodos y chequear si esta el nuestro funcionando y desde [aquí](http://rtk2go.com:2101/SNIP::MOUNTPT?NAME=trenquelauquen) tenemos el punto de montaje en rtk2go del nodo trenquelauquen. También [aquí](http://monitor.use-snip.com/map) podemos ver el mundo mundial.


#### Automatizar el script
Parte de la data la saque de [acá](https://askubuntu.com/questions/919054/how-do-i-run-a-single-command-at-startup-using-systemd) y lo hice así..

    cd /etc/systemd/system/

  Creamos el archivo de servicos..

    $ sudo nano srt2srt.service

  Le ponemos este contenido..

    [Unit]
    Description=Loads str2str to send data to rtk2go
    After=systemd-user-sessions.service
    After=network-online.target

    [Service]
    ExecStart=/home/rje1974/str2strrtk2go.sh

    [Install]
    WantedBy=multi-user.target

Ahora escribimos nuestro script de inicio

    $ sudo nano /home/rje1974/str2strrtk2go.sh

y lo rellenamos con este contenido, que seguro se puede hacer mejor...

    #!/bin/bash

    sudo str2str -in tcpcli://192.168.10.221:55556 -out ntrips://:hPzQFpDD@rtk2go.com:2101/trenquelauquen

    exit


luego lo hacemos ejecutable..

    $ sudo chmod u+x /home/rje1974/str2strrtk2go.sh

y cargamos la llamada al servicio en el comienzo..

    $ sudo systemctl start srt2srt.service
    $ sudo systemctl stop srt2srt.service
    $ sudo systemctl enable srt2srt.service

finalmente le clavamos un reboot y vemos si arranca..

![funcionando](http://i.imgur.com/njMWpqS.png)


### Chequear que funciona en un cliente ntrip...

Bajamos a nuestro telefono  [lefebure](https://play.google.com/store/apps/details?id=com.lefebure.ntripclient&hl=es&gl=US) como cliente ntrip..

![app](http://i.imgur.com/GrPejrm.png)


luego presionamos en el icono de servidor y cargamos nuestra configuracion.. Tenemos que poner la clave...


![Configuración](http://i.imgur.com/beO9sCA.png)

y ahí esta funcionando

![funcionando](http://i.imgur.com/RPTzEDM.png)
