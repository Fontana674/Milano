Prot p;
Comandi c;
Proiettili pr;
Entita n;
BarraHp bHp;
int punti=0;
boolean play=false;
PImage milano;
PImage playImage;

void setup() {
  surface.setSize(displayWidth-200, displayHeight-200);
  surface.setResizable(true);
  surface.setLocation(0,0);
  imageMode(CENTER);
  p=new Prot();
  c=new Comandi();
  pr=new Proiettili();
  n=new Entita();
  bHp=new BarraHp();
  fill(255);
  milano=loadImage("milano.png");
  playImage=loadImage("play.png");
}

void draw() {
  //main menu
  if(play==false){
    background(255);
    image(playImage, width/2, height/2, 100,100);
    image(milano, width/2, 200, width/2, height/5);
    return;
  }
  if (c.esc==true) {
    textSize(64);
    textAlign(CENTER);
    fill(0, 150, 200);
    text("PAUSE", width/2, height/2);
  } else {
    background(255);
    pr.show();
    p.update();
    c.comanda(p);
    n.update();
    textSize(20);
    fill(0);
    text(punti, 50, 50);
    bHp.update();

    if (p.hp<0) {
      bHp.update();
      textSize(64);
      textAlign(CENTER);
      fill(255, 0, 0);
      text("GAME OVER", width/2, height/2);
      noLoop();
    }
  }
}
