#include <Servo.h> // Include the Servo library

// --- Pin Definitions ---
const int SERVO_PIN = 4;
const int TRIG_PIN = 2;
const int ECHO_PIN = 3;

// --- Constants for Servo ---
const int MIN_ANGLE = 0;
const int MAX_ANGLE = 180;
const int ANGLE_STEP = 1;
const int SWEEP_DELAY = 20; // Delay between servo movements in milliseconds

// --- Constants for Ultrasonic Sensor ---
// The speed of sound is 343 m/s or 29.1 microseconds per centimeter.
// The pulseIn() function measures the round trip time.
// So, the distance in cm is (duration / 2) / 29.1 = duration / 58.2
const float SOUND_SPEED_FACTOR = 58.2;

Servo myservo; // Create a servo object

void setup() {
  pinMode(TRIG_PIN, OUTPUT);
  pinMode(ECHO_PIN, INPUT);
  myservo.attach(SERVO_PIN); // Attach the servo on pin 4 to the servo object
  myservo.write(0);  // Start at 0 degrees
  // set baud rate at 9600 bits/s
  Serial.begin(9600);
}

void loop() {
  // Move servo to 180 degrees
  for (int angle = 0; angle <= 180; angle += ANGLE_STEP) { // Loop from 0 to 180 degrees
    myservo.write(angle); // Tell servo to go to position 'angle'
    delay(SWEEP_DELAY);   // Wait SWEEP_DELAY for the servo to reach the position
    int distance = calculateDistance();
    printData(angle, distance);
  }
  delay(1000); // Wait a second at 180 degrees

  // Move servo back to 0 degrees
  for (int angle = 180; angle >= 0; angle -= ANGLE_STEP) { // Loop from 180 to 0 degrees
    myservo.write(angle); // Tell servo to go to position 'angle'
    delay(SWEEP_DELAY);   // Wait SWEEP_DELAY for the servo to reach the position
    int distance = calculateDistance();
    printData(angle, distance);
  }
  delay(1000); // Wait a second at 0 degrees
}

/**
 * @brief Calculates the distance using the ultrasonic sensor.
 * @return The calculated distance in centimeters.
 */
int calculateDistance() {
  // Trigger the ultrasonic sensor
  digitalWrite(TRIG_PIN, LOW);
  delayMicroseconds(2);
  digitalWrite(TRIG_PIN, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG_PIN, LOW);

  // Read the echo pulse
  long duration = pulseIn(ECHO_PIN, HIGH);

  // Calculate the distance in centimeters
  return static_cast<int>(duration / SOUND_SPEED_FACTOR);
}

/**
 * @brief Prints the angle and distance data to the Serial Monitor.
 * @param angle The current angle of the servo.
 * @param distance The measured distance.
 */
void printData(int angle, int distance) {
  Serial.print(angle);
  Serial.print(",");
  Serial.print(distance);
  Serial.print(".");
}

