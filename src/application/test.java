package application;
import metier.Compteur;

System.out.println("test dev");
public class test {
	public static void main(String[] args) {
		Compteur c=new Compteur(0);
		c.inc(10);
		c.dec(5);
		c.dec(4);
		c.inc(15);
		c.dec(3);
		c.dec(80);
	}
}
