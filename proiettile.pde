public class Proiettile {

  float x;
  float y;
  float vx;
  float vy;
  float dim;
  float danno;
  int ttl = 160;
  int ttlCheck = 0;
  PImage sprite;


  public Proiettile(Prot p, Comandi c) {

    this.x = p.x;
    this.y = p.y;
    this.dim = 50;
    this.danno = 10;
    this.sprite = loadImage("proiettile.png");
    // Colpo critico (1 su 20)
    if (int(random(20)) == 0) {
      this.danno *= 100;
      this.sprite = loadImage("critico.png");
    }

    if (c.upS)    vy = -10;
    if (c.downS)  vy = 10;
    if (c.leftS)  vx = -10;
    if (c.rightS) vx = 10;
    if(c.rightS && c.leftS) vx=10;
    if(c.downS && c.upS) vy=-10;
  }
  
  public Proiettile(Prot p, Comandi c, int a) {

    this.x = p.x;
    this.y = p.y;
    this.dim = 60;
    this.danno = 30;
    this.sprite = loadImage("proiettileMericano.png");
    // Colpo critico (1 su 20)
    if (int(random(20)) == 0) {
      this.danno = 300;
      this.sprite = loadImage("proiettileMericanoCritico.png");
    }

    if (c.upS)    vy = -15;
    if (c.downS)  vy = 15;
    if (c.leftS)  vx = -15;
    if (c.rightS) vx = 15;
    if(c.rightS && c.leftS) vx=15;
    if(c.downS && c.upS) vy=-15;
  }

  void update() {
    this.move();
    this.show();
  }

  void move() {
    this.x += vx;
    this.y += vy;
  }

  void show() {
    imageMode(CENTER);
    image(sprite, x, y, dim, dim);
  }
}
