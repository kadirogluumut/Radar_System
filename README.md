📌 Project Overview

This project is a real-time radar system built with Arduino, HC-SR04 ultrasonic sensor, servo motor, and Processing visualization.

The system scans the environment by rotating the ultrasonic sensor with a servo motor. The detected distance data is sent to Processing, where a radar interface displays detected objects in real time.

When an object is detected within a defined distance:

🔴 Radar line changes to red

🔴 Target point appears on the radar screen

🔊 Buzzer alarm is activated

🔴 Red LED turns on

When no object is detected:

🤖Radar line stays green

🤖Green LED indicates safe area

🎯 Features

* Real-time radar scanning* 0° - 180° servo scanning* HC-SR04 distance measurement✅ Processing radar visualization✅ Object detection system✅ Red/Green LED warning system✅ Buzzer alarm notification✅ 16x2 I2C LCD distance display✅ Serial communication between Arduino and Processing✅ Target position visualization

🧰 Components Used

Component

Quantity

Arduino UNO 1

HC-SR04 Ultrasonic Sensor 1

Servo Motor SG90 1

16x2 I2C LCD Display 1

Red LED 1

Green LED 1


Buzzer 1



Breadboard 1


Jumper Wires

Several

🔌 Circuit Connections

HC-SR04 Ultrasonic Sensor

Sensor Pin

Arduino Pin

VCC =5V


GND=GND



TRIG=A0



ECHO=A1


Servo Motor

Servo Wire

Arduino Pin

Signal=D2

VCC=5V

GND=GND

LEDs

Component

Arduino Pin

Green LED=D7

Red LED=D8

Buzzer=D9

Component

Arduino Pin

Positive

D9

Negative

GND

LCD I2C

LCD Pin

Arduino Pin=SDA=A4

SCL=A5

VCC=5V

GND=GND

⚙️ How It Works

The servo motor rotates the ultrasonic sensor from 0° to 180

HC-SR04 measures the distance of objects.

Arduino processes the distance data.

The angle and distance information are sent to Processing through serial communication.

Processing creates a radar screen and displays detected targets.

The warning system activates when an object enters the danger zone.

💻 Software Requirements

Arduino

Required libraries:

Wire.h
LiquidCrystal_I2C.h
Servo.h

Processing

Required libraries:

Processing Serial Library
Processing Sound Library

📂 Project Structure

Arduino-Radar-System
│
├── Arduino
│   └── Radar_System.ino
│
├── Processing
│   └── Radar_System.pde
│
├── Images
│   └── circuit-diagram.png
│
└── README.md

📡 Serial Communication Format

Arduino sends data to Processing in this format:

angle,distance

Example:

0,120
20,80
45,25
90,10

Where:

First value = Servo angle

Second value = Distance in centimeters

🖥️ Processing Radar Interface

The Processing application provides:

Radar scanning animation

Object tracking

Distance information

Target coordinates

Warning messages

🚨 Detection Logic

Distance

System Response

> 20 cm

Safe Mode 🟢

≤ 20 cm

Warning Mode 🔴


https://youtube.com/@UK-Robotics

📸 Project Images

Add your project photos:

/Images
    radar-system.jpg
    circuit.jpg
    processing-screen.jpg

🔮 Future Improvements

3D radar visualization

Multiple object tracking

Wireless communication using Bluetooth

ESP32 IoT version

Mobile application control

AI object recognition

👨‍💻 Author

UK Robotics

Arduino | Robotics | AI | STEM Projects

📄 License

This project is licensed under the MIT License.You are free to use, modify and share this project.
