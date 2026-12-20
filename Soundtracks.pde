void Soundtrack() { //Controls The Background Music
  ////----------------------------------------------------------------------------------------------------------------------
  ////Actually Playing The Music
  if (pause == false) {
    if (state == 2 || state == 3 || state == 4) { //Plays Main Menu Music Only
      if (CurrentSong == 1) { //Modern Galaxy
        Tetris.pause();
        Stars.pause();
        DespacitoBro.pause();

        Sweden.pause();
        TetrisPiano.pause();
        ShootingStars.pause();

        if (!Danny.isPlaying()) {
          Danny.rewind();
          Danny.play();
        }
      }
      if (CurrentSong == 2) { //Epic Tetris
        Danny.pause();
        Stars.pause();
        DespacitoBro.pause();

        Sweden.pause();
        TetrisPiano.pause();
        ShootingStars.pause();

        if (!Tetris.isPlaying()) {
          Tetris.rewind();
          Tetris.play();
        }
      }
      if (CurrentSong == 3) { //Meme Soundtrack
        Danny.pause();
        Tetris.pause();
        DespacitoBro.pause();

        Sweden.pause();
        TetrisPiano.pause();
        ShootingStars.pause();

        if (!Stars.isPlaying()) {
          Stars.rewind();
          Stars.play();
        }
      }
      if (CurrentSong == 4) { //YouTube Mode
        Danny.pause();
        Tetris.pause();
        Stars.pause();

        Sweden.pause();
        TetrisPiano.pause();
        ShootingStars.pause();

        if (!DespacitoBro.isPlaying()) {
          DespacitoBro.rewind();
          DespacitoBro.play();
        }
      }
    }
  }

  ////----------------------------------------------------------------------------------------------------------------------

  if (state == 5 || pause == true && state == 4) {
    if (CurrentSong == 1) { //Danny
      Danny.pause();
      Tetris.pause();
      Stars.pause();
      DespacitoBro.pause();

      TetrisPiano.pause();
      ShootingStars.pause();
      DespacitoBro.pause();
      if (!Sweden.isPlaying()) {
        Sweden.rewind();
        Sweden.play();
      }
    } 
    if (CurrentSong == 2) { //Epic Tetris
      Danny.pause();
      Tetris.pause();
      Stars.pause();
      DespacitoBro.pause();

      Sweden.pause();
      ShootingStars.pause();
      DespacitoBro.pause();
      if (!TetrisPiano.isPlaying()) {
        TetrisPiano.rewind();
        TetrisPiano.play();
      }
    }      
    if (CurrentSong == 3) { //Star Memes
      Danny.pause();
      Tetris.pause();
      Stars.pause();
      DespacitoBro.pause();

      Sweden.pause();
      TetrisPiano.pause();
      DespacitoBro.pause();
      if (!ShootingStars.isPlaying()) {
        ShootingStars.rewind();
        ShootingStars.play();
      }
    }
    if (CurrentSong == 4) { //YouTube Mode
      Danny.pause();
      Tetris.pause();
      Stars.pause();

      Sweden.pause();
      TetrisPiano.pause();
      ShootingStars.pause();
      if (!DespacitoBro.isPlaying()) {
        DespacitoBro.rewind();
        DespacitoBro.play();
      }
    }
  }

  ////----------------------------------------------------------------------------------------------------------------------

  if (state == 6) {
    Danny.pause();
    TetrisPiano.pause();
    ShootingStars.pause();
    DespacitoBro.pause();
  }
}
