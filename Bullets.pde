void generateBullets() {
  for (int i = 0; i < bulletVisible.length; i++) {
    bulletVisible[i] = false;
  }
}

// A reload or a new pickup must never overwrite a shot still in flight.
boolean fireBullet(int y, boolean lightsaber) {
  for (int i = 0; i < bulletVisible.length; i++) {
    if (bulletVisible[i]) continue;
    bulletX[i] = shipX-bulletW/2;
    bulletY[i] = y;
    isLightsaber[i] = lightsaber;
    bulletVisible[i] = true;
    return true;
  }
  return false;
}

void BulletsGameField() {
  imageMode(CENTER);
  for (int i = 0; i < bulletVisible.length; i++) {
    if (!bulletVisible[i]) continue;
    int x = bulletX[i]-bulletW/3;
    if (isLightsaber[i]) image(ShotgunPellet, x, bulletY[i]);
    else if (CurrentSong == 1) image(defaultBullet, x, bulletY[i]);
    else if (CurrentSong == 2) image(TetrisBullet, x, bulletY[i]);
    else if (CurrentSong == 3) image(StarBullet, x, bulletY[i]);
    else if (CurrentSong == 4) image(Demonetization, x, bulletY[i]);
  }
}

void shootBullets() {
  boolean firing = mouseControls ? keys[6] : keys[4];
  if (!firing) {
    triggerReleased = true;
    return;
  }
  if (pause) return;

  if (!secondaryGun) {
    if (currentBullet == 100) {
      if (!OutOfAmmo.isPlaying()) {
        OutOfAmmo.rewind();
        OutOfAmmo.play();
      }
    } else if (triggerReleased && fireBullet(shipY-shipH/3, false)) {
      triggerReleased = false;
      currentBullet++;
      Pistol.trigger();
    }
  } else if (useMinigun && fireBullet(shipY, false)) {
    triggerReleased = false;
    Pistol.trigger();
    minigunBullets++;
    if (minigunBullets == 200) {
      Tyler1End.trigger();
      useMinigun = false;
      secondaryGun = false;
    }
  } else if (useShotgun && triggerReleased && fireBullet(shipY, true)) {
    triggerReleased = false;
    Lightsaber.trigger();
    shotgunPellets++;
    if (shotgunPellets == 6) {
      UnequipLightsaber.trigger();
      useShotgun = false;
      secondaryGun = false;
    }
  }
}

void moveBullets() {
  for (int i = 0; i < bulletVisible.length; i++) {
    if (bulletVisible[i]) {
      bulletY[i] -= bulletSpeed;
      if (bulletY[i] < 0) bulletVisible[i] = false;
    }
  }
}

void bulletCollision() {
  for (int i = 0; i < aliens.length; i++) {
    if (!ballVisible[i]) continue;
    for (int j = 0; j < bulletVisible.length; j++) {
      if (!bulletVisible[j]) continue;
      int radius = isLightsaber[j] ? 150 : ballD[i]/2;
      if (distance(ballX[i], ballY[i], bulletX[j], bulletY[j]) >= radius) continue;

      Hitmarker.trigger();
      ballVisible[i] = false;
      if (!isLightsaber[j]) bulletVisible[j] = false;
      if (ballD[i] == 40) Highscore+=10;
      else if (ballD[i] == 60) Highscore+=15;
      else if (ballD[i] == 80) Highscore+=20;

      imageMode(CENTER);
      image(alienDeath[alienDeathFrame], ballX[i], ballY[i]);
      alienDeathFrame++;
      if (alienDeathFrame == 2) {
        alienDeathFrame = 1;
        ballY[i] = int(random(-8, 0)*height);
        ballVisible[i] = true;
      }
      break;
    }
  }
}
