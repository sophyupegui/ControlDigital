#define IN1 7
#define IN2 8
#define ENA 5
#define ENC_A 2  
#define ENC_B 3  
#define FINAL_CARRERA 12  
#define BOTON 11  
#define PI 3.1415926535897932384626433832795

// Encoder
volatile long encoderPulses = 0;
const int PULSOS_POR_REV = 1120;
const int controladores = 5;

// Conjuntos de valores PID
float Kp_values[controladores] = {180, 1000, 1000, 1000, 180};
float Ki_values[controladores] = {0, 0, 0, 10, 10};
float Kd_values[controladores] = {0, 0, 60, 0, 60};
int controlador_actual = 0;

// Control PID
float Kp, Ki, Kd;
float error, errorPrevio;
float integral, derivada;
float output;
float setpoint = 181 * PI / 180;
float controlLaw;

// Variables de integración de Euler
float theta;
float omega;
long lastPulses;
unsigned long lastTime;
const int INTERVALO_CONTROL = 20;

bool homingDone = false;

void encoderISR() {
    if (PIND & (1 << ENC_B)) {
        encoderPulses++;
    } else {
        encoderPulses--;
    }
}

void cambiarControlador() {
    Kp = Kp_values[controlador_actual];
    Ki = Ki_values[controlador_actual];
    Kd = Kd_values[controlador_actual];

    Serial.print("Nuevo controlador: ");
    Serial.println(controlador_actual);

    // Reiniciar todas las variables
    encoderPulses = 0;
    theta = 0.0;
    omega = 0.0;
    error = 0.0;
    errorPrevio = 0.0;
    integral = 0.0;
    derivada = 0.0;
    output = 0.0;
    controlLaw = 0.0;
    lastPulses = 0;
    controlador_actual = (controlador_actual + 1) % controladores;  // Mantenerlo en rango 0-4
    lastTime = millis();

    homingDone = false;
    homing();  // Reiniciar homing al cambiar de controlador
}

void setup() {
    Serial.begin(115200);
    
    pinMode(IN1, OUTPUT);
    pinMode(IN2, OUTPUT);
    pinMode(ENA, OUTPUT);
    pinMode(ENC_A, INPUT);
    pinMode(ENC_B, INPUT);
    pinMode(FINAL_CARRERA, INPUT);
    pinMode(BOTON, INPUT);

    attachInterrupt(digitalPinToInterrupt(ENC_A), encoderISR, RISING);

    cambiarControlador();  // Inicializa con el primer controlador

    analogWrite(ENA, 0);
}

void loop() {
    if (digitalRead(BOTON) == HIGH) {
        delay(200);  // Antirrebote
        cambiarControlador();
    }
    
    unsigned long currentTime = millis();
    float dt = (currentTime - lastTime) / 1000.0;

    if (dt >= INTERVALO_CONTROL / 1000.0) {
        lastTime = currentTime;

        long deltaPulses = encoderPulses - lastPulses;
        omega = (deltaPulses / dt) * (2.0 * PI / PULSOS_POR_REV);
        lastPulses = encoderPulses;

        theta += omega * dt;

        error = setpoint - theta;
        integral += error * dt;
        derivada = (error - errorPrevio) / dt;
        controlLaw = (Kp * error) + (Ki * integral) + (Kd * derivada);
        errorPrevio = error;

        output = constrain(abs(controlLaw), 80, 255);

        if (abs(error) > 0.05) {
            if (controlLaw > 0) {
                digitalWrite(IN1, LOW);
                digitalWrite(IN2, HIGH);
            } else {
                digitalWrite(IN1, HIGH);
                digitalWrite(IN2, LOW);
            }
            analogWrite(ENA, output);
        } else {
            analogWrite(ENA, 0);
        }

        Serial.print("Theta: ");
        Serial.print(theta * 180 / PI);
        Serial.print(" | Error: ");
        Serial.print(error * 180 / PI);
        Serial.print(" | Omega: ");
        Serial.print(omega);
        Serial.print(" | PWM: ");
        Serial.println(controlLaw);
    }
}

void homing() {
    Serial.println("Iniciando homing...");

    digitalWrite(IN1, HIGH);
    digitalWrite(IN2, LOW);
    analogWrite(ENA, 80);

    while (digitalRead(FINAL_CARRERA) == LOW) {}

    analogWrite(ENA, 0);

    // Reiniciar variables
    encoderPulses = 0;
    theta = 0.0;
    omega = 0.0;
    error = 0.0;
    errorPrevio = 0.0;
    integral = 0.0;
    derivada = 0.0;
    output = 0.0;
    controlLaw = 0.0;
    lastPulses = 0;
    lastTime = millis();
    Serial.println("Homing completado.");
    homingDone = true;
}
