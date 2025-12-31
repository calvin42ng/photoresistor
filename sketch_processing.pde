import processing.serial.*;
import processing.sound.*;

Serial myPort;

SoundFile[] aSounds = new SoundFile[2];
SoundFile[] bSounds = new SoundFile[2];
SoundFile[] cSounds = new SoundFile[2];
SoundFile[] dSounds = new SoundFile[2];

void setup() {
  size(400, 200);

  myPort = new Serial(this, Serial.list()[0], 9600);
  myPort.bufferUntil('\n');

  aSounds[0] = new SoundFile(this, "a1.wav");
  aSounds[1] = new SoundFile(this, "a2.wav");

  bSounds[0] = new SoundFile(this, "b1.wav");
  bSounds[1] = new SoundFile(this, "b2.wav");

  cSounds[0] = new SoundFile(this, "c1.wav");
  cSounds[1] = new SoundFile(this, "c2.wav");

  dSounds[0] = new SoundFile(this, "d1.wav");
  dSounds[1] = new SoundFile(this, "d2.wav");
}

void draw() {
}

void serialEvent(Serial myPort) {
  String inData = myPort.readStringUntil('\n');
  if (inData == null) return;

  inData = trim(inData);
  println("Received: " + inData);

  switch (inData) {
    case "1":
      playRandom(aSounds);
      break;

    case "2":
      playRandom(bSounds);
      break;

    case "3":
      playRandom(cSounds);
      break;

    case "4":
      playRandom(dSounds);
      break;
  }
}

void playRandom(SoundFile[] sounds) {
  int index = int(random(sounds.length));
  if (!sounds[index].isPlaying()) {
    sounds[index].play();
  }
}
