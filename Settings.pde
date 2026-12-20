void Settings() {
  clear();
  imageMode(CORNER);
  image(Settings, 0, 0);
  //Setup
  textSize(125);
  textAlign(CENTER, CENTER);

  //----------------------------------------------------------------------------------------------------------------------

  //Subtext Setup-Up
  textSize(50);
  noStroke();
  rectMode(CORNERS);

  //----------------------------------------------------------------------------------------------------------------------

  //Back Button
  noFill();
  stroke(255);
  rect(20, 20, 75, 75);
  fill(255);
  textSize(45);
  text("<-", 50, 50);
  noFill();
  if (mouseX >= 20 && mouseX <= 95 && mouseY <= 75 && mouseY >= 20) {
    stroke(100, 255, 255);
    if (mousePressed == true) {
      Click2.trigger();
      if (pause == false) {
        state = 2;
      } else if (pause == true) state = 5;
    }
    text("<-", 50, 50);
    rect(20, 20, 75, 75);
    noStroke();
  }

  //----------------------------------------------------------------------------------------------------------------------
  selection(); //For Music Options
  //----------------------------------------------------------------------------------------------------------------------

  fill(255);
  textSize(60);
  text("Extra Options", 730, 267);
  textSize(55);
  text("_____________", 730, 280);

  //----------------------------------------------------------------------------------------------------------------------

  //Option For Keyboard Movement (On By Default)
  textSize(35);
  text("Keyboard Controls", 830, 357);
  stroke(255);
  noFill();
  rect(750, 320, 800, 370);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 320 && mouseY <= 370) {
    stroke(0, 255, 100);
    rect(750, 320, 800, 370);
    noStroke();
    if (mousePressed == true) mouseControls = false;
  }
  if (mouseControls == false) {
    stroke(0, 255, 100);
    fill(255, 100);
    rect(750, 320, 800, 370);
    noStroke();
  }

  //----------------------------------------------------------------------------------------------------------------------

  //Option For Mouse Movement
  fill(255);
  textSize(35);
  text("Mouse Controls", 830, 457);
  stroke(255);
  noFill();
  rect(750, 420, 800, 470);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 420 && mouseY <= 470) {
    stroke(0, 255, 100);
    rect(750, 420, 800, 470);
    noStroke();
    if (mousePressed == true) mouseControls = true;
  }
  if (mouseControls == true) {
    stroke(0, 255, 100);
    fill(255, 100);
    rect(750, 420, 800, 470);
    noStroke();
  }

  //----------------------------------------------------------------------------------------------------------------------

  //Cracked Mode Off
  fill(255);
  text("Normal Mode", 830, 557);
  stroke(255);
  noFill();
  rect(750, 520, 800, 570);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 520 && mouseY <= 570) {
    stroke(0, 255, 255);
    rect(750, 520, 800, 570);
    noStroke();
    if (mousePressed == true) {
      CrackedMode = false;
    }
  }
  if (CrackedMode == false) {
    stroke(0, 255, 255);
    fill(255, 100);
    rect(750, 520, 800, 570);
  }

  //Cracked Mode On
  fill(255);
  text("Enable Cracked Mode (Don't)", 830, 657);
  stroke(255);
  noFill();
  rect(750, 620, 800, 670);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 620 && mouseY <= 670) {
    stroke(0, 255, 255);
    rect(750, 620, 800, 670);
    noStroke();
    if (mousePressed == true) {
      CrackedMode = true;
    }
  }
  if (CrackedMode == true) {
    stroke(0, 255, 255);
    fill(255, 100);
    rect(750, 620, 800, 670);
  }

  //----------------------------------------------------------------------------------------------------------------------

  //Credits
  textAlign(RIGHT);
  textSize(20);
  fill(255, 50);
  text("ICS2O1-01", 1521, 895);
  text("Programmed By Daniel Zhuo", 1521, 920);
  text("MODERN GALAXY v1.03 FULL RELEASE", 1521, 945);
}
