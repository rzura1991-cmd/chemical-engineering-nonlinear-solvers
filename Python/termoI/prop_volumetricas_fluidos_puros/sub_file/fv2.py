# -*- coding: utf-8 -*-
"""
Created on Fri Jan 20 20:45:22 2017

@author: RAZZ
"""

import os

def fcg(z,*dat): #funcion que se ocupara para la correlacion del tercer coeficiente de virial
    pr=dat[0]; tr=dat[1]; Bs=dat[2]; Cs=dat[3]
    facpt=pr/tr
    
    fun=z-1-Bs*facpt/z-Cs*(facpt/z)**2
    return fun

def dfcg(z,*dat): #funcion que se ocupara para la correlacion del tercer coeficiente de virial
    pr=dat[0]; tr=dat[1]; Bs=dat[2]; Cs=dat[3]
    facpt=pr/tr    
    
    fun=1+Bs*facpt/(z**2)-2*Cs*(facpt/z)**3
    return fun        

def ffz(z,*cof):  #funcion que se ocupara para la obtencion del factor de compresibilidad con las ede
    fact1=cof[0]; fact2=cof[1]; fact3=cof[2];
    fun=z**3+fact1*z**2+fact2*z+fact3
    return fun

def dffz(z,*cof): #en el metodo de newton, funcion que servira como la derivada de ffz(z)
    fact1=cof[0]; fact2=cof[1]
    fun=3*z**2+2*fact1*z+fact2
    return fun       


def fv2(t,tc,p,pc,op,opn,op_extra,r_prin,arg):
#    print("hola")
    
    #print(r_prin)
    os.chdir(r_prin)
    r = os.path.abspath("..\..\Metodos_numericos"); 
    #print(r)    
    os.chdir(r)
    from rootNewton_cubic2 import rootNewton_cubic2
    from rootRegulaFA2p2 import rootRegulaFA2        
    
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
        elif opn=="E":
            fac=arg
            B0=0.083-0.422/(tr**1.6)
            B1=0.139-0.172/(tr**4.2)
            Bs=B0+fac*B1
    
            C0=0.01407+0.02432/tr-0.00313/(tr**10.5)
            C1=-0.02676+0.05539/(tr**2.7)-0.00242/(tr**10.5)
            Cs=C0+fac*C1
            
            dat=(pr,tr,Bs,Cs)     

    z0=1;
    tol=0.00001
    imax=100;

    if opn=="E": #se define un if para manejar las ecuaciones de la correlación generalizada del tercer
                #coeficiente de virial
        if op==1 or op==3: #controla a las opciones del metodo de Regula Falsi y de Newton
            
            if op==1:            
                h=0.0005;
                vm=rootRegulaFA2(z0,fcg,dat,h,tol,imax,r_prin,store=False)
                lz=vm[1]
                
            else: 
                vm=rootNewton_cubic2(z0,fcg,dfcg,dat,tol,imax,store=False)
                lz=vm[1]                          
            
        else: #unicamente trata del metodo de sustitucion sucesiva
            facpt=pr/tr
            z=1+Bs*facpt/z0+Cs*(facpt/z0)**2


            facpt=pr/tr
            z=1+Bs*facpt/z0+Cs*(facpt/z0)**2

            dif=abs(z-z0)
    
            while(dif>0.00001):
                z0=z
                facpt=pr/tr
                z=1+Bs*facpt/z0+Cs*(facpt/z0)**2
                dif=abs(z-z0)
            lz=z

    else: #aqui se manejarn las ecuaciones cubicas de estado únicamente
        bet=ome*pr/tr
        q=psi*alf/(ome*tr)
        
        if op_extra==1:
            z0v=1; z0l=bet
        
            if op==1 or op==3: #controla las opciones de los metodos de Regula Falsi y de Newton
                fact1=epsi*bet+sig*bet-1-bet
                fact2=epsi*sig*bet**2-epsi*bet-sig*bet-epsi*bet**2-sig*bet**2+q*bet
                fact3=-epsi*sig*bet**2-epsi*sig*bet**3-q*bet**2
                cof=(fact1,fact2,fact3)
                #print(cof)
                
                if op==1:
                   h=0.0005;
                   #print(h)
                   vm1=rootRegulaFA2(z0v,ffz,cof,h,tol,imax,r_prin,store=False)
                   #print(vm1)
                   zv=vm1[1]; #print(zv)
               
                   vm2=rootRegulaFA2(z0l,ffz,cof,h,tol,imax,r_prin,store=False)
                   zl=vm2[1]; #print(zl)  
               
                   
                   lz=[zv,zl,bet,q,sig,epsi]
                   
                else: 
                   vm1=rootNewton_cubic2(z0v,ffz,dffz,cof,tol,imax,store=False)
                   zv=vm1[1]
               
                   vm2=rootNewton_cubic2(z0l,ffz,dffz,cof,tol,imax,store=False)
                   zl=vm2[1]
               
                   
                   lz=[zv,zl,bet,q,sig,epsi]               
                                  
        
            else: #unicamente trata del metodo de sustitución sucesiva
                fracv=(z0v-bet)/((z0v+epsi*bet)*(z0v+sig*bet))
                zv=1+bet-q*bet*fracv

                dif=abs(zv-z0v)
                
                itermax=100; it1=0
                while(dif>0.00001):
                    z0v=zv
                    fracv=(z0v-bet)/((z0v+epsi*bet)*(z0v+sig*bet))
                    zv=1+bet-q*bet*fracv
                    dif=abs(zv-z0v)
                    
                    #print(z0v)
                    it1=it1+1
                    if it1>itermax:
                        break
                                                
                fracl=(1+bet-z0l)/(q*bet)            
                zl=bet+(z0l+epsi*bet)*(z0l+sig*bet)*fracl

                dif=abs(zl-z0l)
                
                it2=0
                while(dif>0.00001):
                    z0l=zl
                    fracl=(1+bet-z0l)/(q*bet)            
                    zl=bet+(z0l+epsi*bet)*(z0l+sig*bet)*fracl                                
                    dif=abs(zl-z0l)
                    
                    #print(z0v)
                    it2=it2+1
                    if it2>itermax:
                        break                    
                     
                if it1<itermax and it2<itermax:
                    lz=[zv,zl,bet,q,sig,epsi]
                else:
                    lz=0
#                    print(lz)
                                     
        else: #en el caso de que no se desee obtener el factor de compresibilidad y volumen de liquido saturado
            if op==1 or op==3: #controla las opciones de los metodos de Regula Falsi y de Newton
               fact1=epsi*bet+sig*bet-1-bet
               fact2=epsi*sig*bet**2-epsi*bet-sig*bet-epsi*bet**2-sig*bet**2+q*bet
               fact3=-epsi*sig*bet**2-epsi*sig*bet**3-q*bet**2
               cof=(fact1,fact2,fact3)
               
               
               if op==1:
                   h=0.0005;
                   #print(h)
                   vm=rootRegulaFA2(z0,ffz,cof,h,tol,imax,r_prin,store=False)
                   #print(vm1)
                   lz=vm[1]; #print(zv)
                                                    
               else: 
                   #print("linea 221 rootNewton_cubic2 %f" % z0); print(cof); print(tol); print(imax)
                   vm=rootNewton_cubic2(z0,ffz,dffz,cof,tol,imax,store=False)
                   lz=vm[1]                                                       
    
            else: #unicamente trata del metodo de sustitución sucesiva
                frac=(z0-bet)/((z0+epsi*bet)*(z0+sig*bet))
                z=1+bet-q*bet*frac

                dif=abs(z-z0)
                
                itermax=100; it=0    
                while(dif>0.00001):
                    z0=z
                    frac=(z0-bet)/((z0+epsi*bet)*(z0+sig*bet))
                    z=1+bet-q*bet*frac
                    dif=abs(z-z0)
                    
                    it=it+1
                    if it>itermax:
                        break                    
                            
                if it>itermax:
                    lz=0
#                    print(lz)
                
                else:
                    lz=z
                
    return lz                      


#r_prin=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoI\calculo_fact_compresib")
#t=350;tc=425.1; p=9.4573; pc=37.96; opn="D"; op=3; op_extra=1; fac=0.2
#zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)
#print(zcat)


