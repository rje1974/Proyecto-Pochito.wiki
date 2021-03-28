Boton..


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

abrimos el arduino y en mi caso para seguir usando todos los pins lo puse en el 7.

![Imgur](https://i.imgur.com/fWp1gfz.jpg)
![Imgur](https://i.imgur.com/eiNRRSe.jpg)
![Imgur](https://i.imgur.com/X7y03gV.jpg)
![Imgur](https://i.imgur.com/JJ5h8Aw.jpg)


```
/* 
 * Button Example for Rosserial
 */

#include <ros.h>
#include <std_msgs/Bool.h>


ros::NodeHandle nh;

std_msgs::Bool pushed_msg;
ros::Publisher pub_button("pushed", &pushed_msg);

const int button_pin = 7;
const int led_pin = 13;

bool last_reading;
long last_debounce_time=0;
long debounce_delay=50;
bool published = true;

void setup()
{
  nh.initNode();
  nh.advertise(pub_button);
  
  //initialize an LED output pin 
  //and a input pin for our push button
  pinMode(led_pin, OUTPUT);
  pinMode(button_pin, INPUT);
  
  //Enable the pullup resistor on the button
  digitalWrite(button_pin, HIGH);
  
  //The button is a normally button
  last_reading = ! digitalRead(button_pin);
 
}

void loop()
{
  
  bool reading = ! digitalRead(button_pin);
  
  if (last_reading!= reading){
      last_debounce_time = millis();
      published = false;
  }
  
  //if the button value has not changed for the debounce delay, we know its stable
  if ( !published && (millis() - last_debounce_time)  > debounce_delay) {
    digitalWrite(led_pin, reading);
    pushed_msg.data = reading;
    pub_button.publish(&pushed_msg);
    published = true;
  }

  last_reading = reading;
  
  nh.spinOnce();
}
```

![Lanzamos](https://i.imgur.com/zsGo9Zo.png)

Monitor de arduino.
![Monitor Serial](https://i.imgur.com/2r5rsXg.png)


comprobamos con un rostopic list

![chatter](https://i.imgur.com/pNJtuwR.png)

y vemos el chatter con un rostopic echo /chatter

![rostopic echo](https://i.imgur.com/XKUXBHN.png)