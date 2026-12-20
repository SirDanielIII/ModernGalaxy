void redrawGameField() {
  imageMode(CORNER);
  image(stage4A, stage4AX, stage4AY);
  image(stage4B, stage4BX, stage4BY);
  image(stage3A, stage3AX, stage3AY);
  image(stage3B, stage3BX, stage3BY);
  image(stage2A, stage2AX, stage2AY);
  image(stage2B, stage2BX, stage2BY);
  image(stage1A, stage1AX, stage1AY);
  image(stage1B, stage1BX, stage1BY);
  tint(255, 255);

  //----------------------------------------------------------------------------------------------------------------------

  //Visual Pause Menu
  rectMode(CORNERS);
  stroke(255, 77);
  strokeWeight(5);
  fill(255, 77);
  rect(width-55, 5, width-5, 55);
  if (pause == false && Ppause == false) {
    if (mouseX >= width-55 && mouseX <= width-5 && mouseY >= 5 && mouseY <= 55) { //Button For How To Play
      stroke(255, 30, 190, 77);
      rect(width-55, 5, width-5, 55);
      if (mousePressed == true) {
        pause = true;
      }
    }
  }
}
//-----------------------------------------------------------------------------------------------------------------------------

void moveBackground() {
  if (pause == false) bgdSpeed = 5;
  if (pause == true) bgdSpeed = 0;
  //--------------------------|
  if (stage == 1) {
    stage1AY+= bgdSpeed;
    if (stage1AY + bgdSpeed > stage1AH) stage1AY = -stage1BH;
    stage1BY += bgdSpeed;
    if (stage1BY + bgdSpeed > stage1BH) stage1BY = -stage1AH;
  }
  //--------------------------|
  if (stage == 2) {
    stage1AY+= bgdSpeed;
    stage1BY += bgdSpeed;
    stage2AY+= bgdSpeed;
    if (stage2AY + bgdSpeed > stage2AH) stage2AY = -stage2BH;
    stage2BY += bgdSpeed;
    if (stage2BY + bgdSpeed > stage2BH) stage2BY = -stage2AH;
  }
  //--------------------------|
  else if (stage == 3) {
    stage2AY+= bgdSpeed;
    stage2BY += bgdSpeed;
    stage3AY+= bgdSpeed;
    if (stage3AY + bgdSpeed > stage3AH) stage3AY = -stage3BH;
    stage3BY += bgdSpeed;
    if (stage3BY + bgdSpeed > stage3BH) stage3BY = -stage3AH;
  } 
  //--------------------------|
  else if (stage >= 4) {
    stage3AY+= bgdSpeed;
    stage3BY += bgdSpeed;
    stage4AY+= bgdSpeed;
    if (stage4AY + bgdSpeed > stage4AH) stage4AY = -stage4BH;
    stage4BY += bgdSpeed;
    if (stage4BY + bgdSpeed > stage4BH) stage4BY = -stage4AH;
  }
}
