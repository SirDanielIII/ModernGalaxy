void generateBalls() {
  for (int i = 0; i <150; i++) {
    ballX[i] = int(random(256+ballD[i]/2, width - ballD[i]/2));
    ballY[i] = int(random(-8, 0)*height);
    ballVisible[i] = true;
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void moveBalls() {
  //Controling The Stages
  if (stage == 1) alienTypes = 50;
  else if (stage == 2) alienTypes = 100;
  else if (stage == 3) alienTypes = 150;
  else if (stage >= 4) alienTypes = 150;
  //--------------------------|
  if (pause == false && Ppause == false && time == 0) {
    if (stage == 1) ballSpeed = 6;
    else if (stage == 2) ballSpeed = 8;
    else if (stage == 3) ballSpeed = 9;
    else if (stage == 4) ballSpeed = 10;
    else if (stage == 5) ballSpeed = 12;
    else if (stage == 6) ballSpeed = 15;
  }
  //--------------------------|
  if (CrackedMode == false) ballSpeed*=1;
  else if (CrackedMode == true) ballSpeed*=2; //Cracked Mode --> 2x Speed
  //--------------------------|
  if (slowAliens == true) {
    if (slowdownTime != 240) { //4 Seconds Of Slowdown
      SlowMotion.play();
      slowdownTime++;
      ballSpeed /= 2; //Alien Speeds Are Reduced By 50%
    }
    if (slowdownTime == 240) {
      slowdownTime+=0;
      SlowMotion.pause();
      SlowMotion.rewind();
      slowAliens = false;
    }
  }
  //--------------------------|
  for (int i = 0; i < alienTypes; i++) {
    if (ballVisible[i]) {
      ballY[i]+=ballSpeed;
      if (ballY[i] > height + ballD[i]) {
        //ballD[i] = int(random(5, 8))*10;
        ballX[i] = int(random(256+ballD[i]/2, width - ballD[i]/2));
        ballY[i] = int(random(-8, 0)*height);
        ballVisible[i] = true;
      }
      //Alien Pictures
      imageMode(CENTER);
      image(aliens[i], ballX[i], ballY[i]);
      //--------------------------|
      if (pause == true || time > 0) ballSpeed = 0;
    }
  }
}
