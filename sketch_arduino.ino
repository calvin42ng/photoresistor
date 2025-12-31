int sound1 = A0;
int sound2 = A1;
int sound3 = A2;
int sound4 = A3;
int value1 = 0;
int value2 = 0;
int value3 = 0;
int value4 = 0;

void setup() {
  Serial.begin(9600);
}

void loop() {
  value1 = analogRead(sound1);
  value2 = analogRead(sound2);
  value3 = analogRead(sound3);
  value4 = analogRead(sound4);
  delay(200);
  if(value1 > 500){
    Serial.println(1);
  }
  if(value2 > 500){
    Serial.println(2);
  }  
  if(value3 > 500){
    Serial.println(3);
  }  
  if(value4 > 500){
    Serial.println(4);
  }  
}
