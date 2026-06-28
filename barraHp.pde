public class BarraHp{
  float x;
  float y;
  float h;
  float l;
  float l2;
  
  public BarraHp(){
    this.x=width/2-150;
    this.y=64;
    this.h=30;
    this.l=300;
    this.l2=this.l;
  }
  
  void show(){
    this.l2=300*p.hp/p.hpMax;
    rectMode(CORNER);
    stroke(255,0,0);
    fill(255,0,0);
    this.x=width/2-150;
    rect(this.x,this.y,this.l,this.h);
    stroke(0,255,0);
    fill(0,255,0);
    if(l2<0) l2=0;
    rect(this.x,this.y,this.l2,this.h);
  }
  void update(){
    this.show(); 
  }
}
