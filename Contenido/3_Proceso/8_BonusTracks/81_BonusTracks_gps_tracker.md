Estos datos son importantes y nos van ahorrar algo de sufrimiento:
* Número de teléfono del chip. Porque se configura por medio de sms. Deberíamos probar desde otro teléfono que podamos recibir e enviar desde y hasta ese chip.
* IMEI. Necesitamos el IMEI del módulo, porque con el hacemos el alta en Traccar.
* IP. Asegurarnos que nuestro servidor este con el IP expuesto.
* Módulo. Estar seguros de que nuestro modulo esta soportado por traccar.
* Puerto. Asegurarnos que puerto usa nuestro modulo para comunicarse con tracar. En mi caso el 5023

Todo los hice en base a [este tuto](
https://www.traccar.org/install-digitalocea) y lo unico que creo que falto fue configurar la apertura de puertos, que lo hice con un..

    $ sudo ufw allow 5023/tcp

El módulo se configura desde sms. Enviamos sms con comandos a nuestro, si bien el módulo viene configurado para que cuando llamemos a ese numero nos devuelva la ubicacion en coordenadas, la velocidad y un enlace a google maps. Es de nuestro interes que envie esos datos al sevidor traccar que instalamos. entonces..

    sms: adminip123456 aquíponemos_el_ip_denuestro_servidor aquí_al_puerto_que_transmite_nuestro_aparato

por ejemplo..

    sms: adminip123456 192.168.0.1 5023

para revisar que la configuracion sea la correcta..

    sms: check123456

En mi caso y supongo que porque habia hecho un cambio de sims, tuve que corregir el punto de enlace pues me figuraba el de personal argentina y estaba usando un chip de claro.. Así que..

    sms: APN123456 igprs.claro.com.ar

nuveamente comprobamos que todo este bien..

    sms: check123456

y ya nos deberia aparecer en el servidor que estamos conectados.. con el módulo enviando la data..
