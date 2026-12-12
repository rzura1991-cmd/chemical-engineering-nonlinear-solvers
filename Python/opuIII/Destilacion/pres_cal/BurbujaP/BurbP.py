# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:49:48 2017

@author: RAZZ
"""

import os
import numpy as np

def pres(x,tpr,cof,phicf,cat_mayor,n,pathDir): 
    dir3=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir3)  
    from fpres_vap import Psat    
    
    p_par=np.zeros(n);
    
    for i in range(n):        
        p_par[i]=x[i]*cof[i]*Psat(tpr,cat_mayor[i])/phicf[i]
    
    pt=sum(p_par)
    
    return pt       


def yBurbp(x,t,cat_mayor,opa,prop,op_gid,pathDir,n,imp,param):
    
    dir1=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir1)          
    from coac import coac
    from phiCM import phiCM 
    
    dir3=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir3)  
    from fpres_vap import Psat    
    
    dir4=os.path.join(pathDir,r"opcionesK"); os.chdir(dir4)  
    from imp_op_tab import imp_op_tab
    
    #print("linea 12 BurP, cat_mayor")
    #print(cat_mayor)
    
    tK=t #+273.15 modificado para K
    
    #print("linea 11, opa, prop, tK, x, n, pathDir")
    #print(opa); print(prop); print(tK); print(x); print(pathDir)
    cof=np.zeros(n); phicf=np.zeros(n); ps=np.zeros(n); y=np.zeros(n);
    
    for i in range(n):   
        cof[i]=1.0000001
        phicf[i]=1.0000001    
        ps[i]=Psat(tK,cat_mayor[i])         
        y[i]=1/n
        
    
    if op_gid!=0:
        cof=coac(opa,prop,tK,x,n,pathDir);
    
    #print("linea 21 BurbP, x, tK, cof, phicf, vant, n")
    #print(x); print(tK); print(cof); print(phicf); print(vant); print(n)
    
    p0=pres(x,tK,cof,phicf,cat_mayor,n,pathDir)
    
    
    coetma1=np.zeros(n+2); coetma2=np.zeros(n+2); coetma3=np.zeros(n+2); coetma4=np.zeros(n+2)
    
    for i in range(n+2):
        if i==0:
            coetma1[i]=1; coetma2[i]=1; coetma3[i]=1; coetma4[i]=1

        elif i==1:
            coetma1[i]=p0; coetma2[i]=p0; coetma3[i]=p0; coetma4[i]=p0    
       
    coetma1[2:2+n]=y[:]; coetma2[2:2+n]=ps[:]; coetma3[2:2+n]=cof[:]; coetma4[2:2+n]=phicf[:]    
    
    delp=3    
    imaxp=40
    
    ip=0
    coetg1=np.zeros(n+2); coetg2=np.zeros(n+2); coetg3=np.zeros(n+2); coetg4=np.zeros(n+2)    
    
    while delp>0.000001:
        
        yte=np.zeros(n);
        
        for i in range(n):
            yte[i]=x[i]*cof[i]*ps[i]/(phicf[i]*p0)
        
        sumat=sum(yte)
        
        for i in range(n):
            yte[i]=yte[i]/sumat
        
        del y; y=yte[:]
        del yte
        
        p0phi=p0/100
        
        if op_gid==2 and param is not None:
            B=param[0]; opi=param[1]; opB=param[2];
            phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);                     
        
        p0p=pres(x,tK,cof,phicf,cat_mayor,n,pathDir)       
           
        delp=abs(p0p-p0); p0=p0p
            
        coetg1t=np.zeros(n+2); coetg2t=np.zeros(n+2); coetg3t=np.zeros(n+2); coetg4t=np.zeros(n+2)    
        
        for i in range(n+2):
            if ip==0:                
                if i==0:                
                    coetg1[i]=ip+2; coetg2[i]=ip+2; coetg3[i]=ip+2; coetg4[i]=ip+2

                elif i==1:
                    coetg1[i]=p0; coetg2[i]=p0; coetg3[i]=p0; coetg4[i]=p0
                                                    
            elif ip>0:
                if i==0:                
                    coetg1t[i]=ip+2; coetg2t[i]=ip+2; coetg3t[i]=ip+2; coetg4t[i]=ip+2                    

                elif i==1:
                    coetg1t[i]=p0; coetg2t[i]=p0; coetg3t[i]=p0; coetg4t[i]=p0                 
        
        if ip==0:
           coetg1[2:n+2]=y[:]; coetg2[2:2+n]=ps[:]; 
           coetg3[2:n+2]=cof[:]; coetg4[2:2+n]=phicf[:]                   
            
        elif ip>=1:
           coetg1t[2:2+n]=y[:]; coetg2t[2:2+n]=ps[:]; coetg3t[2:2+n]=cof[:]; coetg4t[2:2+n]=phicf[:]                                    
           coetg1=np.vstack((coetg1,coetg1t)); coetg2=np.vstack((coetg2,coetg2t))
           coetg3=np.vstack((coetg3,coetg3t)); coetg4=np.vstack((coetg4,coetg4t))
                     
        ip=ip+1
        
        if ip>imaxp:
            break            
    
    p0phi=p0/100
    if op_gid==2 and param is not None:        
        phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);             
        
    sc1=coetg1.shape;  #shape devuelve la cantidad de filas y columnas de un vector/matriz;
    if len(sc1)==1:                    
        coetf1=np.zeros((2,n+2)); coetf2=np.zeros((2,n+2)); 
        coetf3=np.zeros((2,n+2)); coetf4=np.zeros((2,n+2));
        
        coetf1[:1,:n+2]=coetma1[:]; coetf2[:1,:n+2]=coetma2[:]  
        coetf3[:1,:n+2]=coetma3[:]; coetf4[:1,:n+2]=coetma4[:]
        
#        print(coetf1); print(coetg1)
        
        coetf1[1,:n+2]=coetg1[:]; coetf2[1,:n+2]=coetg2[:];
        coetf3[1,:n+2]=coetg3[:]; coetf4[1,:n+2]=coetg4[:];
                
        coetf3[1,2:2+n]=cof[:]; coetf4[1,2:2+n]=phicf[:]; 
        p0=coetf1[1,1]; y=coetf1[1,2:2+n];  
        #print(coetf1)                              
        
    elif len(sc1)==2:  
        filsc1=sc1[0]
        #se debe tomar en cuenta que para utilizar dicha cantidad como índice de un vector/matriz debe 
        #restarsele uno
        #coetf1, coetf2, coetf3, coetf4 tomarán en cuenta las filas de coetma1, coetma2, coetma3, coetma4
        #y las filas de coetg1, coetg2, coetg3, coetg4
#        print(sc1)
        coetf1=np.zeros((filsc1+1,n+2)); coetf2=np.zeros((filsc1+1,n+2)); 
        coetf3=np.zeros((filsc1+1,n+2)); coetf4=np.zeros((filsc1+1,n+2)); 
    
        #en python, el ultimo valor de una asignacion de filas y/o matrices no se toma en cuenta
        #por ejemplo en b[0:2,0:3], para las filas se tomarán los valores de 0 y 1; para las 
        #columnas se utilizarán los valores de 0, 1 y 2. 
#        print("linea 169")        
#        print(coetf1.shape); print(coetma1.shape); print(coetg1.shape)
#        print(coetf1); print(coetma1); print(coetg1)
        coetf1[0,:n+2]=coetma1[:]; coetf1[1:filsc1+1,:n+2]=coetg1[:]; 
        coetf2[0,:n+2]=coetma2[:]; coetf2[1:filsc1+1,:n+2]=coetg2[:];    
        coetf3[0,:n+2]=coetma3[:]; coetf3[1:filsc1+1,:n+2]=coetg3[:]; 
        coetf4[0,:n+2]=coetma4[:]; coetf4[1:filsc1+1,:n+2]=coetg4[:];    
    
        sc4=coetf1.shape;        
#        print(sc4)
        fil4=sc4[0]-1;  #print(fil4)
        #print(coetf1); #print(phicf)
        coetf4[fil4,2:2+n]=phicf[:]; 
        
    coetf_gru=[coetf1,coetf2,coetf3,coetf4]
    car1="P"; car2="y"; car3="Pre"; nfile=r"\BurbujaP"; name=r"Burbuja P"
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)             
    
    catalog=["burbuja",p0,tK,x,y,cof,phicf]
#    print("\n\n linea 234 BurbP")    
#    print(catalog)
#    print("\n\n")    
    
    return catalog

#op_gid=0
##op_gid=1 #raoult modificada 
##op_gid=2 #formulación gamma-phi
#
#opa=0; prop=0; x=[0.45, 0.35, 0.2]; t=80; param=None; tK=80; bec=[4]
#pathDir1=os.path.abspath(r"..\..\..\DestilacionInstantanea_valoresK"); p=110
#
#cpre1=[14.3145,2756.22,228.06]; cpre2=[14.895,3413.1,250.523]; cpre3=[14.7513,3331.7,227.6]
#cat1=[p,tK,bec,cpre1,pathDir1]; cat2=[p,tK,bec,cpre2,pathDir1]; cat3=[p,tK,bec,cpre3,pathDir1]
#cat_mayor=[cat1,cat2,cat3]; n=3
#cat1=yBurbp(x,tK,cat_mayor,opa,prop,op_gid,pathDir1,n,param) #ley de raoult modificada
#print(cat1)

#opa=1 #wilson
#v=[75.14,18.07];
#aij=[[0,775.48],[1351.9,0]]; prop=[v,aij]

#opa=2 #NRTL
#alf=[[0,0.5081],[0.5081,0]]
#bij=[[0,500.4],[1636.57,0]]; prop=[alf,bij]

#n=2 #sistema 1-propanol(1) / agua(2)
#x=[0.3,0.7]
#
#r_prin = os.path.abspath("")
#pathDir=os.path.join(r_prin,'temp_cal\BurbujaT')
#
#
#Tsis=60; vc1=[16.1154,3483.67,205.807]; vc2=[16.3872,3885.7,230.17]; vant=[vc1,vc2]

#opB=1 #sin coeficientes del virial
#w=[0.622,0.345]; tc=[536.8,647.1]; vc=[219,55.9]; zc=[0.254,0.229]
#pc=[51.75,220.55]; 
#B=[w,tc,vc,zc,pc]
#
#opB=2 #con coeficientes del virial
#
#solucion ideal o real en la fase gaseosa
#opi=1 #solucion ideal
#opi=2 #solucion real
#y=[0.3,0.7] #con Wilson

#cat1=yBurbp(x,Tsis,catal,opa,prop,op_gid,pathDir,n) #ley de raoult modificada
#cat1=yBurbp(x,Tsis,catal,opa,prop,op_gid,pathDir,n,B,opi,opB) #solucion ideal o real de gases
#print("RESULTADOS: ")
#print(cat1)

#n=3 #sistema acetona(1) / metanol(2) / agua(3)
#r_prin = os.path.abspath("") #el directorio de trabajo debe ser opuIII
#pathDir=os.path.join(r_prin,'temp_cal\BurbujaT')

#op_gid=1 #ley de reoult modificada
#op_gid=2 #solucion ideal o real en la fase gaseosa

#Wilson
#opa=1 #con Wilson
#v=[74.05,40.73,18.07]; aij=[[0,-161.88,291.27],[583.11,0,107.38],[1448.01,469.55,0]]; prop=[v,aij] #Wilson

#x=[0.3,0.4,0.3]; p=93.1145; 
#pathDir1=os.path.abspath(r"..\..\..\DestilacionInstantanea_valoresK"); 

#NRTL
#opa=2 #con NRTL
#alf=[[0,0.3084,0.5343],[0.3084,0,0.2994],[0.5343,0.2994,0]];
#bij=[[0,184.7,631.05],[222.64,0,-253.88],[1197.41,845.21,0]]; prop=[alf,bij]
#

#Tsis=65; tK=Tsis+273.15; param=None
#cpre1=[14.3145,2756.22,228.06]; cpre2=[16.5785,3638.27,239.5]; cpre3=[16.3872,3885.7,230.17]; bec=[4]
#cat1=[p,tK,bec,cpre1,pathDir1]; cat2=[p,tK,bec,cpre2,pathDir1]; cat3=[p,tK,bec,cpre3,pathDir1]
#cat_mayor=[cat1,cat2,cat3]; n=3
#cat1=yBurbp(x,Tsis,cat_mayor,opa,prop,op_gid,pathDir1,n,param) #ley de raoult modificada
#print("\n")
#print(cat1)

#
#opB=1 #sin coeficientes del virial
#w=[0.307,0.564,0.345]; tc=[508.2,512.6,647.1]; vc=[209,118,55.9]; zc=[0.233,0.224,0.229]; pc=[47.01,80.97,220.55]; 
#B=[w,tc,vc,zc,pc];
#
##solucion ideal o real en la fase gaseosa
#opi=1 #solucion ideal
#opi=2 #solucion real
#
#cat1=yBurbp(x,Tsis,vant,opa,prop,op_gid,pathDir,n) #ley de raoult modificada
#cat1=yBurbp(x,Tsis,vant,opa,prop,op_gid,pathDir,n,B,opi,opB) #ley de raoult modificada
#print("Esta es la temperatura")
#print(p)
#print("Estas son las composiciones de la fase gaseosa")
#print(y)
#del B
#
#n=4 #sistema acetona(1) / metanol(2) / agua(3)
#r_prin = os.path.abspath("")
#pathDir=os.path.join(r_prin,'temp_cal\BurbujaT')
#
#opa=1 #con Wilson
#v=[127.301,58.68,109.67,89.41]
#a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9]; a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
#
#aij=[a1j,a2j,a3j,a4j]; prop=[v,aij]
#
#x=[0.162,0.068,0.656,0.114]
#
#op_gid=1; #solucion líquida ideal, ley de raoult
#op_gid=2; #solucion gaseosa ideal o real
#
#Tsis=61.67;
#
#vc1=[13.821633,2697.55,224.37]; vc2=[16.896933,3803.98,231.47]; vc3=[13.787333,2731,226.04]; vc4=[13.885833,2788.51,220.79]
#vant=[vc1,vc2,vc3,vc4]
#
#opB=1 #sin coeficientes del virial
#whex=0.301; wet=0.645; wmcp=0.23; wben=0.21; wsus=[whex,wet,wmcp,wben]; 
#tchex=507.6; tcet=513.9; tcmcp=532.8; tcben=562.2; tcsus=[tchex,tcet,tcmcp,tcben]; 
#vchex=371; vcet=167; vcmcp=319; vcben=259; vcsus=[vchex,vcet,vcmcp,vcben]; 
#zchex=0.266; zcet=0.24; zcmcp=0.272; zcben=0.271;zcsus=[zchex,zcet,zcmcp,zcben]; 
#pchex=30.25; pcet=61.48; pcmcp=37.85; pcben=48.98;pcsus=[pchex,pcet,pcmcp,pcben]; 
#B=[wsus,tcsus,vcsus,zcsus,pcsus]

#opB=2 #con coeficientes del virial
#B11=-1360.1; B22=-1174.7; B33=-1191.9; B44=-1086.9 #solucion ideal
#B=[B11,B22,B33,B44]
#
#B11=-1360.1; B12=-657; B13=-1274.2; B14=-1218.8; Bfil1=[B11,B12,B13,B14]
#B21=B12; B22=-1174.7; B23=-621.8; B24=-589.7; Bfil2=[B21,B22,B23,B24]
#B31=B13; B32=B23; B33=-1191.9; B34=-1137.9; Bfil3=[B31,B32,B33,B34]
#B41=B14; B42=B24; B43=B34; B44=-1086.9; Bfil4=[B41,B42,B43,B44] #solucion real
#B=[Bfil1,Bfil2,Bfil3,Bfil4]

#solucion ideal o real en la fase gaseosa
#opi=1 #solucion gaseosa ideal, phi
#opi=2 #solucion gaseosa real, phi
#
#print(B); print(opi); print(opB)
#
#print(Tsis); print(vant); print(opa); print(prop); print(op_gid); print(pathDir); print(n)
#
#cat1=yBurbp(x,Tsis,vant,opa,prop,op_gid,pathDir,n) #ley de raoult modificada
#cat1=yBurbp(x,Tsis,vant,opa,prop,op_gid,pathDir,n,B,opi,opB) #solucion gaseosa ideal, phi o solucion gaseosa real, phi
#print("Esta es la temperatura")
#print(p)
#print("Estas son las composiciones de la fase gaseosa")
#print(y)
#del B
