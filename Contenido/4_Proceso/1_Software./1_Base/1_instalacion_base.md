Esta es una lista del software que vamos a instalar y esta ordenada en su uso.

### BalenaEtcher.
Lo pongo primero porque, si vamos a arrancar de cero tenemos que descargar y quemar la imagen de ubuntu para poder instalar la misma. Por esto siempre es muy IMPORTANTE tener una buena herramienta para quemar imágenes, ya sea en disco o en memorias sd.

Agregamos el repositorio:

```
echo "deb https://deb.etcher.io stable etcher" | sudo tee /etc/apt/sources.list.d/balena-etcher.list
```

Agregamos la llave:

```
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 379CE192D401AB61
```
Actualizamos e instalamos:
```
sudo apt-get update
```
```
sudo apt-get install balena-etcher-electron
```
### ubuntu vrs 16.04.
La descargue desde la pagina y en formato torrent. Personalmente me da mas garantías de que no este corrupta y entrar en un loop de quemado de imágenes equivocadas. Balena hace el chequeo del hash así que estaríamos "seguros".

### Atom.
Lo poco que sé, lo aprendí en el.

### VisualCode.
Es muy similar a atom pero la diferencia principal es que tiene un plugin para ROS.
```
curl https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
```
```
sudo install -o root -g root -m 644 packages.microsoft.gpg /usr/share/keyrings/
sudo sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/vscode stable main" > /etc/apt/sources.list.d/vscode.list'
```

```
sudo apt-get install apt-transport-https
```
```
sudo apt-get update
```
```
sudo apt-get install code # or code-insiders
```
Despues debemos instalar las siguiente extenciones con el objeto de tenes una vida mas sencilla.

ROS plugin y ROS Bag.



## Arduino IDE.
```
wget https://www.arduino.cc/download.php?f=/arduino-nightly-linux64
```
```
tar -xf download.php?f=%2Farduino-nightly-linux64.tar.xz
```

https://www.pjrc.com/teensy/td_download.html

wget https://www.pjrc.com/teensy/td_147/TeensyduinoInstall.linux64

### zerotier
```
curl -s https://install.zerotier.com | sudo bash
```
