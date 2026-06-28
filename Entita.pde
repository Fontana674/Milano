public class Entita {
  ArrayList<Follower> followers;
  ArrayList<Mericano> mericani;
  ArrayList<Maranza> maranza;
  Cura cur;
  float ttlCheckCur;
  BonusAttacco bonusAttacco;
  float ttlCheckBon;

  public Entita() {
    followers=new ArrayList<>();
    mericani=new ArrayList<>();
    maranza=new ArrayList<>();
  }

  void spawn() {
    if (int(random(200))==5) this.followers.add(new Follower());
    if (int(random(600))==5) this.mericani.add(new Mericano());
    if (int(random(1500))==5 && punti>=300) this.maranza.add(new Maranza());
    if (int(random(1500))==5 && punti>=100 && cur==null) this.cur=new Cura();
    if (int(random(2000))==5 && punti>=150 && bonusAttacco==null) this.bonusAttacco=new BonusAttacco();
  }


  void show() {
    for (int i=0; i<this.followers.size(); i++) {
      this.followers.get(i).update();
      if (0>=this.followers.get(i).hp) {
        punti+=10*followers.get(i).special;
        this.followers.remove(i);
        i--;
      }
    }

    for (int i=0; i<this.mericani.size(); i++) {
      this.mericani.get(i).update();
      if (0>=this.mericani.get(i).hp) {
        this.mericani.remove(i);
        i--;
        punti+=15;
      }
    }
    for (int i=0; i<this.maranza.size(); i++) {
      this.maranza.get(i).update();
      if (0>=this.maranza.get(i).hp) {
        this.maranza.remove(i);
        i--;
        punti+=50;
      }
    }
    if (cur!=null) {
      cur.show();
      if (dist(p.x, p.y, this.cur.x, this.cur.y)<this.cur.dim/2+p.dim/2-10) {
        p.hp+=this.cur.rigenerazione;
        this.cur=null;
        if (p.hp>100) p.hp=100;
      } else {
        this.cur.ttlCheck++;
        if (this.cur.ttlCheck>this.cur.ttl) this.cur=null;
      }
    }

    if (this.bonusAttacco!=null) {
      this.bonusAttacco.show();
      if (dist(p.x, p.y, this.bonusAttacco.x, this.bonusAttacco.y)<this.bonusAttacco.dim/2+p.dim/2-10) {
        p.bonusAttacco=true;
        this.bonusAttacco=null;
        pr.tempFrameCountBonus=frameCount+frameRate*7;
      } else {
        this.bonusAttacco.ttlCheck++;
        if (this.bonusAttacco.ttlCheck>this.bonusAttacco.ttl) this.bonusAttacco=null;
      }
    }
  }
  void update() {
    this.spawn();
    this.show();
  }
}
