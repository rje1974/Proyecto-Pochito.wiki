El potenciómetro tiene como función, informar cuanto lleva girado el volante de dirección. El potenciómetro envía su información hasta la teensy y esta la envía a la rpi. No fue sencillo poner en funcionamiento esto. Es más, al momento todavía no pudimos hacer andar el script especifico de prueba de la teensy pero si logramos que ROS administrando la placa reciba la información.


### Wiring Diagram
![](http://rosagriculture.org/media/steer%20sensor%20wiring.png)

### Teensy 3.2 code
[Teensy Analog Tutorial](https://www.pjrc.com/teensy/tutorial4.html)
```
void setup()
{                
  Serial.begin(38400);
}

int val;

void loop()                     
{
  val = analogRead(21);
  Serial.print("analog 0 is: ");
  Serial.println(val);
  delay(250);
}
```
