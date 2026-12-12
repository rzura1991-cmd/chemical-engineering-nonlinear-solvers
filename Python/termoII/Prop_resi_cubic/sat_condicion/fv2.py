# -*- coding: utf-8 -*-
"""
Created on Fri Jan 20 20:45:22 2017

@author: RAZZ
"""

import os
    

def ffz(z,*cof):  #funcion que se ocupara para la obtencion del factor de compresibilidad con las ede
    fact1=cof[0]; fact2=cof[1]; fact3=cof[2];
    fun=z**3+fact1*z**2+fact2*z+fact3
    return fun

def dffz(z,*cof): #en el metodo de newton, funcion que servira como la derivada de ffz(z)
    fact1=cof[0]; fact2=cof[1]
    fun=3*z**2+2*fact1*z+fact2
    return fun       


def fv2(t,tc,p,pc,opn,r_prin,arg):
    
    #print(r_prin)
    os.chdir(r_prin)
    r = os.path.abspath("..\..\Metodos_numericos"); 
    #print(r)    
    os.chdir(r)
    from rootNewton_cubic2 import rootNewton_cubic2    
    
    #condiciones reducidas
    tr=t/tc
    pr=p/pc

    #constantes adimensionales

    if arg is None:    
        if opn=="A":
            alf=1
            ome=1/8
            psi=27/64
            sig=0
            epsi=0
        elif opn=="B":
            alf=tr**-0.5
            ome=0.08664
            psi=0.42748
            sig=1
            epsi=0
    else:
        if opn=="C":
            fac=arg
            facf=0.48+1.574*fac-0.176*fac**2
            alf=(1+facf*(1-tr**0.5))**2
            ome=0.08664
            psi=0.42748
            sig=1
            epsi=0
        elif opn=="D":
            fac=arg; #print(arg); print(fac)
            facf=0.37464+1.5422*fac-0.26992*fac**2
            alf=(1+facf*(1-tr**0.5))**2
            ome=0.0778; #print(ome)
            psi=0.45724
            sig=1+2**0.5
            epsi=1-2**0.5
    
    
    tol=0.00001
    imax=100;
      
    bet=ome*pr/tr
    q=psi*alf/(ome*tr)
        
#    print("linea 74")    
#    print(tr)    
#    print(alf)    
#    print(q)
        
    if t<tc:
        z0v=1; z0l=bet
        
        fact1=epsi*bet+sig*bet-1-bet
        fact2=epsi*sig*bet**2-epsi*bet-sig*bet-epsi*bet**2-sig*bet**2+q*bet
        fact3=-epsi*sig*bet**2-epsi*sig*bet**3-q*bet**2
        cof=(fact1,fact2,fact3)
        #print(cof)
                   
        vm1=rootNewton_cubic2(z0v,ffz,dffz,cof,tol,imax,store=False)
        zv=vm1[1]
               
        vm2=rootNewton_cubic2(z0l,ffz,dffz,cof,tol,imax,store=False)
        zl=vm2[1]
                            
        lz=[zv,zl,bet,q,sig,epsi]               
                                                
                                     
    else: #en el caso de que no se desee obtener el factor de compresibilidad y volumen de liquido saturado        
        z0v=1;        
        fact1=epsi*bet+sig*bet-1-bet
        fact2=epsi*sig*bet**2-epsi*bet-sig*bet-epsi*bet**2-sig*bet**2+q*bet
        fact3=-epsi*sig*bet**2-epsi*sig*bet**3-q*bet**2
        cof=(fact1,fact2,fact3)
                            
        #print("linea 221 rootNewton_cubic2 %f" % z0); print(cof); print(tol); print(imax)
        vm=rootNewton_cubic2(z0v,ffz,dffz,cof,tol,imax,store=False)        
        zv=vm[1]                                                                   
        
        lz=[zv,bet,q,sig,epsi]          
         
    return lz                      


#r_prin=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoI\calculo_fact_compresib")
#t=350;tc=425.1; p=9.4573; pc=37.96; opn="D"; op=3; op_extra=1; fac=0.2
#zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)
#print(zcat)


