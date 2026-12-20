void gameOver() {
  String minutes = nf(dMins, 2);
  String seconds = nf(dSecs, 2);
  //--------------------------|
  Heartbeat.pause();
  SlowMotion.pause();
  //--------------------------|
  //Results
  clear();
  imageMode(CORNER);
  image(GameOver, 0, 0);
  textAlign(CENTER, CENTER);
  fill(255, 144);
  textSize(100);
  text("Your Highscore:" + " " + Highscore, width/2, 375);
  textSize(120);
  text("You Lasted:" + " " + minutes + ":" + seconds, width/2, 550);
  //--------------------------|
  //To Main Menu
  rectMode(CORNERS);
  stroke(255, 144);
  strokeWeight(5);
  noFill();
  rect(518, 675, 1018, 775);
  if (mouseX >= 518 && mouseX <= 1018 && mouseY >= 675 && mouseY <= 775) {
    fill(150, 144);
    rect(518, 675, 1018, 775);
    if (mousePressed == true) { 
      Click2.trigger();
      pause = false;
      Ppause = false;
      preventSettings = 0;
      clear();
      state = 2;
    }
  }
  fill(255, 144);
  textSize(50);
  text("To Main Menu", width/2, 725);
  fill(255, 77);
  textMode(CENTER);
  if (CrackedMode == true) {
    textSize(30);
    text("CRACKED MODE ENABLED", width/2, 875);
  }
}
