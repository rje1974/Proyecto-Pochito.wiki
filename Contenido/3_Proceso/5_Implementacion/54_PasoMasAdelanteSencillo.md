La idea es bruta pero sencilla, publiquemos el mismo mensaje en el tractor..

```$ rostopic pub /cmd_vel geometry_msgs/Twist -r 10 -- '[3.0, 0.0, 0.0]' '[0.0, 0.0, 0.0]'```

```$ rostopic pub /cmd_vel geometry_msgs/Twist -r 10 -- '[-3.0, 0.0, 0.0]' '[0.0, 0.0, 0.0]'```
