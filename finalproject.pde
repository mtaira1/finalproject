float t = 0;
PImage bug;

void setup() {
  size(450, 800);
  background(200, 240, 120);

  bug = loadImage("caterpillar_transparent.png");
  bug.resize(90, 90);
}

void draw() {
  // soft green fade
  noStroke();
  fill(200, 240, 120, 8);
  rect(0, 0, width, height);

  // living leaf pattern
  drawLeafPattern();

  // blue trail from caterpillar tail
  noStroke();
  fill(140, 220, 255, 120);
  ellipse(mouseX - 70, mouseY + 15, 34, 34);

  // caterpillar
  image(bug, mouseX - 45, mouseY - 45);

  t += 0.01;
}

void drawLeafPattern() {
  strokeWeight(0.7);

  for (int i = 0; i < 12; i++) {
    float x = noise(i * 10, t) * width;
    float y = noise(i * 20, t + 50) * height;

    float angle = noise(i, t) * TWO_PI;
    float len = noise(i + 30, t) * 90;

    stroke(
      random(150, 210),
      random(210, 255),
      random(80, 150),
      45
    );

    line(x, y, x + cos(angle) * len, y + sin(angle) * len);
  }
}

void mousePressed() {
  println(mouseX, mouseY);
}
