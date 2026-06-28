public class Maranza {
  float x;
  float y;
  float vx=0;
  float vy=0;
  PImage sprite;
  float dim;
  float maxHp;
  float hp;
  float danno;
  float angolo=0;
  PImage spriteColtello;
  float kx;
  float ky;
  float offsetY;
  
  
  public Maranza() {
    int r=int(random(4));
    switch (r) {
    case 0:
      this.x=0;
      this.y=random(height);
      break;

      case (1):
      this.x=random(width);
      this.y=height;
      break;

      case (2):
      this.x=random(width);
      this.y=0;
      break;

      case (3):
      this.x=width;
      this.y=random(height);
      break;
    }



    this.dim=80;
    this.maxHp=30;
    this.hp=20;
    this.danno=25;
    this.sprite=loadImage("maranza.png");
    this.spriteColtello=loadImage("coltello.png");
  }

  void muovi() {
    this.x+=vx;
    this.y+=vy;
  }


  void insegui() {
    if (this.x-p.x>10 && vx>-10) vx-=0.2;
    if (this.x-p.x<-10 && vx<10) vx+=0.2;
    if (this.y-p.y>10 && vy>-10) vy-=0.2;
    if (this.y-p.y<-10 && vx<10) vy+=0.2;
  }





  void show() {
    //image(this.sprite, this.x, this.y, this.dim, this.dim);
    push();
    translate(this.x, this.y);
    rotate(angolo);
    imageMode(CENTER);
    image(this.sprite, 0, 0, this.dim, this.dim);
    image(this.spriteColtello, 0, -this.dim+10+15, 15, 50);
    pop();
    angolo+=0.02;

    offsetY = -this.dim+20;

    this.kx=-offsetY*sin(angolo)+this.x;
    this.ky=offsetY*cos(angolo)+this.y;
    
  }

  void collisione() {
    if (dist(kx, ky, p.x, p.y)+10<(5+p.dim/2) && p.collisionePlayerCheck>p.collisionePlayer) {
      p.hp-=this.danno;
      p.collisionePlayerCheck=0;
    }
    for (int i=0; i<pr.proiettili.size(); i++) {
      if (dist(this.x, this.y, pr.proiettili.get(i).x, pr.proiettili.get(i).y)<(this.dim/2+pr.proiettili.get(i).dim/2)) {
        this.hp-=pr.proiettili.get(i).danno;
        pr.proiettili.remove(i);
      }
    }
  }




  void update() {
    this.show();
    this.collisione();
    this.insegui();
    this.muovi();
  }
}
