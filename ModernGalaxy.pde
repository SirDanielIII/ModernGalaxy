//////////////////////////////////////////////////////////////////////////////////////////////
////Programmer: Daniel Zhuo (A.K.A. Sir Daniel III)                                        ////
/////Game Title: Modern Galaxy                                                              ////
//////Description: The second installment to the "Modern" series of games: Modern Galaxy!    ////
///////Enjoy the ripped off version of Space Invaders with less features... it has amazing    ////
////////modern features such as a pause menu, four selectable themes, the amazing [not]        ////
/////////original soundtrack, an increasing difficulty, a cracked mode for those we want it,    ////
//////////invulnderability machanics, and three awesome powerups to help you fight those aliens! ////
///////////Due Date: Friday, December 19 @11:59pm                                                 ////
///////////////////////////////////////////////////////////////////////////////////////////////////////

//-----------------------------------------------------------------------------------------------------------------------------
//Audio Setup
import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;
Minim minim;
//--------------------------|
//Music
////Sound Effects
AudioPlayer Windows7;
AudioSample Pistol;
AudioSample Hitmarker;
AudioSample EnterGame;
AudioSample Click1;
AudioSample Click2;
AudioPlayer SHIPGOBOOM;
AudioPlayer PowerupExplode;
AudioPlayer BoomBigShaq;
AudioPlayer OutOfAmmo;
AudioSample ShipHit;
AudioPlayer Reloading;
AudioSample oneUp;
AudioSample MinigunActivate;
AudioPlayer Heartbeat;
AudioPlayer SlowMotion;
AudioSample Lightsaber;
AudioSample EquipLightsaber;
AudioSample UnequipLightsaber;
AudioSample Tyler1End;

////Main Menu Songs
AudioPlayer Danny;
AudioPlayer Tetris;
AudioPlayer Stars;
AudioPlayer DespacitoBro;

////Battle Music
AudioPlayer Sweden;
AudioPlayer TetrisPiano;
AudioPlayer ShootingStars;

////Soundtrack Choices
int CurrentSong = 1;
//--------------------------|
//Screen States
int state = 1;
//--------------------------|
//High-score
int Highscore = 0;
//--------------------------|
//Timers
////Timers To Begin Game
int timer;
int duration = 3; //3 Second Timer
int time = 3;
////Game Timer;
int accumTime; //Total Time Accumulated In Previous Intervals
int startTime; //Time When This Interval Started
boolean timerRunning = false;
int displayTime; //Value To Display On The Clock Face
int dMins, dSecs;
//--------------------------|
//Custom Font
PFont Retro;
PFont Minecraft;
//--------------------------|
//Images
PImage[] aliens = new PImage[150]; //Different Types of Aliens
PImage RetroShip;
PImage TetrisShip;
PImage Star;
PImage YouTubeShip;
PImage UI;
PImage Lives;
PImage DeadHeart;
PImage defaultBullet;
PImage StarBullet;
PImage TetrisBullet;
PImage Demonetization;
////Background
int bgdSpeed = 5;
//////Stage 1
PImage stage1A;
PImage stage1B;
int stage1AX = 0;
int stage1AY = 0;
int stage1AH;
int stage1BX = 0;
int stage1BY =-stage1AH;
int stage1BH;
//////Stage 2
PImage stage2A;
PImage stage2B;
int stage2AX = 0;
int stage2AY = 0;
int stage2AH;
int stage2BX = 0;
int stage2BY =-stage2AH;
int stage2BH;
//////Stage 3
PImage stage3A;
PImage stage3B;
int stage3AX = 0;
int stage3AY = 0;
int stage3AH;
int stage3BX = 0;
int stage3BY =-stage3AH;
int stage3BH;
//////Stage 4
PImage stage4A;
PImage stage4B;
int stage4AX = 0;
int stage4AY = 0;
int stage4AH;
int stage4BX = 0;
int stage4BY =-stage4AH;
int stage4BH;
////Sprites
//////Alien Death Sprite
PImage[] alienDeath = new PImage [2];
int alienDeathFrame = 1;
//////Ship Death Sprite
PImage[] shipDeath = new PImage [48];
int shipDeathFrame = 1;
boolean shipDeathConfirm = false;
////Menu Backgrounds
PImage MainMenu;
PImage HowToPlay;
PImage Settings;
PImage GameOver;
//--------------------------|
//Fade In
int StartFade = 255; //Start Menu Fade In
//--------------------------|
//Making The Ship
int shipW = 30;    
int shipH = 120; 
int shipX = 896; //Spaceship is in the middle of the screen
int shipY = 960 - shipH; //Spaceship is at the bottom of the screen
int shipSpeed = 10;
//--------------------------|
//Mechanics
boolean[] keys; //An Array That Allows Mutiple Keys To be Registered Into Processing For Ship Movement
////Pausing
boolean pause = false;
boolean Ppause = false;
////Others
int stage = 1; //Enemy Stages
int lives = 3; //Lives For Your Ship
int shipHitbox; //Helps With Ship Collision Detection
boolean stage1Alien = true;
boolean stage2Alien = false;
boolean stage3Alien = false;
boolean shipInvulnerability = false;
int invulnerabilityTime = 0;
int alienTypes = 50;
int preventSettings = 0;
boolean mouseControls = false;
boolean CrackedMode = false;
//--------------------------|
//Making The Bullets
int bulletW = 10; //Horizontal radius of the bullet, i.e. width
int bulletH = 15; //Vertical radius of the bullet, i.e. height
int bulletSpeed = 20;
int currentBullet = 0; //Index of the current bullet, loaded in the gun
////Making The Bullets
int[] bulletX = new int[208];
int[] bulletY = new int[208];
boolean[] bulletVisible= new boolean[208];
boolean triggerReleased = true;
//--------------------------|
//Ball Setup
int [] balls = new int[150];
int [] ballX = new int[150];
int [] ballY = new int[150];
int [] ballD = new int[150]; //Random Diameter Of Balls 
int ballSpeed = 4;
int dist; //Distance Between The Current Bullet And Ball
boolean[] ballVisible = new boolean[150];
//--------------------------|
//Distance Function For Bullet Collision
int distance (int x1, int y1, int x2, int y2) {
  return round(sqrt(pow((x1 - x2), 2) + pow((y1 - y2), 2)));
}
//Powerups
float powerupChance; //Determine When They Spawn
int powerupX; //Random X Spawn Of Powerup
int powerupY;
int powerHitbox;
int powerBulletHitbox;
boolean dropVisible = true;
////List Of Powerups
boolean secondaryGun = false;
//////Bomb = Medkit
boolean bomb = false;
boolean powerupBomb = false;
int bombFrame = 1;
PImage Bomb;
int nukeRange;
//////Minigun
boolean minigun = false;
boolean powerupMinigun = false;
PImage Minigun;
boolean minigunImmune = false;
int minigunBullets = 0;
boolean useMinigun = false;
//////Shotgun
boolean shotgun = false;
PImage Shotgun;
int shotgunPellets = 201;
boolean powerupShotgun = false;
boolean useShotgun = false;
boolean slowAliens = false;
PImage ShotgunPellet;
int slowdownTime = 0;
int resetShotgun = 0;
//-----------------------------------------------------------------------------------------------------------------------------
void setup() {
  size(1536, 960, P2D); //16:10 Aspect Ratio + GPU Rendering
  background(0);
  smooth();
  noStroke();
  rectMode(CENTER);
  colorMode(RGB);
  //--------------------------|
  //Audio Loading
  minim = new Minim(this);
  ////Sound Effects
  Windows7 = minim.loadFile("Windows 7 Boot Sound.wav");
  Pistol = minim.loadSample("8 Bit Shot.wav", 512);
  Hitmarker = minim.loadSample("Hitmarker.wav", 512);
  EnterGame = minim.loadSample("Collect Point.wav");
  Click1 = minim.loadSample("sfx_menu_move4.wav");
  Click2 = minim.loadSample("sfx_menu_select3.wav");
  SHIPGOBOOM = minim.loadFile("SHIP GO BOOM.mp3");
  PowerupExplode = minim.loadFile("sfx_exp_short_soft11.wav");
  BoomBigShaq = minim.loadFile("BoomBigShaq.mp3");
  OutOfAmmo = minim.loadFile("Out Of Ammo.wav");
  ShipHit = minim.loadSample("Ship Hit.mp3");
  Reloading = minim.loadFile("Reloading.mp3");
  oneUp = minim.loadSample("1-UP Mushroom Sound Effect.wav");
  Heartbeat = minim.loadFile("Heartbeat.mp3");
  MinigunActivate = minim.loadSample("MinigunActivate.mp3");
  SlowMotion = minim.loadFile("Slow Motion Sound.mp3");
  Lightsaber = minim.loadSample("Lightsaber.mp3");
  EquipLightsaber = minim.loadSample("Equip Lightsaber.mp3");
  UnequipLightsaber = minim.loadSample("Unequip Lightsaber.mp3");
  Tyler1End = minim.loadSample("Tyler1 End.mp3");
  ////Main Menu Music
  Danny = minim.loadFile("Minecraft - Danny (8 Bit).mp3");
  Tetris = minim.loadFile("Tetris 99 - Main Theme.mp3");
  Stars = minim.loadFile("All Star.mp3");
  DespacitoBro = minim.loadFile("Jake Paul - It's Despacito Bro.mp3");
  ////Battle Music
  Sweden = minim.loadFile("Minecraft - Sweden (Chiptune Mix).mp3");
  TetrisPiano = minim.loadFile("Tetris Theme (Piano Version).mp3");
  ShootingStars = minim.loadFile("Shooting Stars.mp3");
  //--------------------------|
  //Custom Font
  Retro = loadFont("Arcadepix-48.vlw");
  Minecraft = loadFont("MineCrafter-3-48.vlw");
  //--------------------------|
  //Images Setup
  ////Menu Backgrounds
  MainMenu = loadImage("Main Menu.png");
  HowToPlay = loadImage("How To Play.png");
  Settings = loadImage("Settings.png");
  UI = loadImage("UI.png");
  GameOver = loadImage("Game Over.png");
  ////Ships
  RetroShip = loadImage("Retro Ship.png");
  RetroShip.resize(0, 120);
  TetrisShip = loadImage("Tetris.png");
  TetrisShip.resize(0, 120);
  Star = loadImage("Star.png");
  Star.resize(0, 120);
  YouTubeShip = loadImage("YouTube Spaceship.png");
  YouTubeShip.resize(0, 120);
  ////Bullets
  defaultBullet = loadImage("Default Bullet.png");
  defaultBullet.resize(15, 15);
  TetrisBullet = loadImage("Tetris Bullet.png");
  TetrisBullet.resize(15, 15);
  StarBullet = loadImage("Star Bullet.png");
  StarBullet.resize(15, 15);
  Demonetization = loadImage("Demonetization.png");
  Demonetization.resize(15, 15);
  Lives = loadImage("Minecraft Heart.png");
  Lives.resize(90, 90);
  DeadHeart = loadImage("Dead Heart.png");
  DeadHeart.resize(90, 90);
  ////Background
  stage1A = loadImage("Stage 1 - 1.png");
  stage1B = loadImage("Stage 1 - 2.png");
  stage2A = loadImage("Stage 2 - 1.png");
  stage2B = loadImage("Stage 2 - 2.png");
  stage3A = loadImage("Stage 3 - 1.png");
  stage3B = loadImage("Stage 3 - 2.png");
  stage4A = loadImage("Stage 4 - 1.png");
  stage4B = loadImage("Stage 4 - 2.png");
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
  ////Sprites
  //////Shared explosion sprites. P2D scales them at draw time for the ship and bomb.
  for (int e = 1; e < shipDeath.length; e++) {
    shipDeath[e] = loadImage("ShipExplosion"+ str(e+1)+".png");
  }
  //--------------------------|
  //Different Enemy Types
  for (int i = 0; i < 150; i++) {
    if (i <= 50) {
      aliens[i] = loadImage("Alien 1.png");
      ballD[i] = 40;
      aliens[i].resize(40, 40);
    } else if (i > 50 && i <= 100) { 
      aliens[i] = loadImage("Alien 2.png");
      ballD[i] = 60;
      aliens[i].resize(60, 60);
    } else {
      aliens[i] = loadImage("Alien 3.png");
      ballD[i] = 80;
      aliens[i].resize(80, 80);
    }
    ////Alien Deaths
    for (int e = 1; e < alienDeath.length; e++) {
      alienDeath[e] = loadImage("AlienDeath"+ str(e+1)+".png");
      alienDeath[e].resize(70, 70);
    }
  }
  //--------------------------|
  //Powerup Images
  Bomb = loadImage("Bomb.png");
  Bomb.resize(100, 100);
  Minigun = loadImage("Minigun.png");
  Minigun.resize(100, 100);
  Shotgun = loadImage("Shotgun.png");
  Shotgun.resize(100, 100);
  ShotgunPellet = loadImage("Lightsaber.png");
  ShotgunPellet.resize(200, 200);
  //--------------------------|
  keys=new boolean[10]; //Allows For Mutiple Buttons To Be Registered At A Time In Processing 3
  keys[0]=false; //All Are False Since They're Not Pressed Yet
  keys[1]=false;
  keys[2]=false;
  keys[3]=false;
  keys[4]=false;
  keys[5]=false;
  keys[6]=false;
  keys[7]=false;
  keys[8]=false;
  keys[9]=false;
}
//-----------------------------------------------------------------------------------------------------------------------------
void draw() {
  background(0);
  if (state == 1) { //Greeting Screen
    startScreen();
    if (keyPressed == true) {
      clear();
      EnterGame.trigger();
      state = 2;
    }
  }
  //--------------------------|
  if (state == 2) { //Main Menu
    clear();
    timer = millis(); //Activate Timer For When You Start The Game
    rectMode(CORNER);
    MainMenu();
    Soundtrack();
  }
  //--------------------------|
  if (state == 3) { //How To Play
    Controls();
    Soundtrack();
  }
  //--------------------------|
  if (state == 4) { //Settings
    Settings();
    Soundtrack();
  }
  //--------------------------|
  if (state == 5) { //Playing The Game
    redrawGameField();
    //Timer To Start Game
    if (time > 0) { //Doesn't Let Anything Run When Timer Is Still Counting Down
      time = duration - (millis() - timer)/1000; //3 Second Timer
      fill(255);
      textSize(150);
      textAlign(CENTER, CENTER);
      text(time, 896, 200); //Shows Countdown On Screen
    }
    if (time <= 0) {
      moveBackground();
      shootBullets(); //Press Space To Shoot Bullets
      moveBullets();
      bulletCollision();
      shipCollision();
    }
    BulletsGameField(); //Draws Bullets On The Game Field
    resetShotgun();
    moveBalls();
    moveShip(); //Move Ship With W, A, S, D
    UI();
    powerups();
    Soundtrack();

    //For Returning Back Into The Game
    if (Ppause == true) {
      shipSpeed = 0;
      delay(1000); //1 Second Delay
      Ppause = false; //Resets It
      shipSpeed = 10;
    }
    if (keys[5]) pause = true; //Brings Up Pause Menu
    if (pause == true) pause();
  }
  //--------------------------|
  if (state == 6) {
    gameOver();
    Soundtrack();
  }
}
//-----------------------------------------------------------------------------------------------------------------------------
void keyPressed() {
  //Move The Ship Left And Right
  if (mouseControls == false) {
    if (key == 'd' || key == 'D') keys[0]=true; //Move Left
    else if (key == 'a' || key == 'A')  keys[1]=true; //Move Right
    else if (key == 'w' || key == 'W')  keys[2]=true; //Move Up
    else if (key == 's' || key == 'S')  keys[3]=true; //Move Down
    //Shoot bullets when SPACE BAR is pressed
    else if (key == ' ') keys[4]=true;
    //Brings Up Pause Menu
  } 
  if (key == 'p' || key == 'P') keys[5]=true;
  if (key == 'r' || key == 'R') keys[7] = true; //Reloading Gun
  if (key == 'q' || key == 'Q') keys[8] = true; //Switch Gun Modes To Secondary
  if (key == 'e' || key == 'E') keys[9] = true; //Switch Gun Modes To Default
}
//-----------------------------------------------------------------------------------------------------------------------------
void keyReleased() {
  if (mouseControls == false) {
    if (key == 'd' || key == 'D') keys[0]=false;
    else if (key == 'a' || key == 'A') keys[1]=false;
    else if (key == 'w' || key == 'W')  keys[2]=false; //Move Up
    else if (key == 's' || key == 'S')  keys[3]=false; //Move Down
    else if (key == ' ') keys[4]=false;
  }
  if (key == 'p' || key == 'P') keys[5]=false;
  if (key == 'r' || key == 'R') keys[7]=false;
  if (key == 'q' || key == 'Q') keys[8]=false;
  if (key == 'e' || key == 'E') keys[9] = false; //Switch Gun Modes To Default
}
//-----------------------------------------------------------------------------------------------------------------------------
//Mouse Controls Option
void mousePressed() {
  if (mouseControls == true) keys[6] = true;
}
void mouseReleased() {
  if (mouseControls == true) keys[6] = false;
}
