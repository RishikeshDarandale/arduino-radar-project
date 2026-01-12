import processing.serial.*; // import library for serial communication
import java.util.*;

Serial myPort;  // The serial port

String SERIAL_PORT = "/dev/ttyUSB0";

// Screeen
int SCREEN_WIDTH = 2000;
int SCREEN_HEIGHT = 1000; // Half the original height with some padding

// Radar screen properties
int RADAR_RADIUS = 800;
int RADAR_CENTER_X = SCREEN_WIDTH / 2;
int RADAR_CENTER_Y = SCREEN_HEIGHT - 100 ;

// Data from Arduino
int CURRENT_ANGLE = 0;
int CURRENT_DISTANCE = 0;

// Data storage for drawing points
class MyPoint {
  float x;
  float y;
  int age;
  
  MyPoint(float x, float y, int age) {
    this.x = x;
    this.y = y;
    this.age = age;
  }
  public float getX() {
    return this.x;
  }
  public float getY() {
    return this.y;
  }
  public int getAge() {
    return this.age;
  }
}
List<MyPoint> pointHistory = new ArrayList<>();

// 
String s = "";

// The setup() function is run once, when the program starts. 
void setup() {
  // print the available ports
  print("Available Serial Ports: ");
  printArray(Serial.list());

  // Open the port you are using at the rate you want:
  // set baud rate at 9600 bits/s
  try {
    print("Opening the port: " + SERIAL_PORT);
    myPort = new Serial(this, SERIAL_PORT, 9600);
  } catch (Exception e) {
    print("Error: couldn't open the port " + SERIAL_PORT);
  }
}

void settings() {
  size(SCREEN_WIDTH, SCREEN_HEIGHT); // Sets the window size
  smooth();
}

// Called directly after setup(), the draw() function continuously executes the lines
// of code contained inside its block until the program is stopped or noLoop() is called. 
void draw() {
    background(0, 20, 0);
    drawRadarGrid();
    drawTextLabels();
    drawSweepLine(CURRENT_ANGLE);
    drawDetectedPoints();
    updateAndDrawHistory();
}

// called when serial data is available
void serialEvent(Serial p) { 
    while (p.available() > 0) {
        char ch = p.readChar();
        if ( ch == '.' ) {
          String [] sArray = s.split(",");
          if (sArray.length == 2) {
            CURRENT_ANGLE = Integer.parseInt(sArray[0]);
            CURRENT_DISTANCE = Integer.parseInt(sArray[1]);
          }
          s= "";
        } else {
            if (ch != '\n' && ch != '\r')
                s += ch;
        }
    }
} 

void drawRadarGrid() {
    // Draws the concentric semi-circles and lines of the radar.
    stroke(0, 150, 0);
    noFill();
    strokeWeight(2);

    // Draw 2 concentric semi-circles for the top-half display
    for (int i = 1; i < 3; i++ ) {
        float radius = i * (RADAR_RADIUS / 2.0);
        // Use arc() to draw only the top half of the circle (from PI to TWO_PI)
        arc(RADAR_CENTER_X, RADAR_CENTER_Y, radius * 2, radius * 2, PI, TWO_PI);
    }

    // Draw the horizontal closing line for the semi-circle display
    line(RADAR_CENTER_X - RADAR_RADIUS, RADAR_CENTER_Y, RADAR_CENTER_X + RADAR_RADIUS, RADAR_CENTER_Y);

    // Draw 5 radial lines for the 180-degree sweep (left-to-right)
    for (int i = 0; i < 5; i++ ) {
        float angle = radians((i * 45) - 180);
        float x2 = RADAR_CENTER_X + RADAR_RADIUS * cos(angle);
        float y2 = RADAR_CENTER_Y + RADAR_RADIUS * sin(angle);
        line(RADAR_CENTER_X, RADAR_CENTER_Y, x2, y2);
    }
}

void drawTextLabels() {
    // Displays text information on the screen.
    textSize(30);
    fill(0, 200, 0);
    noStroke();
    // Label the 2 rings along the horizontal axis
    for (int i =1; i < 3; i++) {
        float radiusText = i * (RADAR_RADIUS / 2.0);
        text(str(i * 10) + " cm", RADAR_CENTER_X + radiusText + 5, RADAR_CENTER_Y - 5);
    }
        
    text(String.format("Angle: %d deg", CURRENT_ANGLE), 20, 40);
    text(String.format("Distance: %d cm", CURRENT_DISTANCE), 20, 70);
    text("Radar Display", width / 2 - 80, 40);
}

void drawSweepLine(int angle) {
    // Draws the moving line that sweeps across the radar.
    stroke(0, 255, 0, 150);
    strokeWeight(3);
    float radAngle = radians(angle - 180) ;
    float endX = RADAR_CENTER_X + RADAR_RADIUS * cos(radAngle);
    float endY = RADAR_CENTER_Y + RADAR_RADIUS * sin(radAngle);
    line(RADAR_CENTER_X, RADAR_CENTER_Y, endX, endY);
}

void drawDetectedPoints() {
    // Draws a point on the radar for the current detection.
    float MAX_DISTANCE = 20.0; 
    if (CURRENT_DISTANCE > 0 && CURRENT_DISTANCE < MAX_DISTANCE) {
        stroke(255, 0, 0);
        strokeWeight(5);
        float radAngle = radians(CURRENT_ANGLE - 180);
        float mappedDist = map(CURRENT_DISTANCE, 0, MAX_DISTANCE, 0, RADAR_RADIUS);
        float pointX = RADAR_CENTER_X + mappedDist * cos(radAngle);
        float pointY = RADAR_CENTER_Y + mappedDist * sin(radAngle);
        point(pointX, pointY);
        pointHistory.add(new MyPoint(pointX, pointY, 255));
    }
}

void updateAndDrawHistory() {
    // Draws and fades out old points to create a trail effect.
    List<MyPoint> newHistory = new ArrayList<>();
    ListIterator<MyPoint> historyIterator = pointHistory.listIterator();
    while (historyIterator.hasNext()) {
      MyPoint p = historyIterator.next();
      stroke(p.getAge(), 0, 0);
      strokeWeight(30);
      point(p.getX(), p.getY());
      int newAge = p.getAge() - 2;
      if (newAge > 0) 
          newHistory.add(new MyPoint(p.getX(), p.getY(), newAge));
    }
    pointHistory = newHistory;
}
