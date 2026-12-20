void generateBullets() {
  for (int i=0; i < 207; i++) {
    bulletX[i]=-50;
    bulletY[i]=-50;
    bulletVisible[i]=false;
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void BulletsGameField() {
  if (secondaryGun == false || useMinigun == true) {
    for (int i=0; i < 201; i++) {
      if (bulletVisible[i]) {
        rectMode(CORNER);
        noStroke();
        fill(0, 100, 255);
        if (CurrentSong == 1) image(defaultBullet, bulletX[i]-bulletW/3, bulletY[i]);
        else if (CurrentSong == 2) image(TetrisBullet, bulletX[i]-bulletW/3, bulletY[i]);
        else if (CurrentSong == 3) image(StarBullet, bulletX[i]-bulletW/3, bulletY[i]);
        else if (CurrentSong == 4) image(Demonetization, bulletX[i]-bulletW/3, bulletY[i]);
        //rect(bulletX[i], bulletY[i], bulletW, bulletH); //Bullet Reference}
      }
    }
  }
  if (useShotgun == true) { //THIS IS THE ISSUE
    for (int i=201; i < 207; i++) {
      if (bulletVisible[i]) {
        imageMode(CENTER);
        image(ShotgunPellet, bulletX[i]-bulletW/3, bulletY[i]);
      }
    }
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void resetShotgun() { //This Fixes An Issue With The Last Lightsaber Not Being Displayed
  //Reset Shotgun Powerup
  if (shotgunPellets == 207) {
    resetShotgun++;
    if (resetShotgun == 60) {
      shotgunPellets = 201;
      resetShotgun = 0;
      useShotgun = false;
    }
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void shootBullets() {
  if (secondaryGun == false && currentBullet != 100) {
    if (pause == false && mouseControls == false && keys[4] && triggerReleased || pause == false && mouseControls == true && keys[6] && triggerReleased) { //TriggerReleased is True When the SPACE Bar/Mouse Button is Pressed
      triggerReleased = false; //Then it turns into false to prevent creating more then one bullet 
      bulletX[currentBullet] = shipX-bulletW/2;        
      bulletY[currentBullet] = shipY-shipH/3;
      bulletVisible[currentBullet] = true;
      if (currentBullet < 100) {
        currentBullet++;
        Pistol.trigger();
      } else if (currentBullet == 100) {
        currentBullet+=0;
      }
    } else if (mouseControls == false && keys[4]==false || mouseControls == true && keys[6] == false) {
      triggerReleased = true;
    }
  }
  //--------------------------|
  if (secondaryGun == true) {
    ////Minigun
    if (useMinigun == true && useShotgun == false && pause == false && mouseControls == false && keys[4] || useMinigun == true && useShotgun == false && pause == false && mouseControls == true && keys[6]) { //No TriggerReleased = Minigun
      bulletX[minigunBullets] = shipX-bulletW/2;
      bulletY[minigunBullets] = shipY;
      bulletVisible[minigunBullets] = true;
      if (minigunBullets < 200) {
        minigunBullets++;
        Pistol.trigger();
      } else if (minigunBullets == 200) {
        minigunBullets+=0;
        Tyler1End.trigger();
        useMinigun = false;
        secondaryGun = false;
      }
    }
    ////Lightsaber
    else if (useShotgun == true && useMinigun == false && pause == false && mouseControls == false && keys[4] && triggerReleased || useShotgun == true && useMinigun == false && pause == false && mouseControls == true && keys[6] && triggerReleased) {
      bulletX[shotgunPellets] = shipX-bulletW/2;
      bulletY[shotgunPellets] = shipY;
      bulletVisible[shotgunPellets] = true;
      triggerReleased = false; //Don't Want An Automatic Shotgun
      if (shotgunPellets < 207) {
        shotgunPellets++;
        Lightsaber.trigger();
      }
      if (shotgunPellets == 207) {
        shotgunPellets+=0;
        UnequipLightsaber.trigger();
        secondaryGun = false;
      }
    } else if (mouseControls == false && keys[4]==false || mouseControls == true && keys[6] == false) {
      triggerReleased = true;
    }
  }
  if (currentBullet == 100 && keys[4] || currentBullet == 100 && keys[6]) { //Out Of Ammo Sound Effect
    if (!OutOfAmmo.isPlaying()) {
      OutOfAmmo.rewind();
      OutOfAmmo.play();
    }
  }
}


//-----------------------------------------------------------------------------------------------------------------------------

void moveBullets() {
  for (int i=0; i < 207; i++) {
    if (bulletVisible[i]) {
      bulletY[i]-=bulletSpeed;
      if (bulletY[i] < 0) bulletVisible[i]=false;
    }
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void bulletCollision() {
  for (int i = 0; i < aliens.length; i++) {
    for (int j = 0; j < 201; j++) {
      dist = distance(ballX[i], ballY[i], bulletX[j], bulletY[j]);
      if (ballVisible[i] == true && bulletVisible[j]==true && dist < ballD[i]/2) {
        Hitmarker.trigger();
        ballVisible[i] = false;
        bulletVisible[j] = false;
        //--------------------------|
        //Highscore - The Bigger The Alien The More Points
        if (ballD[i] == 40) Highscore+=10;
        else if (ballD[i] == 60) Highscore+=15;
        else if (ballD[i] == 80) Highscore+=20;
        //--------------------------|
        //Alien Sprite Death
        imageMode(CENTER);
        image(alienDeath[alienDeathFrame], ballX[i], ballY[i]);
        alienDeathFrame++;
        if (alienDeathFrame == 2) {
          alienDeathFrame = 1;
          ballY[i] = int(random(-8, 0)*height);
          ballVisible[i] = true;
        }
      }
    }
  }
  if (useShotgun == true) {
    for (int i = 0; i < aliens.length; i++) {
      for (int j = 201; j < 207; j++) {
        dist = distance(ballX[i], ballY[i], bulletX[j], bulletY[j]);
        if (ballVisible[i] == true && bulletVisible[j] == true && dist < 150) {
          Hitmarker.trigger();
          ballVisible[i] = false;
          //--------------------------|
          //Highscore - The Bigger The Alien The More Points
          if (ballD[i] == 40) Highscore+=10;
          else if (ballD[i] == 60) Highscore+=15;
          else if (ballD[i] == 80) Highscore+=20;
          //--------------------------|
          //Alien Sprite Death
          imageMode(CENTER);
          image(alienDeath[alienDeathFrame], ballX[i], ballY[i]);
          alienDeathFrame++;
          if (alienDeathFrame == 2) {
            alienDeathFrame = 1;
            ballY[i] = int(random(-8, 0)*height);
            ballVisible[i] = true;
          }
        }
      }
    }
  }
}
