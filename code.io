#include <LiquidCrystal_I2C.h>

LiquidCrystal_I2C lcd(0x27,16,2);
int trigpin=10;
int echopin=11;
float pulseTime;
int pushpin=2;
int pushval;
float dist;

void setup() {
  // put your setup code here, to run once:
  pinMode(trigpin,OUTPUT);
  pinMode(echopin,INPUT);
  pinMode(pushpin,INPUT_PULLUP);
  Serial.begin(9600);
  lcd.init();
  lcd.backlight();
}

void loop() {
  // put your main code here, to run repeatedly:
  pushval=digitalRead(pushpin);
  if(pushval==0){
    
    digitalWrite(trigpin,LOW);
    delayMicroseconds(2);
    digitalWrite(trigpin,HIGH);
    delayMicroseconds(10);
    digitalWrite(trigpin,LOW);
    
    pulseTime=pulseIn(echopin,HIGH);

    
    dist=(343.0)*(pulseTime/20000);
    lcd.clear();
    lcd.setCursor(0,0);
    Serial.print(pushval);
    lcd.print(" distance is: ");
    lcd.setCursor(0,1);
    lcd.println(dist);
    delay(500);
  }
  else{
    
  }
}

