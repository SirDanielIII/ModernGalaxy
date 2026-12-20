void powerups() {
  //Powerup Type Chances
  if (powerupChance >= 975 && powerupChance < 985) bomb = true;
  else if (powerupChance >= 575 && powerupChance < 585) minigun = true;
  else if (powerupChance >= 125 && powerupChance < 135) shotgun = true;
  //--------------------------|
  //Powerup Types
  if (dropVisible == true) {
    if (bomb == true) { //Powerup #1  - Bomb/Medkit
      image(Bomb, powerupX, powerupY);
    } else if (minigun == true) {  //Powerup #2  - tyler1 Minigun/5 Second Invulnerability
      image(Minigun, powerupX, powerupY);
    } else if (shotgun == true) {  //Powerup #3  - Slug Shotgun/Slow Down Aliens
      image(Shotgun, powerupX, powerupY);
    }
    if (pause == false && Ppause == false && time == 0) powerupY+=2;
  }
  //--------------------------|
  //Ship Collision
  if (lives != 0 && dropVisible) {
    powerHitbox = distance(shipX, shipY, powerupX, powerupY);
    if (powerHitbox < shipH) {
      if (bomb == true) {
        powerupY = -50;
        Highscore+=20;
        oneUp.trigger();
        lives+=1;
        bomb = false;
      }
      if (minigun == true) {
        invulnerabilityTime = 0;
        minigunImmune = true;
        shipInvulnerability = true;
        Highscore+=20;
        minigun = false;
      }
      if (shotgun == true) {
        powerupY = -50;
        Highscore+=20;
        slowdownTime = 0;
        SlowMotion.rewind();
        slowAliens = true;
        shotgun = false;
      }
    }
  }
  //----------------------------------------------------------------|
  //When Powerup Is Shot
  if (dropVisible) powerupBulletCollision();
  ////Powerup #1 - Bomb
  if (powerupBomb == true) {
    for (int i = 0; i < aliens.length; i++) {
      nukeRange = int(dist(powerupX, powerupY, ballX[i], ballY[i]));
      if (ballVisible[i] == true && nukeRange < 500) {
        Highscore+=10;
        Hitmarker.trigger();
        ballVisible[i] = false;
        //Sprite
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
    image(shipDeath[bombFrame], powerupX, powerupY, 1200, 1200);
    dropVisible = false;
    bombFrame++;
    if (bombFrame == shipDeath.length) {
      bombFrame = 1;
      powerupBomb = false;
      powerupY = -50;
      dropVisible = true;
      bomb = false;
      PowerupExplode.rewind();
      PowerupExplode.pause();
    }
  }
  //--------------------------|
  ////Powerup #2 - tyler1 Minigun
  if (powerupMinigun == true) {
    powerupShotgun = false;
    useShotgun = false;
    powerupY = -50;
    minigunBullets = 0;
    dropVisible = true;
    minigun = false;
    powerupMinigun = false;
    useMinigun = true;
  }
  //--------------------------|
  ////Powerup #3 - Broken Shotgun
  if (powerupShotgun == true) {
    powerupMinigun = false;
    useMinigun = false;
    powerupY = -50;
    shotgunPellets = 0;
    dropVisible = true;
    shotgun = false;
    powerupShotgun = false;
    useShotgun = true;
  }
  //----------------------------------------------------------------|
  //Resetting The Drop If It Touches The Bottom
  if (powerupY > height + 150) {
    powerupY = -50;
    powerupX = int(random(256+50, 1537-50));
    bomb = false;
    minigun = false;
    shotgun = false;
  }
  //--------------------------|
  //Generating The Random X-Coordinate Of The Powerup Drop
  if (bomb == false && minigun == false && shotgun == false && time <= 0 && pause == false && Ppause == false) {
    powerupChance = random(0, 2000);
    powerupX = int(random(256+50, 1537-50));
    powerupY = -50;
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void powerupBulletCollision() {
  if (!bomb && !minigun && !shotgun) return;
  for (int i = 0; i < bulletVisible.length; i++) {
    if (!bulletVisible[i]) continue;
    int radius = isLightsaber[i] ? 150 : 30;
    if (distance(bulletX[i], bulletY[i], powerupX, powerupY) < radius) {
      bulletVisible[i] = false;
      activatePowerups();
      return;
    }
  }
}

//-----------------------------------------------------------------------------------------------------------------------------

void activatePowerups() {
  if (bomb == true) {
    PowerupExplode.play();
    powerupBomb = true;
  }
  //--------------------------|
  else if (minigun == true) {
    shotgun = false;
    powerupShotgun = false;
    powerupMinigun = true;
    MinigunActivate.trigger();
  }
  //--------------------------|
  else if (shotgun == true) {
    minigun = false;
    powerupMinigun = false;
    powerupShotgun = true;
    EquipLightsaber.trigger();
  }
}
