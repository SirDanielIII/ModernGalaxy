void pause() {
  rectMode(CORNERS);
  colorMode(RGB);
  noStroke();
  textAlign(CENTER, CENTER);
  //Outer Rectangle
  fill(0, 150);
  rect(0, 0, width, height);
  //Inner Rectangle
  stroke(255);
  strokeWeight(2);
  fill(0, 90);
  rect(550, 250, 986, 760);

  fill(255);
  textSize(70);
  text("Paused", width/2, 310);
  //----------------------------------------------------------------------------------------------------------------------
  //Pause Menu Options  
  ////Return To Game
  fill(0, 110);  
  stroke(255);
  if (mouseX >= 600 && mouseX <= 936 && mouseY >= 370 && mouseY <=430) {
    fill(50, 110);
    if (mousePressed == true) {
      pause = false;
      clear();
      Click2.trigger();
      state = 5;
      redrawGameField();
      moveBalls();
      moveShip();
      UI();
      powerups();
      fill(255, 77);
      textSize(140);
      textAlign(LEFT);
      text("Get Ready!", 275, 925);
      Ppause = true; //For The Delay After Returning To The Game
    }
  }
  if (pause == true) { //Displays Pause Menu Options
    rect(600, 370, 936, 430);
    textSize(30);
    fill(255);
    text("Return To Game", width/2, 400);
    //----------------------------------------------------------------------------------------------------------------------
    //Controls
    fill(0, 110);
    stroke(255);
    if (mouseX >= 600 && mouseX <= 936 && mouseY >= 470 && mouseY <=530) {
      fill(50, 110);
      if (mousePressed == true) {
        Click1.trigger();
        state = 3;
        clear();
      }
    }
    rect(600, 470, 936, 530);
    textSize(30);
    fill(255);
    text("Controls", width/2, 500);
    //----------------------------------------------------------------------------------------------------------------------
    //Settings
    fill(0, 110);
    stroke(255);
    if (mouseX >= 600 && mouseX <= 936 && mouseY >= 570 && mouseY <=630) {
      fill(50, 110);
      if (mousePressed == true) {
        Click1.trigger();
        state = 4;
        clear();
      }
    }
    rect(600, 570, 936, 630);
    textSize(30);
    fill(255);
    text("Settings", width/2, 600);
    //----------------------------------------------------------------------------------------------------------------------
    //Quit Game
    fill(0, 110);
    stroke(255);
    if (mouseX >= 600 && mouseX <= 936 && mouseY >= 670 && mouseY <=730) {
      fill(50, 110);
      if (mousePressed == true) {
        Click2.trigger();
        pause = false;
        Ppause = false;
        preventSettings = 0;
        state = 2;
        clear();
      }
    }
    rect(600, 670, 936, 730);
    textSize(30);
    fill(255);
    text("Quit Game", width/2, 700);
  }
}
