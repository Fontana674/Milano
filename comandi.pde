public class Comandi {
  boolean up;
  boolean down;
  boolean right;
  boolean left;
  boolean upS;
  boolean downS;
  boolean rightS;
  boolean leftS;
  boolean esc;
  
  public Comandi() {
    this.up=false;
    this.down=false;
    this.right=false;
    this.left=false;
    this.esc=false;
  }
  public void comanda(Prot p){
    if(up && p.y>0) p.y-=5;
    if(down && p.y<height) p.y+=5;
    if(right && p.x<width) p.x+=5;
    if(left && p.x>0) p.x-=5;
  }
}

void keyPressed() {
  if (key == 'w' || key == 'W') c.up = true;
  if (key == 's' || key == 'S') c.down = true;
  if (key == 'd' || key == 'D') c.right = true;
  if (key == 'a' || key == 'A') c.left = true;
  
  if (keyCode == UP)    c.upS = true;
  if (keyCode == DOWN)  c.downS = true;
  if (keyCode == RIGHT) c.rightS = true;
  if (keyCode == LEFT)  c.leftS = true;
  if (key == ESC){
    key=0;
    c.esc = !c.esc;
  }
}
 
void keyReleased() {
  if (key == 'w' || key == 'W') c.up = false;
  if (key == 's' || key == 'S') c.down = false;
  if (key == 'd' || key == 'D') c.right = false;
  if (key == 'a' || key == 'A') c.left = false;
  
  if (keyCode == UP)    c.upS = false;
  if (keyCode == DOWN)  c.downS = false;
  if (keyCode == RIGHT) c.rightS = false;
  if (keyCode == LEFT)  c.leftS = false;
}

void mouseClicked(){
  if(play==false && dist(mouseX,mouseY, width/2, height/2)<80){
    play=true;
  }
  
}
