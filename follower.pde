public class Follower {
  float x;
  float y;
  float vx;
  float vy;
  PImage sprite;
  float hp;
  float maxHp;
  float dim;
  float danno;
  //special
  int special;
  boolean muori;
  float xMuori;
  float yMuori;
  int probSpecial;
  
  public Follower() {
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

    this.maxHp=40;
    this.hp=this.maxHp;
    this.dim=70;
    this.danno=random(10, 20);
    this.sprite=loadImage("Follower.png");
    this.probSpecial=5;
    if(punti>500) probSpecial=3;
    
        //special
    this.special=1;
    if((int(random(probSpecial)))==2 && punti>100){
      this.special=3;
      this.maxHp=15;
      this.hp=this.maxHp;
      this.sprite=loadImage("followerSpecial.png");
    }
  }




  void show() {
    image(this.sprite, this.x, this.y, this.dim, this.dim);
    
    //special morto
    if(this.muori){
     this.hp--;
     image(loadImage("esplosione.png"), this.xMuori, this.yMuori);
    }
  }
  void move() {
    this.x+=vx;
    this.y+=vy;
  }
  void follow() {
    if (this.x-p.x>0) this.vx=random(1, 2.5)*-1*this.special;
    else if (this.x-p.x<0) this.vx=random(1, 2.5)*this.special;
    if (this.y-p.y>0) this.vy=random(1, 2.5)*-1*this.special;
    else if (this.y-p.y<0) this.vy=random(1, 2.5)*this.special;
  }
  void update() {
    this.collisione();
    this.follow();
    this.move();
    this.show();
  }


  void collisione() {
    if (dist(this.x, this.y, p.x, p.y)<(this.dim/2+p.dim/2) && p.collisionePlayerCheck>p.collisionePlayer) {
      p.hp-=this.danno;
      p.collisionePlayerCheck=0;
      
      
      //special
      if(this.special==3){
        this.hp=11;
        this.muori=true;
        this.xMuori=this.x;
        this.yMuori=this.y;
      }
    }
    for (int i=0; i<pr.proiettili.size(); i++) {
      if (dist(this.x, this.y, pr.proiettili.get(i).x, pr.proiettili.get(i).y)<(this.dim/2+pr.proiettili.get(i).dim/2)) {
        this.hp-=pr.proiettili.get(i).danno;
        pr.proiettili.remove(i);
      }
    }
  }
}
