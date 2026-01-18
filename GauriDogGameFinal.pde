import controlP5.*;

ControlP5 cp5;
controlP5.Slider treatSlider;
controlP5.Knob dirKnob;
controlP5.Button feedButton;
controlP5.Toggle treatToggle;
controlP5.Textfield nameText;
// PET VARIABLES
float x;
float y;
float xf = 300;
float yf = 300;
float treatSize=200;
float speed = 2;
float energy = 50;
int dir;
int cBrown = color(94, 80, 63);
int cYellow = color(242, 204, 143);
int cOrange = color(224, 122, 95);
int cTeal  = color(138, 207, 204);
boolean badTreat = false;
boolean move = false;
String petName = "Name";
String currentToggle="";
color petTint;
PFont goodlist;
PImage dog_idle, dog_sad, dog_disgust, dog_sleep, currentImg, livingRoom, good, bad, currentFood;

void setup() {
  pixelDensity(1);
  size(700, 500);
  cp5 = new ControlP5(this);
  loadAllImg();
  x =250;
  y = 275;
  currentFood = good;
  // SLIDER – SIZE
  treatSlider = cp5.addSlider("treatSize")
    .setPosition(520, 50)
    .setSize(150, 40)
    .setRange(20, 100)
    .setLabel("TREAT SIZE")
    .setFont(goodlist)
    .setColorCaptionLabel(cBrown)
    .setColorBackground(cTeal)
    .setColorForeground(cOrange)
    .setColorActive(cYellow);

  Label captionLabel = treatSlider.getCaptionLabel();
  captionLabel.align(ControlP5.LEFT, ControlP5.BOTTOM_OUTSIDE);
  captionLabel.setPaddingY(5);

  // KNOB – Direction
  dirKnob = cp5.addKnob("moveTreat")
    .setPosition(557, 130)
    .setRadius(40)
    .setFont(goodlist)
    .setStartAngle(radians(0))
    .setAngleRange(radians(360))
    .snapToTickMarks(true)
    .setRange(0, 4)
    .setNumberOfTickMarks(4)
    .setColorCaptionLabel(cBrown)
    .setColorBackground(cTeal)
    .setColorForeground(cOrange)
    .setTickMarkWeight(2)
    .setColorActive(cYellow);

  // TOGGLE – Treat
  treatToggle = cp5.addToggle("badTreat")
    .setPosition(578, 320)
    .setSize(50, 20)
    .setFont(goodlist)
    .setCaptionLabel(" ")
    .setMode(ControlP5.SWITCH)
    .setColorCaptionLabel(cBrown)
    .setColorBackground(cTeal)
    .setColorForeground(cOrange)
    .setColorActive(cYellow);

  // BUTTON – Feed
  feedButton=cp5.addButton("feedPet")
    .setPosition(560, 260)
    .setSize(80, 30)
    .setLabel("Feed")
    .setFont(goodlist)
    .setColorCaptionLabel(cBrown)
    .setColorBackground(cTeal)
    .setColorForeground(cOrange)
    .setColorActive(cYellow);

  // TEXTFIELD – Name
  nameText = cp5.addTextfield("petName")
    .setPosition(530, 370)
    .setSize(150, 30)
    .setColorCaptionLabel(cBrown)
    .setColorBackground(cTeal)
    .setColorForeground(cOrange)
    .setColorActive(cYellow)
    .setFont(goodlist);
}

void draw() {
  textFont(goodlist);
  background(livingRoom);
  fill(242, 231, 186);
  rect(496, 3, 200, 500);
  drawEnergyBar();
  keepOnScreen();
  applyMovement();
  changeDogImage();
  text(currentToggle, 577, 350);
  // DRAW PET AND TREAT
  tint(petTint);
  image(currentImg, x, y, 200, 200);
  image(currentFood, xf, yf, treatSize, treatSize);
  //NATURAL ENERGY DRAIN
  energy -= 0.01;
  if (energy < 0) energy = 0;
}

//KNOB FUNCTION
void moveTreat(int value) {
  dir = value;
}
// BUTTON FUNCTION
void feedPet() {
  if (badTreat==true) {
    energy -= (treatSize/5);
  } else {
    energy += (treatSize/4);
  }
  if (energy >100) {
    energy = 100;
  }
  if (energy < 0) {
    energy = 0;
  }
}

//TEXTFIELD FUNCTION
void updateName() {
  petName = nameText.getText();
  textFont(goodlist);
}

//TOGGLE FUNCTION
void badTreat(boolean theFlag) {
  if (theFlag==true) {
    badTreat= true;
    currentFood = bad;
    speed = 1;
    currentToggle = "bad treat";
  } else {
    currentImg = dog_sad;
    petTint =color(255);
    badTreat= false;
    currentFood = good;
    currentToggle = "good treat";
  }
}

void keyPressed() {
  if (key == ENTER) {
    updateName();
  }
}
void drawEnergyBar() {
  fill(cYellow);
  fill(0);
  textAlign(CENTER);
  textSize(16);
  text(petName, x + 100, y+10);
  stroke(0);
  fill(200);
  rect(20, 450, 150, 25, 5);

  if (energy > 60) {
    fill(0, 255, 0);
  } else if (energy > 30) {
    fill(255, 255, 0);
  } else {
    fill(255, 0, 0);
  }
  
  noStroke();
  float barWidth = map(energy, 0, 100, 0, 150);
  rect(20, 450, barWidth, 25, 5);
  fill(0);
  textAlign(LEFT);
  textSize(12);
  text("ENERGY: " + floor(energy) + "%", 25, 467);
}
void keepOnScreen() {
  if (x > 400) {
    x = -150;
  } else if (x < -150) {
    x = 300;
  }
  y=275;
  if (xf > 450) {
    xf = -50;
  } else if (xf < -50) {
    xf = 450;
  }
  if (yf > 500) {
    yf = -50;
  } else if (yf < -50) {
    yf = 500;
  }
}
void changeDogImage(){
    if (energy == 0) {
    currentImg = dog_sleep;
    petTint = color(255);
  } else if (badTreat == true) {
    currentImg = dog_disgust;
    petTint = color(150, 255, 150);
  } else if (energy < 30) {
    currentImg = dog_sad;
    petTint = color(255);
  } else {
    currentImg = dog_idle;
    petTint = color(255);
  }
}
void applyMovement() {
  if (energy >0) {
    if (dir == 0) {
      xf -= speed;
    } else if (dir ==1) {
      yf -= speed;
    } else if (dir == 2) {
      xf += speed;
    } else if (dir == 3) {
      yf += speed;
    }
    y= 275;
    if (badTreat == true) {
      if (x < xf) {
        x -= (speed * 0.5);
      }
      if (x > xf) {
        x += (speed * 0.5);
      }
      if (y < yf) {
        y -= (speed * 0.5);
      }
    } else {
      if (x < xf - 10) {
        x += (speed * 0.8);
      }
      if (x > xf + 10) {
        x -= (speed * 0.8);
      }
    }
  }
}

void loadAllImg() {

  dog_disgust= loadImage("disgust.png");
  dog_idle= loadImage("dog_idle.png");
  dog_sad= loadImage("dog_sad.png");
  dog_sleep= loadImage("dog_sleep.png");
  livingRoom = loadImage("background.png");
  livingRoom.resize(700, 500);
  bad = loadImage("chocolate.png");
  good = loadImage("bone.png");
  goodlist = createFont("Goodlist.otf", 20);
}
