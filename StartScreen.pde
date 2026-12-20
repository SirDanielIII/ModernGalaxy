void startScreen() {  
  //Greeting Message
  textFont(Retro);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(75);
  text("Press Any Key To Continue", width/2, height/2);
  //--------------------------|
  preventSettings = 30;
  Windows7.play();
  //--------------------------|
  //Fade In
  StartFade-=4;
  fill(0, StartFade);
  rectMode(CORNERS);
  rect(0, 0, width, height);
  if (StartFade <= 0) {
    StartFade = 0;
  }
}
