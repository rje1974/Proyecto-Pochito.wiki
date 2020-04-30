root@662178748d57:~# ls
Desktop  sketchbook  tractor_ws
root@662178748d57:~# cd tractor_ws/
root@662178748d57:~/tractor_ws# ls
build  devel  logs  src
root@662178748d57:~/tractor_ws# cd src/
root@662178748d57:~/tractor_ws/src# catkin_create_pkg pochito geometry_msgs rospy
Created file pochito/CMakeLists.txt
Created file pochito/package.xml
Created folder pochito/src
Successfully created files in /root/tractor_ws/src/pochito. Please adjust the values in package.xml.
root@662178748d57:~/tractor_ws/src# cd ..
root@662178748d57:~/tractor_ws# catkin_make
Base path: /root/tractor_ws
Source space: /root/tractor_ws/src
Build space: /root/tractor_ws/build
The build space at '/root/tractor_ws/build' was previously built by 'catkin build'. Please remove the build space or pick a different build space.
root@662178748d57:~/tractor_ws# catkin build


![](http://i.imgur.com/lcWD5Q8.png)
