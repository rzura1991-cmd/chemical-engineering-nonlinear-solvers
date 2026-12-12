# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:50:16 2017

@author: RAZZ
"""

import os
import numpy as np
from numpy import linalg as LA

def P(t,vc):
    vpa=vc(1,1);vpb=vc(1,2);vpc=vc(1,3)
    fun=np.exp(vpa-vpb/(t+vpc))
    return fun

def pres(x,tpr,cof,phicf,cat_mayor,n,pathDir):
    dir3=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir3)  
    from fpres_vap import Psat 
    
    p_par=np.zeros(n);

    for i in range(n):
        p_par[i]=x[i]*cof[i]*Psat(tpr,cat_mayor[i])/phicf[i]
        
    pt=sum(p_par)
    return pt           


def xRop(y,t,cat_mayor,opa,prop,op_gid,pathDir,n,imp,param):
    
    dir1=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir1)  
    from coac import coac          
    from phiCM import phiCM 
    
    dir3=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir3)  
    from fpres_vap import Psat        
            
    dir4=os.path.join(pathDir,r"opcionesK"); os.chdir(dir4)  
    from imp_op_tab import imp_op_tab
    
    tK=t #+273.15 modificado para Kelvin
      
    cof=np.zeros(n); phicf=np.zeros(n); ps=np.zeros(n); x=np.zeros(n);
    for i in range(n):
        cof[i]=1.0000001
        phicf[i]=1.0000001    
        ps[i]=Psat(tK,cat_mayor[i])         
        x[i]=1/n;             
              
    p0=pres(x,tK,cof,phicf,cat_mayor,n,pathDir)  
    
    
    coetma1=np.zeros((2,n+2)); coetma2=np.zeros((2,n+2)); coetma3=np.zeros((2,n+2)); coetma4=np.zeros((2,n+2))
    
    for i in range(2):
        for j in range(n+2):
            if j==0:
                coetma1[i,j]=i+1; coetma2[i,j]=i+1; coetma3[i,j]=i+1; coetma4[i,j]=i+1

            elif j==1:
                coetma1[i,j]=p0; coetma2[i,j]=p0; coetma3[i,j]=p0; coetma4[i,j]=p0
        
        if i==0:
            coetma1[i,2:n+2]=x[:]; coetma2[i,2:n+2]=ps[:]; coetma3[i,2:n+2]=cof[:]; coetma4[i,2:n+2]=phicf[:]
    
    #print(coetma1)    
        
    xte=np.zeros(n);
    for i in range(n):      
        xte[i]=y[i]*phicf[i]*p0/(cof[i]*ps[i])    

    sumat=sum(xte)
    
    for i in range(n):
        xte[i]=xte[i]/sumat
    
    x=xte[:]
    del xte    
    
    if op_gid!=0:
        cofp=coac(opa,prop,tK,x,n,pathDir);  
    
    else:
        cofp=cof[:]

        
    p0p=pres(x,tK,cof,phicf,cat_mayor,n,pathDir)  
    
    delp=abs(p0p-p0); p0=p0p

    delcoet=np.zeros(n)
    for i in range(n):
        delcoet[i]=abs(cof[i]-cofp[i])
                
    delc=LA.norm(delcoet); 
    
    #for i in range(n):
    #    cof[i]=cofp[i]
        
    cof=cofp[:]                  
       
    coetma1[1,2:2+n]=x[:]; coetma2[1,2:2+n]=ps[:]; coetma3[1,2:2+n]=cof[:]; coetma4[1,2:2+n]=phicf[:]
#    print("linea 87 RoP, coetma1")
#    print(coetma1)
         
    ip=0
    imaxp=50
    
    coetm1=np.zeros(n+2); coetm2=np.zeros(n+2); coetm3=np.zeros(n+2); coetm4=np.zeros(n+2)
    while(delp>0.0001):
        p0phi=p0/100
        
        if op_gid==2 and param is not None:
            B=param[0]; opi=param[1]; opB=param[2];
            phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);                           
         
        imaxc=40
        ip2=0
    
        delc=1
        coetg1=np.zeros(n+2); coetg2=np.zeros(n+2); coetg3=np.zeros(n+2); coetg4=np.zeros(n+2)

        while delc>0.001: 
            
            xte=np.zeros(n);
            for i in range(n):
                xte[i]=y[i]*phicf[i]*p0/(cof[i]*ps[i])
                
            sumat=sum(xte)
    
            for i in range(n):
                xte[i]=xte[i]/sumat
            
            del x; x=xte[:]
            del xte              
            
            if op_gid!=0:
                cofp=coac(opa,prop,tK,x,n,pathDir);     
            else:
                cofp=cof            
                 
            for i in range(n):
                delcoet[i]=abs(cof[i]-cofp[i])
                        
            delc=LA.norm(delcoet); 
                   
            cof=cofp[:]  
                                     
            coetg1t=np.zeros(n+2); coetg2t=np.zeros(n+2); coetg3t=np.zeros(n+2); coetg4t=np.zeros(n+2)            
            
            ##añadido porcion línea 165 - 200
            for i in range(n+2):
                if ip==0:                
                    if i==0:                
                        coetg1[i]=ip2+1; coetg2[i]=ip2+1; coetg3[i]=ip2+1; coetg4[i]=ip2+1

                    elif i==1:
                        coetg1[i]=p0; coetg2[i]=p0; coetg3[i]=p0; coetg4[i]=p0  
                                                    
                elif ip>0:
                    if i==0:                
                        coetg1t[i]=ip2+1; coetg2t[i]=ip2+1; coetg3t[i]=ip2+1; coetg4t[i]=ip2+1
                                        
                    elif i==1:
                        coetg1t[i]=p0; coetg2t[i]=p0; coetg3t[i]=p0; coetg4t[i]=p0                                         

            if ip2==0:
                coetg1[2:2+n]=x[:]; coetg2[2:2+n]=ps[:];
                coetg3[2:2+n]=cof[:]; coetg4[2:2+n]=phicf[:]                   
            
            elif ip2>=1:
                coetg1t[2:2+n]=x[:]; coetg2t[2:2+n]=ps[:]; coetg3t[2:2+n]=cof[:]; coetg4t[2:2+n]=phicf[:]                                                
                coetg1=np.vstack((coetg1,coetg1t)); coetg2=np.vstack((coetg2,coetg2t))
                coetg3=np.vstack((coetg3,coetg3t)); coetg4=np.vstack((coetg4,coetg4t))
                                
            ip2=ip2+1
            if(ip2>imaxc):
               break
                    
        sc1=coetg1.shape;
        
        if len(sc1)==1:
            
            coetm1t=np.zeros(n+2); coetm2t=np.zeros(n+2); coetm3t=np.zeros(n+2); coetm4t=np.zeros(n+2);            
            
            for i in range(n+2):                
                if ip==0:                             
                    if i==0:                
                        coetm1[i]=ip+3; coetm2[i]=ip+3; coetm3[i]=ip+3; coetm4[i]=ip+3
                        
                    elif i==1:
                        coetm1[i]=p0; coetm2[i]=p0; coetm3[i]=p0; coetm4[i]=p0
                                                                                        
                elif ip>0:
                    if i==0:                
                        coetm1t[i]=ip+3; coetm2t[i]=ip+3; coetm3t[i]=ip+3; coetm4t[i]=ip+3                    

                    elif i==1:
                        coetm1t[i]=p0; coetm2t[i]=p0; coetm3t[i]=p0; coetm4t[i]=p0             
            
            coetg1=coetg1[2:n+2]; coetg2=coetg2[2:n+2]
            coetg3=coetg3[2:n+2]; coetg4=coetg4[2:n+2]
        
        elif len(sc1)==2:  
            filsc1=sc1[0]-1                        
            coetm1t=np.zeros(n+2); coetm2t=np.zeros(n+2); coetm3t=np.zeros(n+2); coetm4t=np.zeros(n+2);
        
            for i in range(n+2):
                if ip==0:                
                    if i==0:                                        
                        coetm1[i]=ip+3; coetm2[i]=ip+3; coetm3[i]=ip+3; coetm4[i]=ip+3

                    elif i==1:
                        coetm1[i]=p0; coetm2[i]=p0; coetm3[i]=p0; coetm4[i]=p0
                                                                                        
                elif ip>0:
                    if i==0:                          
                        coetm1t[i]=ip+3; coetm2t[i]=ip+3; coetm3t[i]=ip+3; coetm4t[i]=ip+3

                    elif i==1:
                        coetm1t[i]=p0; coetm2t[i]=p0; coetm3t[i]=p0; coetm4t[i]=p0             
                
            coetg1=coetg1[filsc1,2:n+2]; coetg2=coetg2[filsc1,2:n+2]
            coetg3=coetg3[filsc1,2:n+2]; coetg4=coetg4[filsc1,2:n+2]
        
        if ip==0:            
#            print(coetg1); print(coetm1); print("\n")
            coetm1[2:2+n]=coetg1[:]; coetm2[2:2+n]=coetg2[:]; 
            coetm3[2:2+n]=coetg3[:]; coetm4[2:2+n]=coetg4[:]; 
                      
        elif ip>=1:
#            print("\nlinea 315 %d" % it); print(coetg1)
#            print(coetm1t)
            coetm1t[2:2+n]=coetg1[:]; #print(coetm1t)            
            coetm2t[2:2+n]=coetg2[:]; coetm3t[2:2+n]=coetg3[:]; coetm4t[2:2+n]=coetg4[:];                
            coetm1=np.vstack((coetm1,coetm1t)); coetm2=np.vstack((coetm2,coetm2t))
            coetm3=np.vstack((coetm3,coetm3t)); coetm4=np.vstack((coetm4,coetm4t))
                
        p0p=pres(x,tK,cof,phicf,cat_mayor,n,pathDir)  
        
        delp=abs(p0p-p0); p0=p0p                        
        
        ip=ip+1
        if(ip>imaxp):
            break
            
    p0phi=p0/100
    if op_gid!=0:
        cof=coac(opa,prop,tK,x,n,pathDir); 
            
        if op_gid==2:
            phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);     
     
    sc3=coetm1.shape; 
    
    if len(sc3)==1:
        coetf1=np.zeros((3,n+2)); coetf2=np.zeros((3,n+2)); 
        coetf3=np.zeros((3,n+2)); coetf4=np.zeros((3,n+2));
        
        print(coetma1); print(coetma2); print(coetma3); print(coetma4)
        print(coetm1); print(coetm2); print(coetm3); print(coetm4)        
        
        coetf1[:2,:n+2]=coetma1[:]; coetf2[:2,:n+2]=coetma2[:]  
        coetf3[:2,:n+2]=coetma3[:]; coetf4[:2,:n+2]=coetma4[:]

        coetf1[2,:n+2]=coetm1[:]; coetf2[2,:n+2]=coetm2[:];
        coetf3[2,:n+2]=coetm3[:]; coetf4[2,:n+2]=coetm4[:];
        #print(coetm1)
        coetf3[2,2:2+n]=cof[:]; coetf4[2,2:2+n]=phicf[:]; 
        p0=coetf1[2,1]; x=coetf1[2,2:2+n];
        #print(coetf1)
        
    elif len(sc3)==2:
        filsc3=sc3[0]; #print(filsc3); print(sc3[0])
    
        coetf1=np.zeros((filsc3+2,n+2)); coetf2=np.zeros((filsc3+2,n+2)); 
        coetf3=np.zeros((filsc3+2,n+2)); coetf4=np.zeros((filsc3+2,n+2)); 
                
        #en la asignación de filas y columnas en matrices el primer valor puede obviarse si 
        #corresponde a 0. Asi por ejemplo b[0:2,1:3] es igual a b[:2,1:3]
        coetf1[:2,:n+2]=coetma1[:]; coetf2[:2,:n+2]=coetma2[:]  
        coetf3[:2,:n+2]=coetma3[:]; coetf4[:2,:n+2]=coetma4[:]
        #print(coetm1.shape)
        coetf1[2:filsc3+2,:n+2]=coetm1[:]; coetf2[2:filsc3+2,:n+2]=coetm2[:];
        coetf3[2:filsc3+2,:n+2]=coetm3[:]; coetf4[2:filsc3+2,:n+2]=coetm4[:];
     
        sc5=coetf1.shape; filsc5=sc5[0]-1;      
        coetf3[filsc5,2:2+n]=cof[:]; coetf4[filsc5,2:2+n]=phicf[:]; 
        p0=coetf1[filsc5,1]; x=coetf1[filsc5,2:2+n];    
        #print(coetma1); print(coetm1)        
        #print(coetf1)
    
    coetf_gru=[coetf1,coetf2,coetf3,coetf4]
    car1="P"; car2="x"; car3="Pre"; nfile=r"\RocioT"; name=r"Rocio T"
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)                 

    catalog=["rocio",p0,tK,x,y,cof,phicf]
#    print("\n\n Linea 348 RoP")    
#    print(catalog)
#    print("\n\n")    
    
    return catalog    
    
#op_gid=0
#op_gid=1 #raoult modificada 
##op_gid=2 #formulación gamma-phi
#
#opa=0; prop=0; y=[0.45, 0.35, 0.2]; t=80; param=None; tK=80; bec=[4]
#pathDir1=os.path.abspath(r"..\..\..\DestilacionInstantanea_valoresK"); p=110
#
#cpre1=[14.3145,2756.22,228.06]; cpre2=[14.895,3413.1,250.523]; cpre3=[14.7513,3331.7,227.6]
#cat1=[p,tK,bec,cpre1,pathDir1]; cat2=[p,tK,bec,cpre2,pathDir1]; cat3=[p,tK,bec,cpre3,pathDir1]
#cat_mayor=[cat1,cat2,cat3]; n=3
#cat1=xRop(y,tK,cat_mayor,opa,prop,op_gid,pathDir1,n,param) #ley de raoult modificada
#print(cat1)


#op_gid=1 #raoult modificada
#op_gid=2 #formulación gamma-phi
#
#n=2 #sistema 1-propanol(1) / agua(2)
#opa=1 #wilson
#v=[75.14,18.07];
#aij=[[0,775.48],[1351.9,0]]; prop=[v,aij]; prop=[v,aij]
#
#opa=2 #NRTL
#alf=[[0,0.5081],[0.5081,0]]
#bij=[[0,500.4],[1636.57,0]]
#prop=list(alf,bij)
#
#y=[0.3,0.7]
#r_prin = os.path.abspath("") #el directorio de trabajo debe ser opuIII
#pathDir=os.path.join(r_prin,'temp_cal\BurbujaT')
#
#Tsis=60; vc1=[16.1154,3483.67,205.807]; vc2=[16.3872,3885.7,230.17]; vant=[vc1,vc2]
#
#opB=1 #sin coeficientes del virial
#w=[0.622,0.345]; tc=[536.8,647.1]; vc=[219,55.9]; zc=[0.254,0.229]; pc=[51.75,220.55]; 
#B=[w,tc,vc,zc,pc]

#opB=2 #con coeficientes del virial

#solucion ideal o real en la fase gaseosa
#opi=1 #solucion gaseosa ideal, phi
#opi=2 #solucion gaseosa real, phi

#catg1=xRop(y,Tsis,vant,opa,prop,op_gid,pathDir,n) #ley de raoult modificada
#catg1=xRop(y,Tsis,vant,opa,prop,op_gid,pathDir,n,B,opi,opB) #ley de raoult modificada
#print("catg1")
#print(catg1)

#n=3 #sistema acetona(1) / metanol(2) / agua(3)
#r_prin = os.path.abspath("") #el directorio de trabajo debe ser opuIII
#pathDir=os.path.join(r_prin,'temp_cal\BurbujaT')

#op_gid=1 #ley de reoult modificada
#op_gid=2 #solucion ideal o real en la fase gaseosa

#Wilson
#opa=1 #con Wilson
#v=[74.05,40.73,18.07]; aij=[[0,-161.88,291.27],[583.11,0,107.38],[1448.01,469.55,0]]; prop=[v,aij] #Wilson
#
#y=[0.3,0.4,0.3]; p=93.1145; 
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
#cat1=xRop(y,Tsis,cat_mayor,opa,prop,op_gid,pathDir1,n,param) #ley de raoult modificada
#print("\n")
#print(cat1)

##solucion ideal o real en la fase gaseosa
#opi=1 #solucion gaseosa ideal
#opi=2 #solucion gaseosa real
#
#opB=1 #sin coeficientes del virial
#w=[0.307,0.564,0.345]; tc=[508.2,512.6,647.1]; vc=[209,118,55.9]; zc=[0.233,0.224,0.229]; pc=[47.01,80.97,220.55]; 
#B=[w,tc,vc,zc,pc];
#
#opB=2 #con coeficientes del virial

#[p,x]=xRop(y,Tsis,vant,opa,prop,op_gid,pathDir,n) #ley de raoult modificada
#[p,x]=xRop(y,Tsis,vant,opa,prop,op_gid,pathDir,n,B,opi,opB) #formulacion gamma-phi
#print("Esta es la temperatura")
#print(p)
#print("Estas son las composiciones de la fase gaseosa")
#print(x)
#del B

#n=4 #sistema acetona(1) / metanol(2) / agua(3)
#r_prin = os.path.abspath("") #el directorio de trabajo debe ser opuIII
#pathDir=os.path.join(r_prin,'temp_cal\BurbujaT')
#
#v=[127.301,58.68,109.67,89.41]
#a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9]; a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
#aij=[a1j,a2j,a3j,a4j]; prop=[v,aij]
#
#y=[0.139,0.279,0.5,0.082]
#
#op_gid=1; #solucion líquida ideal, ley de raoult
#op_gid=2; #solucion gaseosa ideal o real
#
#Tsis=61.67;
#
#vc1=[13.821633,2697.55,224.37]; vc2=[16.896933,3803.98,231.47]; 
#vc3=[13.787333,2731,226.04]; vc4=[13.885833,2788.51,220.79]
#vant=[vc1,vc2,vc3,vc4]
#
#opB=1 #sin coeficientes del virial
#whex=0.301; wet=0.645; wmcp=0.23; wben=0.21; wsus=[whex,wet,wmcp,wben]; 
#tchex=507.6; tcet=513.9; tcmcp=532.8; tcben=562.2; tcsus=[tchex,tcet,tcmcp,tcben]; 
#vchex=371; vcet=167; vcmcp=319; vcben=259; vcsus=[vchex,vcet,vcmcp,vcben];
#zchex=0.266; zcet=0.24; zcmcp=0.272; zcben=0.271; zcsus=[zchex,zcet,zcmcp,zcben];
#pchex=30.25; pcet=61.48; pcmcp=37.85; pcben=48.98; pcsus=[pchex,pcet,pcmcp,pcben];
#B=[wsus,tcsus,vcsus,zcsus,pcsus]

#opB=2 #con coeficientes del virial
#B11=-1360.1; B22=-1174.7; B33=-1191.9; B44=-1086.9 #solucion ideal
#B=[B11,B22,B33,B44]

#B11=-1360.1; B12=-657; B13=-1274.2; B14=-1218.8; B(1,:)=[B11,B12,B13,B14]
#B21=B12; B22=-1174.7; B23=-621.8; B24=-589.7; B(2,:)=[B21,B22,B23,B24]
#B31=B13; B32=B23; B33=-1191.9; B34=-1137.9; B(3,:)=[B31,B32,B33,B34]
#B41=B14; B42=B24; B43=B34; B44=-1086.9; B(4,:)=[B41,B42,B43,B44] #solucion real

##solucion ideal o real en la fase gaseosa
#opi=1 #solucion gaseosa ideal, phi
#opi=2 #solucion gaseosa real, phi
#
#opa=1 #con Wilson
#
#catg1=xRop(y,Tsis,vant,opa,prop,op_gid,pathDir,n) #ley de raoult modificada
#catg1=xRop(y,Tsis,vant,opa,prop,op_gid,pathDir,n,B,opi,opB) #solucion gaseosa ideal, phi o solucion gaseosa real, phi
#print("catg1")
#print(catg1)
#del B
