# -*- coding: utf-8 -*-
"""
Created on Tue Mar 21 23:29:01 2017

@author: RAZZ
"""

import numpy as np
    

def l_alf_evalf(lf_alf, tr, param):

    argsf=(tr,)+param
    y=lf_alf(*argsf)
        
    return y
    
    
def fp(tr,fun_alf,param):
    h=0.001
    trv=[tr-2*h,tr-h,tr+h,tr+2*h]
    
    fxv=[]
    i=0
    while i<=3:
       f_xv=l_alf_evalf(fun_alf,trv[i],param); fxv.append(f_xv)
       i=i+1
    
    #print("Este es fxv")
    #print(fxv)
    fun=(-fxv[3]+8*fxv[2]-8*fxv[1]+fxv[0])/(12*h);
    
    #se calcula la derivada de la funcion f7 a traves de la formula de
    #cuatro puntos para diferencias dividas finitas centradas 
    return fun


def ln_alf(tr,opn,arg):             
    
    if arg is None:    
        if opn=="A":
            alf=1
            
        elif opn=="B":
            alf=tr**-0.5
            
    else:
        if opn=="C":
            fac=arg
            facf=0.48+1.574*fac-0.176*fac**2
            alf=(1+facf*(1-tr**0.5))**2
            
        elif opn=="D":
            fac=arg; #print(arg); print(fac)
            facf=0.37464+1.5422*fac-0.26992*fac**2
            alf=(1+facf*(1-tr**0.5))**2            
    
    lf=np.log(alf)
    
    return lf
    

def calcI(opn,zv,bet,sig,epsi):
#    print("calcI")
#    print(zv); print(bet); print(sig); print(epsi)
#    print("\n")
    
    if opn=="B" or opn=="C" or opn=="D":   
        fI=np.log((zv+sig*bet)/(zv+epsi*bet))/(sig-epsi);

    elif opn=="A":
        fI=bet/zv;        
    
    return fI


def calcHr(zv,dlalf,t,tc,q,I,Rcons):
    tr=t/tc
    
#    print("q,I,Rcons")
#    print(q); print(I); print(Rcons)
    
    Hr=(zv-1+(tr*dlalf-1)*q*I)*Rcons*t
    
    return Hr
    

def calcSr(zv,dlalf,t,tc,bet,q,I,Rcons):
    tr=t/tc
    
    Sr=(np.log(zv-bet)+tr*dlalf*q*I)*Rcons    
    
    return Sr
    

def Hr_Sr_imp(lz,t,tc,p,pc,opn):
    
    if lz!=0:
        if opn=="C" or opn=="D":
#            print(lz)
            fac=lz[1]
            
        else:
            fac=None            
        
        param=(opn,fac)        
        
        zcat=lz[0]
        if len(zcat)==5:
            zv=zcat[0]; bet=zcat[1]; q=zcat[2]; sig=zcat[3]; epsi=zcat[4]
        elif len(zcat)==6:
           zv=zcat[0]; bet=zcat[2]; q=zcat[3]; sig=zcat[4]; epsi=zcat[5]        
    
        tr=t/tc   

        I=calcI(opn,zv,bet,sig,epsi)
#    print("I"); print(I)
    
        dlalf=fp(tr,ln_alf,param); #print("dlalf"); print(dlalf)

    #t_dalf=t*dlalf; #print("t_dlalf"); print(t_dalf)

        Rcons=8.314
        Hr=calcHr(zv,dlalf,t,tc,q,I,Rcons)                     

        Sr=calcSr(zv,dlalf,t,tc,bet,q,I,Rcons)
        
        res=[Hr,Sr]
    
    else:
         res=0
    
    return res
    
#import os
#dir1=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoII\Prop_resi_cubic")
#dir2=os.path.join(dir1,r"sat_condicion"); os.chdir(dir2)
##print(dir2)
#from prueba_sat import desc_region_cubic
#
#t=500; tc=425.1; p=5000; pc=3796; opn="C"; #fac=0.2
#
#lz=desc_region_cubic(t,tc,p,pc,opn,dir1)    
##print("lz"); print(lz); print("\n")
##print(lz)
#
##[Hr,Sr]=Hr_Sr_imp(lz,t,tc,p,pc,opn)
#res=Hr_Sr_imp(lz,t,tc,p,pc,opn) #para SRK y PR
#
#if res!=0:
#    Hr=res[0]; Sr=res[1]
#    print("Hr"); print(Hr)
#    print("Sr"); print(Sr)
#
#else:
#    print("\nPruebe distintas condiciones de temperatura y presión\n")
#
#
