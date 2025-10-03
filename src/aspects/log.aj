package aspects;
import metier.Compteur;
public aspect log {
    //pointcut LogOperation(Compteur c):call(void metier.Compteur.inc(int))&&target(c);
    
   // before(Compteur c):LogOperation(c){System.out.println("Before incrementation: \n"+c);}
    
   // after(Compteur c):LogOperation(c){System.out.println("After incrementation:\n"+c);}
    
   // pointcut LogOperation2(Compteur c):call(void metier.Compteur.dec(int))&&target(c);
    
   // before(Compteur c):LogOperation2(c){System.out.println("Before decrementation\n:"+c);}
    
   // after(Compteur c):LogOperation2(c){System.out.println("After decrementation:\n"+c);}
	pointcut LogOperation3(Compteur c, int value): 
        execution(void metier.Compteur.inc(int)) && target(c) && args(value);

    void around(Compteur c, int value) : LogOperation3(c, value) {
        System.out.println("Before incrementation: \n" + c);
        proceed(c,value);  
        System.out.println("After incrementation: \n" + c);
    }

    pointcut LogOperation4(Compteur c, int value): 
        execution(void metier.Compteur.dec(int)) && target(c) && args(value);

    void around(Compteur c, int value) : LogOperation4(c, value) {
    	if(value<c.getval()) {
        System.out.println("Before decrementation: \n" + c);
        proceed(c,value); 
        System.out.println("After decrementation: \n" + c);
    	}else {
    		throw new RuntimeException("pas impossible");
    	}
    }
}

