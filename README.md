# Radar Sytem

Detect any object that comes in the range of this radar with ultrasonic sensor and Arduino

## Requirements

### Hardware

- [Arduino Uno](https://amzn.to/3YBUjvZ)
- [SG90 Micro-servo motor](https://amzn.to/4qQhIpv)
- [Ultrasonic Sensor - HC-SR04 (Generic)](https://amzn.to/4qg9g2P)

### Software

- [Arduino IDE](https://docs.arduino.cc/software/ide/)
- [Processing](https://processing.org/download)


## Hardware PIN connection

### Connect the Ultrasonic Sensor to Arduino Board

- VCC  -> 5V
- GND  -> GND
- TRIG -> 2
- ECHO -> 3

### Connect the Servo Motor to Arduino Board

- Red Wire    -> 5V
- Brown Wire  -> GND
- Orange Wire -> 4

> Note: Once all the connections were done I stick the ultrasonic sensor on the servo motor.

## Software Configuration

I am using uBuntu 24.04, thus following commands are for linux OS.

### Install Arduino IDE

- Intsall the `libfuse2` as below

```bash
sudo add-apt-repository universe
sudo apt install libfuse2
```

- Download the [AppImage 64 bits (X86-64)](https://www.arduino.cc/en/software/)

- Before we can launch the editor, we need to first make it an executable file.

```bash
chmod +x arduino-ide_2.3.7_Linux_64bit.appimage
```

OR 

Change permission using GUI.

- Double click on this file to launch the IDE.

### Install the processing IDE

Intsall the processing IDE from the uBuntu App Center

![Install Processing IDE](/images/processing-install.png)

### clone this github repository

```bash
# create a projects direcotry in home
mkdir ~/projects
# change the directory to projects
cd ~/projects
# git clone this project
git clone https://github.com/RishikeshDarandale/arduino-radar-project.git
```

### Connect the arduino board to the laptop using USB port

### Arduino IDE

- Open the `radar-ultrasonic` file in arduino-ide

![Open the code](./images/arduino-open-the-code.png)

- Select the board and port to push this code. Select the board from `Tools > Board > Arduino Uno` and port as `/dev/ttyUSB0`

![Select the board and port](./images/arduino-select-board-and-port.png)

> Note: Please check your port and select the one which is available. In my case it was `/dev/ttyUSB0`.

- Upload the code to the arduino board

![Upload the code](./images/arduino-upload-the-code.png)

> Note: Please make sure the PIN configuration is correct for your arduino board in the code. Please modify if any change is needed for `SERVO_PIN`, `TRIG_PIN` and `ECHO_PIN`.

> Note If you see any issue while pushing the code to the port, please check the correct permission using following commands.

```bash
# check the permission 
ls -l /dev/ttyUSB*
# if the output is like `crw------- 1 root dialout 188, 1 apr 26 16:08 ttyUSB1`, 
# then execute the following command
# this will give others to read and write on/to this port
sudo chmod a+rw /dev/ttyUSB0
```

### Processing IDE

- Open the `radar-processing` file in processing-ide

![Open the processing code](/images/processing-open-code.png)

- Run the code
![Run the code](/images/processing-run-code.png)

## Credits

- https://projecthub.arduino.cc/nimishac/ultrasonic-radar-with-arduino-19baa3
- https://projecthub.arduino.cc/diegogalvan_1294/building-an-ultrasonic-radar-using-arduino-and-processing-59053e