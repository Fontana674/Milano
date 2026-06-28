public class Prot {
  float x;
  float y;
  float dim;
  float hp;
  float hpMax;
  PImage sprite;
  int collisionePlayer;
  int collisionePlayerCheck=0;
  boolean bonusAttacco;
  public Prot() {
    this.sprite=loadImage("spriteProt.png");
    this.x=width/2;
    this.y=height/2;
    this.dim=100;
    this.hpMax=100;
    this.hp=hpMax;
    this.collisionePlayer=60;
    this.bonusAttacco=false;
  }

  public void show() {
    this.collisionePlayerCheck++;
    image(this.sprite, this.x, this.y, this.dim, this.dim);
    if(this.hp<hpMax) this.hp+=0.01;
  }
  public void update() {
    this.show();
  }
}
