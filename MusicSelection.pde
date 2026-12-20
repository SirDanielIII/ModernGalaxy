void selection() {
  textAlign(LEFT, LEFT);
  ////Button UI
  fill(255);
  stroke(255);
  strokeWeight(5);
  textSize(60);
  text("Music", 180, 267);
  textSize(55);
  text("_____", 180, 280);

  textSize(35);
  text("Modern Galaxy", 280, 357);
  text("Epic Tetris", 280, 457);
  text("Starry Memes", 280, 557);
  text("YouTube Mode", 280, 657);
  //----------------------------------------------------------------------------------------------------------------------
  noFill();
  rect(200, 320, 250, 370);
  rect(200, 420, 250, 470);
  rect(200, 520, 250, 570);
  rect(200, 620, 250, 670);

  ////////Modern Galaxy
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 320 && mouseY <= 370) {
    stroke(100, 255, 255);
    rect(200, 320, 250, 370);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 1;
    }
  }
  ////////Epic Tetris
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 420 && mouseY <= 470) {
    stroke(100, 255, 255);
    rect(200, 420, 250, 470);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 2;
    }
  }
  ////////Starry Memes
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 520 && mouseY <= 570) {
    stroke(100, 255, 255);
    rect(200, 520, 250, 570);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 3;
    }
  }
  ////////YouTube Mode
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 620 && mouseY <= 670) {
    stroke(255, 0, 0);
    rect(200, 620, 250, 670);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 4;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (CurrentSong == 1) {
    fill(255, 100);
    stroke(100, 255, 255);
    rect(200, 320, 250, 370);
  } else if (CurrentSong == 2) {
    fill(255, 100);
    stroke(100, 255, 255);
    rect(200, 420, 250, 470);
  } else if (CurrentSong == 3) {
    fill(255, 100);
    stroke(100, 255, 255);
    rect(200, 520, 250, 570);
  } else if (CurrentSong == 4) {
    fill(255, 150);
    stroke(255, 0, 0);
    rect(200, 620, 250, 670);
  }
}
