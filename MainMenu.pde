void MainMenu() {
  //When Pressing Quit Game In Game Over, You Will Accidentially Press The Settings Menu. This Is A Mini Timer That'll Prevent That
  if (preventSettings <= 30) preventSettings++;
  else preventSettings+=0;
  clear();
  imageMode(CORNER);
  image(MainMenu, 0, 0);  
  //--------------------------|
  //Reseting Everything
  lives = 3;
  pause = false;
  Sweden.pause();
  TetrisPiano.pause();
  ShootingStars.pause();
  time = 3;
  Highscore = 0;
  bgdSpeed = 5;
  shipX = 896;
  shipY = 960 - shipH;
  shipDeathConfirm = false;
  SHIPGOBOOM.pause();
  SHIPGOBOOM.rewind();
  BoomBigShaq.pause();
  BoomBigShaq.rewind();
  ballSpeed = 4;
  alienTypes = 50;
  dropVisible = true;
  shipInvulnerability = false;
  currentBullet = 0;
  secondaryGun = false;
  shipDeathFrame = 1;
  bombFrame = 1;
  powerupBomb = false;
  powerupChance = 0;
  powerupY = -50;
  minigunBullets = 0;
  powerupMinigun = false;
  minigun = false;
  bomb = false;
  useMinigun = false;
  useShotgun = false;
  slowAliens = false;
  slowdownTime = 0;
  shotgunPellets = 0;
  triggerReleased = true;
  generateBullets(); // Start generating bullets
  generateBalls(); // Start generating ballsd
  stage1AX = 0;
  stage1AY = 0;
  stage1BX = 0;
  stage1BY =-stage1AH;
  stage2AX = 0;
  stage2AY = 0;
  stage2BX = 0;
  stage2BY =-stage2AH;
  stage3AX = 0;
  stage3AY = 0;
  stage3BX = 0;
  stage3BY =-stage3AH;
  stage4AX = 0;
  stage4AY = 0;
  stage4BX = 0;
  stage4BY =-stage4AH;
  //////Stage 1
  stage1AH = stage1A.height;
  stage1BY = -stage1AH;
  stage1BH = stage1B.height;
  //////Stage 2
  stage2AH = stage2A.height;
  stage2BY = -stage2AH;
  stage2BH = stage2B.height;
  //////Stage 3
  stage3AH = stage3A.height;
  stage3BY = -stage3AH;
  stage3BH = stage3B.height;
  //////Stage 4
  stage4AH = stage4A.height;
  stage4BY = -stage4AH;
  stage4BH = stage4B.height;
  //--------------------------|
  //Reset Timers
  timerRunning = false;
  accumTime = accumTime + millis() - startTime;
  accumTime= 0;
  displayTime = 0;
  //--------------------------|
  textAlign(CENTER, CENTER);
  textSize(125);
  rectMode(CORNERS);
  stroke(255);
  strokeWeight(5);
  fill(150, 80);
  rect(518, 325, 1018, 425); //Play Game
  rect(518, 525, 1018, 625); //How To Play
  rect(518, 725, 1018, 825); //Settings
  //----------------------------------------------------------------------------------------------------------------------
  if (mouseX >= 518 && mouseX <= 1018 && mouseY >= 525 && mouseY <= 625) { //Button For How To Play
    stroke(255, 30, 190);
    rect(518, 525, 1018, 625);
    if (mousePressed == true) {
      clear();
      Click1.trigger();
      state = 3;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (mouseX >= 518 && mouseX <= 1018 && mouseY >= 725 && mouseY <= 825 && preventSettings >= 30) { //Button For Options
    stroke(255, 30, 190);
    rect(518, 725, 1018, 825);
    if (mousePressed == true) {
      clear();
      Click1.trigger();
      state = 4;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (mouseX >= 518 && mouseX <= 1018 && mouseY >= 325 && mouseY <= 425) { //Button For Play Game
    stroke(255, 30, 190);
    rect(518, 325, 1018, 425);
    if (mousePressed == true) {
      //Resets Everything When You Start A Game
      clear();
      EnterGame.trigger();
      state = 5;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Options Setup-Up
  textSize(50);

  //Play Game
  fill(255);
  text("Play Game", 768, 375);

  //How To Play
  text("Controls", 768, 575);

  //Options
  text("Settings", 768, 775);
}
