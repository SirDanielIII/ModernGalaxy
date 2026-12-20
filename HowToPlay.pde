void Controls() {
  imageMode(CORNER);
  image(HowToPlay, 0, 0); //Was Too Lazy To Program Everything In :D
  //--------------------------|
  //Back Button
  textAlign(CENTER, CENTER);
  rectMode(CORNERS);
  noFill();
  stroke(255);
  strokeWeight(5);
  rect(20, 20, 75, 75);
  fill(255);
  textSize(45);
  text("<-", 50, 50);
  if (mouseX >= 20 && mouseX <= 95 && mouseY <= 75 && mouseY >= 20) {
    stroke(100, 255, 255);
    noFill();
    if (mousePressed == true) {
      Click2.trigger();
      if (pause == false) {
        state = 2;
      } else if (pause == true) state = 5;
    }
    rect(20, 20, 75, 75);
    text("<-", 50, 50);
    noStroke();
  }
}
