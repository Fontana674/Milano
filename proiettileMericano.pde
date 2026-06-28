public class ProiettileMericano {
  float x;
  float y;
  float vx;
  float vy;
  float dim;
  PImage sprite;
  int ttl;
  int ttlCheck=0;
  float danno;

  public ProiettileMericano(Mericano prot) {
    this.x=prot.x;
    this.y=prot.y;
    this.ttl=300;
    this.dim=35;
    this.danno=10;
    this.sprite=loadImage("proiettileMericano.png");

    //calcolo vx e vy
    if (abs(this.x-p.x)>abs(this.y-p.y)) {
      this.vx=8;
      this.vy=abs(p.y-this.y)/(abs(p.x-this.x)/vx);
      if (this.y-p.y>0) vy*=-1;
      if (this.x-p.x>0) vx*=-1;
    } else {
      this.vy=8;
      this.vx=abs(p.x-this.x)/(abs(p.y-this.y)/vy);
      if (this.x-p.x>0) vx*=-1;
      if (this.y-p.y>0) vy*=-1;
    }
  }




  void show() {
    fill(150);
    image(this.sprite, this.x, this.y, this.dim, this.dim);
    ttlCheck++;
  }

  void move() {
    this.x+=vx;
    this.y+=vy;
  }

  void update() {
    this.show();
    this.move();
  }
}
