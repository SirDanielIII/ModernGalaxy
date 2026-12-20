void UI() {
  imageMode(CORNER);
  image(UI, 0, 0);
  fill(255);
  //--------------------------|
  displayTimer();
  //--------------------------|
  textSize(150);
  fill(255);
  text(stage, 165, 470);

  textSize(60);
  stroke(0);
  strokeWeight(3);
  fill(255);
  text(Highscore, 128, 285);
  //--------------------------|
  //Life Points
  imageMode(CENTER);
  if (shipInvulnerability == false || shipInvulnerability == true && invulnerabilityTime >= 15 && invulnerabilityTime < 30 || invulnerabilityTime >= 60 && invulnerabilityTime < 75 || 
    invulnerabilityTime >= 105 && invulnerabilityTime < 120 ||
    minigunImmune == true && invulnerabilityTime >= 15 && invulnerabilityTime < 30 || invulnerabilityTime >= 60 && invulnerabilityTime < 75 || invulnerabilityTime >= 105 && invulnerabilityTime < 120 || 
    invulnerabilityTime >= 150 && invulnerabilityTime < 165 || invulnerabilityTime >= 185 && invulnerabilityTime < 200 || invulnerabilityTime >= 230 && invulnerabilityTime < 245 || 
    invulnerabilityTime >= 275 && invulnerabilityTime < 300) { //This If Statement Makes The Heart "Blink" Whenever You Are Invulnerable/ Just Got Hit
    if (lives >= 3) {
      image(Lives, 128, 635);
      image(Lives, 128, 760);
      image(Lives, 128, 885);
    } else if (lives == 2) {
      image(Lives, 128, 635);
      image(Lives, 128, 760);
      image(DeadHeart, 128, 885);
    } else if (lives == 1) {
      image(Lives, 128, 635);
      image(DeadHeart, 128, 760);
      image(DeadHeart, 128, 885);
    } else if (lives == 0) {
      image(DeadHeart, 128, 635);
      image(DeadHeart, 128, 760);
      image(DeadHeart, 128, 885);
    }
  }
  //--------------------------|
  //If Lives Is More Than 3 (For Medkit Powerup)
  fill(255, 77);
  textAlign(LEFT);
  textFont(Minecraft);
  if (lives > 3) {
    textSize(30);
    text("+", 185, 570);
    textSize(20);
    text(lives-3, 200, 565);
  }
  textFont(Retro);
  //--------------------------|
  //Ship Death
  if (lives == 0) {
    if (CurrentSong == 3) BoomBigShaq.play();
    else SHIPGOBOOM.play();
    shipDeath[shipDeathFrame].resize(300, 300);
    image(shipDeath[shipDeathFrame], shipX, shipY);
    shipDeathFrame++;
    if (shipDeathFrame == 48) {
      shipDeathFrame = 1;
      shipDeathConfirm = true;
    }
  }
  if (lives == 0 && shipDeathConfirm == true) state = 6;
  //--------------------------|
  //Weapon UI
  ////Primary Weapon Names + Clip Stats
  textFont(Minecraft);
  if (secondaryGun == false) fill(255);
  else fill(255, 77);
  textSize(15);
  textAlign(CENTER, CENTER);
  if (CurrentSong == 1) text("Pew Pew Laser", 1425, 690);
  else if (CurrentSong == 2) text("Pew Pew Tetris", 1425, 690);
  else if (CurrentSong == 3) text("Pew Pew Stars", 1425, 690);
  else if (CurrentSong == 4) {
    text("YouTube's", 1425, 680);
    text("Algorithm", 1425, 700);
  }
  textSize(35);
  fill(255, 77);
  text(100-currentBullet, 1365, 755); //Bullets In Clip (Default)
  //--------------------------|
  ////Secondary Weapon
  if (secondaryGun == false && useMinigun == false && useShotgun == false) {
    fill(255); //Visual To See Which Weapon Is Enabled
    textSize(100);
    fill(255, 77);
    text("---", 1425, 845);
    text("--", 1365, 905);
    text("--", 1485, 905);
  }
  //////Secondary Weapon Stats
  if (secondaryGun == true) fill(255);
  else fill(255, 77);
  textSize(15);
  textAlign(CENTER, CENTER);
  //--------------------------|
  if (useMinigun == true) {
    text("tyler1 Minigun", 1425, 845);
    textSize(30);
    fill(255, 77);
    text(200-minigunBullets, 1365, 910); //Bullets In Clip (Default)
    text("200", 1480, 910);
  }
  //--------------------------|
  if (useShotgun == true) {
    text("Lightsaber Yeet", 1425, 845);
    textSize(30);
    fill(255, 77);
    text(207-shotgunPellets, 1365, 910); //Bullets In Clip (Default)
    text("6", 1480, 910);
  }

  //--------------------------|
  //Gun Modes
  if (pause == false && Ppause == false) {
    if (keys[9]) secondaryGun = false; //Activate Primary Weapon
    if (keys[8] && useMinigun == true || keys[8] && useShotgun == true) secondaryGun = true; //Activate Secondary Weapon
    //--------------------------|
    //Reloading Gun
    if (currentBullet == 100 && secondaryGun == false) {
      fill(255, 77);
      textSize(45);
      textAlign(LEFT);
      text("PRESS 'r' TO RELOAD YOUR GUN", 275, 945);
    }
    if (keys[7] && currentBullet != 0 && secondaryGun == false) {
      currentBullet = 0;
      if (!Reloading.isPlaying()) {
        Reloading.rewind();
        Reloading.play();
      }
    }
  }
  //--------------------------|
  textFont(Retro);
}
