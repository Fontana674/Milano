public class Proiettili{
  
  int delay=30;
  int delayCheck=0;
  float tempFrameCountBonus;
  ArrayList <Proiettile> proiettili;
  public Proiettili() {
     proiettili=new ArrayList <>();
     tempFrameCountBonus=0;
  }
  
  public void show(){
    delayCheck++;
    if ((c.upS || c.downS || c.leftS || c.rightS ) && (delayCheck>delay) && p.bonusAttacco==false){
      this.proiettili.add(new Proiettile(p, c));
      delayCheck=0;
    }
    else if ((c.upS || c.downS || c.leftS || c.rightS ) && (delayCheck>delay) && p.bonusAttacco==true){
      this.proiettili.add(new Proiettile(p, c, 1));
      delayCheck=0;
      if(frameCount>this.tempFrameCountBonus) p.bonusAttacco=false;
    }
    for (int i=0; i<this.proiettili.size(); i++){
      proiettili.get(i).update();
      proiettili.get(i).ttlCheck++;
      if(proiettili.get(i).ttlCheck>proiettili.get(i).ttl){
       proiettili.remove(i);
       i--;
      }
    }
  }
}
