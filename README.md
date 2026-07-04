# Distance Measurement Using HC-SR04, I2C LCD, and Arduino UNO

##  Overview
This project measures the distance between an object and an HC-SR04 Ultrasonic Sensor using an Arduino UNO. A push button is used to trigger the measurement. The measured distance is displayed on both the I2C LCD and the Serial Monitor.

## Features
- Distance measurement using the HC-SR04 Ultrasonic Sensor.
- Push button controlled measurement.
- Displays distance on a 16×2 I2C LCD.
- Displays distance on the Serial Monitor.
- Beginner-friendly Arduino project.

##  Components Used
- Arduino UNO
- HC-SR04 Ultrasonic Sensor
- 16×2 I2C LCD Display
- Push Button
- Jumper Wires
- Breadboard (Optional)

##  Circuit Connections

### HC-SR04
| Sensor Pin | Arduino Pin |
|------------|-------------|
| VCC | 5V |
| GND | GND |
| TRIG | D10 |
| ECHO | D11 |

### Push Button
| Button Pin | Arduino Pin |
|------------|-------------|
| One Side | D2 |
| Other Side | GND |

### I2C LCD
| LCD Pin | Arduino Pin |
|----------|-------------|
| VCC | 5V |
| GND | GND |
| SDA | A4 |
| SCL | A5 |

##  Working
1. The Arduino waits for the push button to be pressed.
2. When the button is pressed, the HC-SR04 sends an ultrasonic pulse.
3. The echo pulse is received by the sensor.
4. Arduino calculates the distance using the echo time.
5. The measured distance is displayed on the I2C LCD and the Serial Monitor.

##  Formula Used

Distance = (Speed of Sound × Time) / 2

```cpp
distance = (343.0 * pulseTime) / 20000;
```

##  Software Used
- Arduino IDE
- Wokwi Simulator

##  Project Structure

```
├── sketch.ino
├── README.md
```

##  How to Run
1. Connect all components as shown in the circuit.
2. Upload the code to the Arduino UNO.
3. Power the circuit.
4. Press the push button.
5. View the measured distance on the I2C LCD and the Serial Monitor.

##  Output
- Distance displayed on the 16×2 I2C LCD.
- Distance displayed on the Serial Monitor.

##  Concepts Used
- Arduino Programming
- Digital Input (Push Button)
- Internal Pull-up Resistor
- Ultrasonic Distance Measurement
- I2C Communication
- LCD Interfacing

## 👨‍💻 Author
**Rohit Mandal**
