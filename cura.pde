public class Cura{
  float x;
  float y;
  float rigenerazione;
  float ttl;
  float ttlCheck;
  float dim;
  PImage sprite;
  public Cura(){
    this.x=random(70, width-70);
    this.y=random(70, height-70);
    this.ttl=frameRate*6;
    this.rigenerazione=20;
    this.dim=55;
    this.sprite=loadImage("cura.png");
    this.ttlCheck=0;
  }
  
  public void show(){
    image(sprite, this.x,this.y, this.dim,this.dim);
  }
}
