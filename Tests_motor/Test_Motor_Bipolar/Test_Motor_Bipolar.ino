#include <Stepper.h>
const int steps = 200;
const int speedcontrol = 70;
Stepper Motorcito (steps,8,9,10,11);


void setup() {
  // put your setup code here, to run once:
  Serial.begin(9600);

}

void loop() {
  // put your main code here, to run repeatedly:
    Motorcito.setSpeed(speedcontrol);
    Motorcito.step(steps/100);
}
