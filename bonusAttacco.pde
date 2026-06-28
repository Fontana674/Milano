public class BonusAttacco{
  float x;
  float y;
  float rigenerazione;
  float ttl;
  float dim;
  PImage sprite;
  float ttlCheck;
  
  public BonusAttacco(){
    this.x=random(70, width-70);
    this.y=random(70, height-70);
    this.ttl=frameRate*6;
    this.rigenerazione=20;
    this.dim=60;
    this.ttlCheck=0;
    this.sprite=loadImage("bonusAttacco.png");
  }
  
  public void show(){
    image(sprite, this.x,this.y, this.dim,this.dim);
  }
}
