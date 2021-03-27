En la idea de mejorar el dominio avanzo sobre los tutoriales de la ros_lib...


Ingresamos..

```
ssh pochito@192.168.10.124
```

Levantamos el contenedor..

```
./ROS_A_SIM_MB_VNC.sh
```

```
vncviewer 192.168.10.124:5901
```

Abrimos terminator


Sourceamos...

```
source /root/tractor_ws/devel/setup.bash
```

Lanzamos el lawn_tractor_sim

```
roslaunch lawn_tractor_sim lawn_tractor_sim.launch
```

![1 source /root/tractor_ws/devel/setup.bash | roslaunch lawn_tractor_sim lawn_tractor_sim.launch](https://i.imgur.com/ehjse7u.png)

Partimos ventana en el terminator y hacemos un..
```
$ rostopic list
```

![rostopic list](https://i.imgur.com/P5a5FGO.png)

abrimos el arduino 

![Ejercicio Esp](https://i.imgur.com/Gn19Ru2.png)

y nos queda así..

![ndmcu](https://i.imgur.com/YYJiy5E.png)

Lo unico que tuve que modificar fue la parte del código de la red..

![red](https://i.imgur.com/WjWNX51.png)

```
/*
 * rosserial Publisher Example
 * Prints "hello world!"
 * This intend to connect to a Wifi Access Point
 * and a rosserial socket server.
 * You can launch the rosserial socket server with
 * roslaunch rosserial_server socket.launch
 * But I used rosrun rosserial_python serial_node.py tcp
 * The default port is 11411
 * 
 */
#include <ESP8266WiFi.h>
#include <ros.h>
#include <std_msgs/String.h>

const char* ssid     = "TU_RED";
const char* password = "TU_CLAVE";
// Set the rosserial socket server IP address
IPAddress server(xxx,xxx,xx,xxx);
// Set the rosserial socket server port
const uint16_t serverPort = 11411;

ros::NodeHandle nh;
// Make a chatter publisher
std_msgs::String str_msg;
ros::Publisher chatter("chatter", &str_msg);

// Be polite and say hello
char hello[13] = "hello world!";

void setup()
{
  // Use ESP8266 serial to monitor the process
  Serial.begin(115200);
  Serial.println();
  Serial.print("Connecting to ");
  Serial.println(ssid);

  // Connect the ESP8266 the the wifi AP
  WiFi.begin(ssid, password);
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("");
  Serial.println("WiFi connected");
  Serial.println("IP address: ");
  Serial.println(WiFi.localIP());

  // Set the connection to rosserial socket server
  nh.getHardware()->setConnection(server, serverPort);
  nh.initNode();

  // Another way to get IP
  Serial.print("IP = ");
  Serial.println(nh.getHardware()->getLocalIP());

  // Start to be polite
  nh.advertise(chatter);
}

void loop()
{

  if (nh.connected()) {
    Serial.println("Connected");
    // Say hello
    str_msg.data = hello;
    chatter.publish( &str_msg );
  } else {
    Serial.println("Not Connected");
  }
  nh.spinOnce();
  // Loop exproximativly at 1Hz
  delay(1000);
}
```

![Lanzamos](https://i.imgur.com/zsGo9Zo.png)

Monitor de arduino.
![Monitor Serial](https://i.imgur.com/2r5rsXg.png)


comprobamos con un rostopic list

![chatter](https://i.imgur.com/pNJtuwR.png)

y vemos el chatter con un rostopic echo /chatter

![rostopic echo](https://i.imgur.com/XKUXBHN.png)