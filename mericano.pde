public class Mericano {
  float x;
  float y;
  float vx;
  float vy;
  float dim;
  float maxHp;
  float hp;
  float danno;
  PImage sprite;
  ArrayList<ProiettileMericano> proiettiliM;
  float delay;
  float delayCheck=0;

  public Mericano() {
    proiettiliM=new ArrayList<>();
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

    this.maxHp=30;
    this.hp=this.maxHp;
    this.dim=60;
    this.danno=10;
    this.sprite=loadImage("mericano.png");
    this.delay=150;
  }

  void gestisciProiettile() {
    delayCheck++;
    for (int i=0; i<this.proiettiliM.size(); i++) {
      this.proiettiliM.get(i).update();
      this.proiettiliM.get(i).ttlCheck++;
      if (this.proiettiliM.get(i).ttlCheck>proiettiliM.get(i).ttl) {
        proiettiliM.remove(i);
        i--;
        continue;
      }

      if (dist(this.proiettiliM.get(i).x, this.proiettiliM.get(i).y, p.x, p.y)<(this.proiettiliM.get(i).dim/2+p.dim/2)) {
        p.hp-=this.danno;
        this.proiettiliM.remove(i);
        i--;
        continue;
      }
    }
    if (delayCheck>=delay) {
      this.proiettiliM.add(new ProiettileMericano(this));
      this.delayCheck=0;
    }
  }

  void show() {
    fill(150);
    image(this.sprite, this.x, this.y, this.dim, this.dim);
  }

  void follow() {
    if (this.x-p.x>0) this.vx=random(1, 2.5)*-1;
    else if (this.x-p.x<0) this.vx=random(1, 2.5);
    if (this.y-p.y>0) this.vy=random(1, 2.5)*-1;
    else if (this.y-p.y<0) this.vy=random(1, 2.5);
    if (dist(this.x, this.y, p.x, p.y)<300) {
      vx=0;
      vy=0;
    }
  }

  void muovi() {
    this.x+=vx;
    this.y+=vy;
  }
  public void collisione() {
    for (int i=0; i<pr.proiettili.size(); i++) {
      if (dist(this.x, this.y, pr.proiettili.get(i).x, pr.proiettili.get(i).y)<(this.dim/2+pr.proiettili.get(i).dim/2)) {
        this.hp-=pr.proiettili.get(i).danno;
        pr.proiettili.remove(i);
        i--;
      }
    }
  }
  void update() {
    this.gestisciProiettile();
    this.collisione();
    this.follow();
    this.muovi();
    this.show();
  }
}
