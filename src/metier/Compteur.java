package metier;

public class Compteur {
	private int val;
	public Compteur(int v) {
		this.val=v;	}
	public int getval() {
		return this.val;
	}
	public void setval(int v) {
		this.val=v;
	}
	public void inc(int v) {
		this.val+=v;
	}
	public void dec(int v) {
		this.val-=v;
	}
	@Override
	public String toString() {
		return "val is "+this.val;
	}
	
}
	
