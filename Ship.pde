void moveShip() {
  if (time == 0) {
    if (pause == false && lives != 0) {
      if (mouseControls == false) {
        if (keys[0] && shipX < 1536) { //Move Right
          shipX = shipX + shipSpeed;
        }
        if (keys[1] && shipX > 256) { //Move Left
          shipX = shipX - shipSpeed;
        }
        if (keys[2] && shipY > 300) { //Move Up
          shipY = shipY - shipSpeed;
        }
        if (keys[3] && shipY >= 300 && shipY <= height-shipH/2) { //Move Down
          shipY = shipY + shipSpeed;
        }
      }
      //--------------------------|
      if (mouseControls == true) {
        shipX = mouseX;
        shipY = mouseY;
        if (shipX < 256) shipX = 256;
        else if (shipX > 1536) shipX = 1536;
        else if (shipY < 300) shipY = 300;
        else if (shipY > height-shipH/2) shipY = height-shipH/2;
      }
    }
  }
  //--------------------------|
  if (shipInvulnerability == true && pause == false && Ppause == false) {
    invulnerabilityTime++;
  } 
  //--------------------------|
  if (minigunImmune == false) {
    if (invulnerabilityTime == 120) { //2 Second Invulnerability Time When You Get Hit
      shipInvulnerability = false;
      invulnerabilityTime = 0;
    }
  } else if (minigunImmune == true) {
    if (invulnerabilityTime == 300) { //5 Second Invulnerability Time When You Get Hit
      shipInvulnerability = false;
      invulnerabilityTime = 0;
      minigunImmune = false;
    }
  }
  //--------------------------|
  //Battle Ship
  fill(255);
  imageMode(CORNER);
  if (lives != 0) {
    if (CurrentSong == 1) image(RetroShip, shipX-60, shipY-60);
    else if (CurrentSong == 2) image(TetrisShip, shipX-60, shipY-60);
    else if (CurrentSong == 3) image(Star, shipX-60, shipY-60);
    else if (CurrentSong == 4) image(YouTubeShip, shipX-60, shipY-60);
    //triangle(shipX, shipY, shipX - shipW, height, shipX + shipW, height); //Reference Point
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void shipCollision() {
  if (lives != 0 && shipInvulnerability == false || pause == true) {
    Heartbeat.pause();
    for (int i = 0; i < alienTypes; i++) {
      shipHitbox = distance(ballX[i], ballY[i], shipX, shipY);
      if (ballVisible[i] == true && shipHitbox < shipH/2) {
        lives--;
        ShipHit.trigger();
        ballVisible[i] = false;
        shipInvulnerability = true;
      }
    }
  } else if (lives != 0 && shipInvulnerability == true) {
    if (!Heartbeat.isPlaying()) {
      Heartbeat.rewind();
      Heartbeat.play();
    }
  }
}
