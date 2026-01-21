#define SENSOR 4
int sensorState = 0;
void setup() {
  // put your setup code here, to run once:
  Serial.begin(9600);
  pinMode(SENSOR, INPUT);
}

void loop() {
  // put your main code here, to run repeatedly:
  sensorState = digitalRead(SENSOR);
  Serial.println(sensorState);
}
