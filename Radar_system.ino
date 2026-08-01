#include <Wire.h>
#include <LiquidCrystal_I2C.h>
#include <Servo.h>


#define TRIG_PIN A0
#define ECHO_PIN A1

#define GREEN_LED 7
#define RED_LED 8
#define BUZZER 9

#define SERVO_PIN 2


LiquidCrystal_I2C lcd(0x27,16,2);

Servo radarServo;


long duration;
int distance;
int angle;



void setup(){

  Serial.begin(9600);


  pinMode(TRIG_PIN,OUTPUT);
  pinMode(ECHO_PIN,INPUT);

  pinMode(GREEN_LED,OUTPUT);
  pinMode(RED_LED,OUTPUT);
  pinMode(BUZZER,OUTPUT);


  radarServo.attach(SERVO_PIN);


  lcd.init();
  lcd.backlight();


  lcd.setCursor(0,0);
  lcd.print("Arduino Radar");

  lcd.setCursor(0,1);
  lcd.print("System Ready");


  delay(2000);

  lcd.clear();

}




void loop(){


  // 0-180 tarama

  for(angle=0; angle<=180; angle++){


    radarServo.write(angle);

    delay(20);


    distance=getDistance();


    // Processing'e açı ve mesafe gönder

    Serial.print(angle);
    Serial.print(",");
    Serial.println(distance);



    showLCD();


  }




  // 180-0 geri dönüş

  for(angle=180; angle>=0; angle--){


    radarServo.write(angle);

    delay(20);


    distance=getDistance();


    Serial.print(angle);
    Serial.print(",");
    Serial.println(distance);



    showLCD();

  }


}




void showLCD(){


  lcd.setCursor(0,0);

  lcd.print("Angle:");
  lcd.print(angle);
  lcd.print("   ");


  lcd.setCursor(0,1);

  lcd.print("Dist:");
  lcd.print(distance);
  lcd.print("cm ");



  if(distance>0 && distance<20){


    digitalWrite(RED_LED,HIGH);
    digitalWrite(GREEN_LED,LOW);

    tone(BUZZER,1000);


  }

  else{


    digitalWrite(RED_LED,LOW);
    digitalWrite(GREEN_LED,HIGH);

    noTone(BUZZER);


  }


}





int getDistance(){


  digitalWrite(TRIG_PIN,LOW);
  delayMicroseconds(2);


  digitalWrite(TRIG_PIN,HIGH);
  delayMicroseconds(10);


  digitalWrite(TRIG_PIN,LOW);



  duration=pulseIn(ECHO_PIN,HIGH,30000);



  if(duration==0){

    return -1;

  }



  return duration*0.034/2;


}