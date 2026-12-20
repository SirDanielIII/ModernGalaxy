void displayTimer() { 
  //Initializes Timer
  if (time == 0 && pause == false && Ppause == false) {
    if (timerRunning == false) {
      startTime = millis();
      timerRunning = true;
    }
  }
  //--------------------------| 
  //Stop Timing, But Do Not Clear The Values
  if (pause == true) {
    if (timerRunning == true) {
      timerRunning = false;
      accumTime = accumTime + millis() - startTime;
    }
  }
  //--------------------------|
  //Timer Starts Counting
  if (timerRunning == true) {
    displayTime = accumTime + millis() - startTime;
  }
  //--------------------------|
  //Time Calculations
  dSecs = (displayTime / 1000) % 60;
  dMins = (displayTime / 1000 / 60) % 60;
  //--------------------------|
  //Showing Time
  textAlign(CENTER);
  fill(120, 255, 255);
  textSize(70);
  stroke(0);
  strokeWeight(3);
  text(nf(dMins, 2) + ":" + nf(dSecs, 2), 128, 130);
  //--------------------------|
  //dMins = 5; //For Debugging The Stages
  //--------------------------|
  //Changing The Stages Through Time - 1 Minute Passed = Next Stage
  if (dMins >= 0 && dMins < 1) stage = 1;
  else if (dMins >= 1 && dMins < 2) stage = 2;
  else if (dMins >= 2 && dMins < 3) stage = 3;
  else if (dMins >= 3 && dMins < 4) stage = 4;
  else if (dMins >= 4) stage = 5;
  //--------------------------|
  if (dSecs >= 59) Highscore+=50;
}
