# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:53:41 2017

@author: RAZZ
"""
import numpy as np
import os
#funcion fp, calculara la temperatura en funcion de las ecuaciones de 
#presion de vapor

#funciones búsqueda de presiones

def ant_van_ness_p(t,cpre):  
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]
    
    fun=np.exp(vpa-vpb/(t-273.15+vpc))
    return fun


def ant_prausnitz_p_4ed(t,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]
    
    fun=np.exp(vpa-vpb/(t+vpc))
    return fun        


def ant_prausnitz_p_5ed(t,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]
    
    fun=10**(vpa-vpb/(t-273.15+vpc))    
    return fun          


def wag_p(xp,pc,cpre):
    #print(cpre)  
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]
    
    fun=np.exp(((1-xp)**-1)*(vpa*xp+vpb*xp**1.5+vpc*xp**3+vpd*xp**6))*pc    
    return fun


def antmod_p(t,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpe=cpre[3]; vpn=cpre[4]; vpf=cpre[5];
    vpt0=cpre[6]; vptc=cpre[7];
    
    x=(t-vpt0-273.15)/vptc
    
    log_10_pv=vpa-vpb/(t+vpc-273.15)+0.43429*x**vpn+vpe*x**8+vpf*x**12    
    fun=10**log_10_pv
    return fun        


def wag_mod_p(t,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]; tc=cpre[4]; pc_kpa=cpre[5];
    pc=pc_kpa/100
    
    fun=pc*np.exp((tc/t)*(vpa*(1-t/tc)+vpb*(1-t/tc)**1.5+vpc*(1-t/tc)**2.5+vpd*(1-t/tc)**5))
    return fun        


def riedel_p(t,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]; vpe=cpre[4];
    
    fun=np.exp(vpa+vpb/t+vpc*np.log(t)+vpd*(t)**vpe)       
    return fun    
 
   
#funciones búsqueda de temperaturas

def ant_prausnitz_t_4ed(p,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]
    
    fun=vpb/(vpa-np.log(p))-vpc
    return fun


def ant_prausnitz_t_5ed(p,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]
    
    fun=vpb/(vpa-np.log10(p))-vpc+273.15
    return fun


def ant_van_ness_t(p,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]
    
    fun=vpb/(vpa-np.log(p))-vpc
    return fun


def wag_t(xp,p,pc,cpre):
#    print("linea 92")
    #print(cpre); #print(pc); print(p); print(xp)
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]
    
    fun=np.log(p/pc)-((1-xp)**-1)*(vpa*xp+vpb*xp**1.5+vpc*xp**3+vpd*xp**6)
    return fun   


def antmod_t(t,p,cpre):    
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpe=cpre[3]; vpn=cpre[4]; vpf=cpre[5];
    vpt0=cpre[6]; vptc=cpre[7];
    
    fun=np.log10(p)-vpa+vpb/(t+vpc-273.15)-0.43429*((t-vpt0-273.15)/vptc)**vpn-vpe*((t-vpt0-273.15)/vptc)**8-vpf*((t-vpt0-273.15)/vptc)**12
    return fun


def wag_mod_t(t,p,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]; tc=cpre[4]; pc_kpa=cpre[5];
    pc=pc_kpa/100
    
    fun=-np.log(p/pc)+(tc/t)*(vpa*(1-t/tc)+vpb*(1-t/tc)**1.5+vpc*(1-t/tc)**2.5+vpd*(1-t/tc)**5)
    return fun



def riedel_t(t,p,cpre):
    #print(cpre)
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]; vpe=cpre[4];
    
    fun=np.log(p)-vpa-vpb/t-vpc*np.log(t)-vpd*(t)**vpe
    return fun


#busqueda de temperaturas o presiones

def fkt_p(p,t,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]
    
    fun=np.log(p)-vpa+vpb/t-vpc*np.log(t)-vpd*p /(t**2)
    return fun


def fkt_t(t,p,cpre):
    vpa=cpre[0]; vpb=cpre[1]; vpc=cpre[2]; vpd=cpre[3]
    
    fun=np.log(p)-vpa+vpb/t-vpc*np.log(t)-vpd*p /(t**2)
    return fun


def t_pv(p,catg1):
#    print("linea 140 catg1, t_pv")    
#    print(catg1)
    bec=catg1[2]; cpre=catg1[3]; pathDir=catg1[4]    
    t0=catg1[1]
    #print(t0)
    
    if len(bec)==2:
        bk=bec[0]; eco=bec[1]
    elif len(bec)==1:
        bk=bec[0]
    
    os.chdir(pathDir)    
    dir1 = os.path.abspath("..\..\Metodos_numericos"); os.chdir(dir1)    
    #print(dir1)    
    from rootSecantePlus2Ap2 import rootSecantePlus2A    
    
    tol=0.00001        
    imax=100;
    
    if bk==1: #trata de la cuarta edición
        if eco=="A": #se trata de la ecuacion de Harlacher           
           
           p_bar=p/100
           
           param=(p_bar,cpre)
           vm=rootSecantePlus2A(t0,fkt_t,param,tol,imax,store=True)
           #print(vm)
           #print("Este es Secante")
           s=vm.shape
           #print(vm)
           r=s[0]-1
           t=vm[r,1]
                      
        elif eco=="B": #se trata de la ecuacion de Wagner
#           print("linea 173"); print(cpre)
           cpre2=cpre[0]; tc=cpre[1]; pc=cpre[2];    
           
           p_bar=p/100; pc_bar=pc/100 #prueba depuracion
                      
           param=(p_bar,pc_bar,cpre2)
           #print("linea 178"); print(param)           
           x0=1-t0/tc; 
           vm=rootSecantePlus2A(x0,wag_t,param,tol,imax,store=True)
           #print(vm)
           s=vm.shape
           r=s[0]-1
           #print("Este es Secante")
           x=vm[r][1]
           t=(1-x)*tc 
           
        elif eco=="C":
           p_bar=p/100 
           
           t=ant_prausnitz_t_4ed(p_bar,cpre)
                          
    elif bk==2: #trata de la quinta edición
        if eco=="A":
           p_bar=p/100 
           
           t=ant_prausnitz_t_5ed(p_bar,cpre)
            
        elif eco=="B": #ecuación de Antoine modificada            
           p_bar=p/100
           
           param=(p_bar,cpre)
           
           vm=rootSecantePlus2A(t0,antmod_t,param,tol,imax,store=True)
           #print(vm)
           #print("Este es Secante")
           s=vm.shape
           r=s[0]-1
           t=vm[r,2]
           
        elif eco=="C": #se trata de la ecuacion de Wagner modificada              
           p_bar=p/100
           
           param=(p_bar,cpre)           
                      
           vm=rootSecantePlus2A(t0,wag_mod_t,param,tol,imax,store=True)
           #print(vm)
           s=vm.shape
           r=s[0]-1
           #print("Este es Secante")
           #x=vm(r,2)                    
           #t=(1-x)*tc
           t=vm[r,1]
                    
    elif bk==3:
        p_pa=p*1000
        
        param=(p_pa,cpre)
        vm=rootSecantePlus2A(t0,riedel_t,param,tol,imax,store=True)
        #print(vm)
        s=vm.shape
        r=s[0]-1
        #print("Este es Secante")
        t=vm[r,1]        
                   
    elif bk==4:
        #print(p); print(cpre)
        tC=ant_van_ness_t(p,cpre)
        t=tC+273.15
    
    return t
    #termina if de las ediciones


def Psat(t,catg1):
    #print("linea 2 Psat catg1")
    #print(catg1)
    bec=catg1[2]; cpre=catg1[3]; 
#    print(bec); print    
    
    if len(bec)==2:
        bk=bec[0]; eco=bec[1]
        #print("linea 7 Psat, bk, eco")
#        print(bk); print(eco)
        
        if bk==1: #trata de la cuarta edición
            if eco=="A": #se trata de la ecuacion de Harlacher
           
               p0=catg1[0]; pathDir=catg1[4]
               p0_bar=p0/100;
           
               os.chdir(pathDir)    
               dir1 = os.path.abspath("..\Metodos numericos"); os.chdir(dir1)    
               #print(dir1)           
               from rootSecantePlus2Ap2 import rootSecantePlus2A    
               
               tol=0.00001
               imax=100;          
           
               param=(t,cpre)
           
               vm=rootSecantePlus2A(p0_bar,fkt_p,param,tol,imax,store=True)
               #print(vm)
               #print("Este es Secante")
               s=vm.shape
               r=s[0]-1
               pv_bar=vm[r,1]
               pv=pv_bar*100           
                      
            elif eco=="B": #se trata de la ecuacion de Wagner
               cpre2=cpre[0]; tc=cpre[1]; pc=cpre[2];   
#               print("linea 39 Psat, cpre, tc, pc")
#               print(cpre); print(tc); print(pc)
               
               pc_bar=pc/100; #prueba depuración
               x0=1-t/tc           
               p_bar=wag_p(x0,pc_bar,cpre2)
               pv=p_bar*100           
           
            elif eco=="C":
               p_bar=ant_prausnitz_p_4ed(t,cpre)  
               pv=p_bar*100
                  
        elif bk==2: #trata de la quinta edición
            if eco=="A":
               p_bar=ant_prausnitz_p_5ed(t,cpre)
               pv=p_bar*100
            
            elif eco=="B": #ecuación de Antoine modificada                       
               p_bar=antmod_p(t,cpre)
               pv=p_bar*100
            
            elif eco=="C": #se trata de la ecuacion de Wagner modificada
               p_bar=wag_mod_p(t,cpre)
               pv=p_bar*100      
               
        return pv
                       
    elif len(bec)==1:
        bk=bec[0]
        #print("linea 10 Psat, bk")
#        print(bk); 
              
        if bk==3:        
            p_pa=riedel_p(t,cpre)
            pv=p_pa/1000    
                   
        elif bk==4:            
            pv=ant_van_ness_p(t,cpre)
    
        return pv    
                               
    #termina if de las ediciones

