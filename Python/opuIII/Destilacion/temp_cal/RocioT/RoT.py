# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:49:12 2017

@author: RAZZ
"""
import numpy as np
from numpy import linalg as LA
import os

#dado que los coeficientes deben trabajar con K, unicamente se utilizara dicha unidad

def te2(tpr,y,pt,cof,phicf,cat_mayor,n,pathDir):
    
    dir3=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir3)  
    from fpres_vap import Psat    
    
    sumte=np.zeros(n); presat=np.zeros(n)   
    for i in range(n):
        presat[i]=Psat(tpr,cat_mayor[i])                
        
        sumte[i]=y[i]*phicf[i]/(cof[i]*presat[i])
        
    sum2=sum(sumte)      
    
    #matrix1=np.zeros(n+n); 
#    matrix2=np.zeros(n+n+1);
#    matrix3=np.zeros(n+2)        
        
    funct=-pt+1/sum2
#    np.set_printoptions(precision=7)
#    matrix1=np.hstack((cof,presat)); 
#   matrix2=np.hstack((phicf,sum2,sum1)); 
#    matrix3=np.hstack((tpr,funct,pt));     
#    print("linea 37 te2, matrix1: cof, presat")    
#    print(matrix1);
#    print("linea 40 te2, matrix2: phicf, sum2, sum1")        
#    print(matrix2);
#    print("linea 42 te2, matrix3: x, funct, pt")
#    print(matrix3)   
    
    return funct


def xRot(y,p,cat_mayor,opa,prop,op_gid,pathDir,n,imp,param):

    dir1=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir1) 
    from coac import coac          
    from phiCM import phiCM
    
    dir3=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir3)  
    from fpres_vap import t_pv        
    from fpres_vap import Psat
    
    dir2=os.path.join(pathDir,r"..\..\Metodos_numericos"); os.chdir(dir2)  
    from rootSecantePlus2Ap2 import rootSecantePlus2A    
    
    dir4=os.path.join(pathDir,r"opcionesK"); os.chdir(dir4)  
    from imp_op_tab import imp_op_tab    
    from imp_op_tabN import imp_op_tabN
    
    
    tsat=np.zeros(n)
    for i in range(n):  
        tsat[i]=t_pv(p,cat_mayor[i]) 

        #disp("linea 16 BurbT, tsat") ; disp(tsat(i)) 
               
    t0=0    
    for i in range(n):
       t0=t0+y[i]*tsat[i]
       #disp("linea 22 BurbT, t0 sumatoria") ;disp(t0)
     
    t0K=t0 #+273.15    
 
    d1=1/n; d2=d1*10**7; d3=int(d2); d4=d3*10**-7         
 
    cof=np.zeros(n); phicf=np.zeros(n); ps=np.zeros(n); x=np.zeros(n);     
                
    for i in range(n):
        cof[i]=1.0000001
        phicf[i]=1.0000001 
        
        ps[i]=Psat(t0K,cat_mayor[i]) 
        x[i]=d4; 
    
    #disp(x)
#    print("linea 64")
#    print(ps)
    coetma1=np.zeros((3,n+2)); coetma2=np.zeros((3,n+2)); 
    coetma3=np.zeros((3,n+2)); coetma4=np.zeros((3,n+2))
    
    for j in range(2):    
        if j==0:                
            coetma1[0,j]=1; coetma2[0,j]=1; coetma3[0,j]=1; coetma4[0,j]=1

        elif j==1:
                coetma1[0,j]=t0K; coetma2[0,j]=t0K; coetma3[0,j]=t0K; coetma4[0,j]=t0K    
            
    coetma1[0,2:n+2]=x[:]; coetma2[0,2:n+2]=ps[:]; coetma3[0,2:n+2]=cof[:]; coetma4[0,2:n+2]=phicf[:]                    
        
    
    paramT=(y,p,cof,phicf,cat_mayor,n,pathDir)
    vri=rootSecantePlus2A(t0K,te2,paramT,0.001,1,store=True); vri2=vri[:]
    s1=vri.shape;    
    
    if len(s1)==1: 
       tK1=vri[1]
    elif len(s1)==2:
       f1=s1[0]-1    
       tK1=vri[f1][1]                    
#    print("linea 98")   
#    print(tK1)
        
    for i in range(n):  
        ps[i]=Psat(tK1,cat_mayor[i])      
    
    #print(ps)
    #IMPORTANTE: LA def    DE CALCULO DE COEFICIENTES DE FUGACIDAD UTILIZA BARES COMO UNIDADES DE PRESIÓN LA FORMUL    #DE ANTOINE UTILIZA KPA
    
    p0phi=p/100 #la funcion de phi2CMA trabajo con bares para las unidades de presión     
    if op_gid==2 and param is not None:
        B=param[0]; opi=param[1]; opB=param[2];
        phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);     
    
    xte=np.zeros(n);
    for i in range(n):          
        xte[i]=y[i]*phicf[i]*p/(cof[i]*ps[i])    

    #print(xte); print(y)
    sumat=sum(xte)
    
    for i in range(n):
        xte[i]=xte[i]/sumat    
#    print(xte)
    del x; x=xte[:]; #print(x)
    
    for j in range(2):    
        if j==0:                
            coetma1[1,j]=2; coetma2[1,j]=2; coetma3[1,j]=2; coetma4[1,j]=2

        elif j==1:
                coetma1[1,j]=tK1; coetma2[1,j]=tK1; coetma3[1,j]=tK1; coetma4[1,j]=tK1    
            
    coetma1[1,2:n+2]=x[:]; coetma2[1,2:n+2]=ps[:]; 
    coetma3[1,2:n+2]=cof[:]; coetma4[1,2:n+2]=phicf[:]                            
            
    #print("linea 126")
    #print(opa); print(prop); print(tK1); print(x); print(n); 
    #print(coetma1)
    if op_gid!=0:
        cofp=coac(opa,prop,tK1,x,n,pathDir);                   
    else:
        cofp=cof[:]   
    
#    print("linea 158, cofp"); print(cofp); print(ps); print(tK1)
    #disp("linea 101 Rot, cof, cofp, x, p, phicf, vant, n")
    #disp(cof); disp(cofp); disp(x); disp(p); disp(phicf); disp(vant); disp(n)
    
    #print("\nlinea 135 Rop")
    #print(y); print(tK1); print(p); print(cofp); print(phicf); print(cat_mayor)
    paramT=(y,p,cofp,phicf,cat_mayor,n,pathDir) 
    vri=rootSecantePlus2A(tK1,te2,paramT,0.001,1,store=True); vri2=np.vstack((vri2,vri))
    s1=vri.shape
    
    if len(s1)==1:         
        tK1p=vri[1]
    elif len(s1)==2:
        f1=s1[0]-1    
        tK1p=vri[f1][1]                    
    
    #print(vri)        
    
    delt=abs(tK1p-tK1); tK1=tK1p        
    #print("\nlinea 148"); print(tK1)
    delcoet=np.zeros(n)
    for i in range(n):
        delcoet[i]=abs(cof[i]-cofp[i])    
    
    for j in range(2):    
        if j==0:                
            coetma1[2,j]=3; coetma2[2,j]=3; coetma3[2,j]=3; coetma4[2,j]=3

        elif j==1:
                coetma1[2,j]=tK1; coetma2[2,j]=tK1; coetma3[2,j]=tK1; coetma4[2,j]=tK1    
            
    coetma1[2,2:n+2]=x[:]; coetma2[2,2:n+2]=ps[:]; 
    coetma3[2,2:n+2]=cofp[:]; coetma4[2,2:n+2]=phicf[:]                                    
        
    delc=LA.norm(delcoet)
    
    cof=cofp[:]
    
    #disp("linea 136 RoT, cof")
    #disp(cof)
    
    it=0
    imaxt=60
    
    coetm1=np.zeros(n+2); coetm2=np.zeros(n+2); coetm3=np.zeros(n+2); coetm4=np.zeros(n+2)
    while(delt>1E-6):
        
        p0phi=p/100 #la funcion de phi2CMA trabajo con bares para las unidades de presión 
        
        if op_gid==2 and param is not None:
            B=param[0]; opi=param[1]; opB=param[2];
            phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);                     
        
        for i in range(n):
            ps[i]=Psat(tK1,cat_mayor[i])             
                
        #p1s=P(tK1-273.15,vc1); p2s=P(tK1-273.15,vc2); p3s=P(tK1-273.15,vc3); ps=[p1s,p2s,p3s]
        imaxc=20
        it2=0
        delc=1
        
        coetg1=np.zeros(n+2); coetg2=np.zeros(n+2); coetg3=np.zeros(n+2); coetg4=np.zeros(n+2)        
        while delc>0.001:
            
            xte=np.zeros(n); #print(x); print(phicf); print(cof); print(ps); print(p)
        
            for i in range(n):               
                xte[i]=y[i]*phicf[i]*p/(cof[i]*ps[i])
            
#            print(it); print(xte); print(y)            
            sumat=sum(xte)
    
            for i in range(n):
                xte[i]=xte[i]/sumat
            
            del x; x=xte[:] 
            #print("linea 210")
            #print(xte); print(y)
                       
            #disp("linea 173 RoT, tK1")
            #disp(tK1)
            
            if op_gid!=0:
                cofp=coac(opa,prop,tK1,x,n,pathDir);               
    
            else:
                cofp=cof
                                
            #disp("linea 175, Rot, cofp")
            #disp(cofp)            
            
            for i in range(n):
                delcoet[i]=abs(cof[i]-cofp[i])
                        
            delc=LA.norm(delcoet); 
       
            cof=cofp[:]
            
            coetg1t=np.zeros(n+2); coetg2t=np.zeros(n+2); coetg3t=np.zeros(n+2); coetg4t=np.zeros(n+2)
            for i in range(n+2):
                if it2==0:
                    if i==0:                
                        coetg1[i]=it2+1; coetg2[i]=it2+1; coetg3[i]=it2+1; coetg4[i]=it2+1
                        
                    elif i==1:
                        coetg1[i]=tK1; coetg2[i]=tK1; coetg3[i]=tK1; coetg4[i]=tK1            
            
                elif it2>0:
                    if i==0:                
                        coetg1t[i]=it2+1; coetg2t[i]=it2+1; coetg3t[i]=it2+1; coetg4t[i]=it2+1   

                    elif i==1:
                        coetg1t[i]=tK1; coetg2t[i]=tK1; coetg3t[i]=tK1; coetg4t[i]=tK1                 
        
            if it2==0:
                coetg1[2:2+n]=x[:]; coetg2[2:2+n]=ps[:]; coetg3[2:2+n]=cof[:]; coetg4[2:2+n]=phicf[:]                   
            
            elif it2>0:                                           
                coetg1t[2:2+n]=x[:]; coetg2t[2:2+n]=ps[:]; coetg3t[2:2+n]=cof[:]; coetg4t[2:2+n]=phicf[:]                                    
                coetg1=np.vstack((coetg1,coetg1t)); coetg2=np.vstack((coetg2,coetg2t))
                coetg3=np.vstack((coetg3,coetg3t)); coetg4=np.vstack((coetg4,coetg4t))
                        
            it2=it2+1
            if(it2>imaxc):
               break                        
        
        sc1=coetg1.shape;
        
        if len(sc1)==1:
            #print("hola %d A" % (it+4))
            coetm1t=np.zeros(n+2); coetm2t=np.zeros(n+2); coetm3t=np.zeros(n+2); coetm4t=np.zeros(n+2);
            
            for i in range(n+2):
                if it==0:                
                    if i==0:                
                        coetm1[i]=it+4; coetm2[i]=it+4; coetm3[i]=it+4; coetm4[i]=it+4
                        
                    elif i==1:
                        coetm1[i]=tK1; coetm2[i]=tK1; coetm3[i]=tK1; coetm4[i]=tK1
                                                                                        
                elif it>0:
                    if i==0:                
                        coetm1t[i]=it+4; coetm2t[i]=it+4; coetm3t[i]=it+4; coetm4t[i]=it+4

                    elif i==1:
                        coetm1t[i]=tK1; coetm2t[i]=tK1; coetm3t[i]=tK1; coetm4t[i]=tK1      
            
            coetg1=coetg1[2:n+2]; coetg2=coetg2[2:n+2]
            coetg3=coetg3[2:n+2]; coetg4=coetg4[2:n+2]
            
            
        elif len(sc1)==2:   
            #print("hola %d B" % (it+4))
            filsc1=sc1[0]-1; 
            #print("linea 291 filsc1, coetg1")            
            #print(coetg1)
            #print(coetg1[filsc1,0])
            coetm1t=np.zeros(n+2); coetm2t=np.zeros(n+2); coetm3t=np.zeros(n+2); coetm4t=np.zeros(n+2);
            
            #print("linea 296")
            #print(it+3)
            for i in range(n+2):
                if it==0:                
                    if i==0:                
                        coetm1[i]=it+4; coetm2[i]=it+4; coetm3[i]=it+4; coetm4[i]=it+4

                    elif i==1:
                        coetm1[i]=tK1; coetm2[i]=tK1; coetm3[i]=tK1; coetm4[i]=tK1
                                                                                        
                elif it>0:
                    if i==0:                
                        coetm1t[i]=it+4; coetm2t[i]=it+4; coetm3t[i]=it+4; coetm4t[i]=it+4

                    elif i==1:
                        coetm1t[i]=tK1; coetm2t[i]=tK1; coetm3t[i]=tK1; coetm4t[i]=tK1             
            
            coetg1=coetg1[filsc1,2:n+2]; coetg2=coetg2[filsc1,2:n+2]
            coetg3=coetg3[filsc1,2:n+2]; coetg4=coetg4[filsc1,2:n+2]
            #print("\nlinea 308, coetg1"); print(coetg1); print("\n")
                
        if it==0:            
#            print(coetg1); print(coetm1); print("\n")
            coetm1[2:2+n]=coetg1[:]; coetm2[2:2+n]=coetg2[:]; 
            coetm3[2:2+n]=coetg3[:]; coetm4[2:2+n]=coetg4[:]; 
                      
        elif it>=1:
#            print("\nlinea 315 %d" % it); print(coetg1)
#            print(coetm1t)
            coetm1t[2:2+n]=coetg1[:]; #print(coetm1t)            
            coetm2t[2:2+n]=coetg2[:]; coetm3t[2:2+n]=coetg3[:]; coetm4t[2:2+n]=coetg4[:];                
            coetm1=np.vstack((coetm1,coetm1t)); coetm2=np.vstack((coetm2,coetm2t))
            coetm3=np.vstack((coetm3,coetm3t)); coetm4=np.vstack((coetm4,coetm4t))
        
        #print("\nlinea 319")
        #print(coetm1)
        #print("linea 318")
        #print(y); print(p); print(cof); print(phicf)
        
        paramT=(y,p,cof,phicf,cat_mayor,n,pathDir) 
        vri=rootSecantePlus2A(tK1,te2,paramT,0.001,1,store=True); vri2=np.vstack((vri2,vri))
        s1=vri.shape
        
        #print("linea 293")
        if len(s1)==1:             
            tK1p=vri[1]
        elif len(s1)==2:
            f1=s1[0]-1    
            tK1p=vri[f1][1]                
 
        delt=abs(tK1p-tK1); tK1=tK1p        
        #print("delt: %10.9f" % delt)
        it=it+1
        if(it>imaxt):
            break
            
    p0phi=p/100
    if op_gid!=0:
        cof=coac(opa,prop,tK1,x,n,pathDir);
            
        if op_gid==2:
            phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);    
                
    sc3=coetm1.shape; 
    #print("linea 346 coetm1")    
    #print(coetm1)
    
    if len(sc3)==1:            
        coetf1=np.zeros((4,n+2)); coetf2=np.zeros((4,n+2)); 
        coetf3=np.zeros((4,n+2)); coetf4=np.zeros((4,n+2));
        
        coetf1[:3,:n+2]=coetma1[:]; coetf2[:3,:n+2]=coetma2[:]  
        coetf3[:3,:n+2]=coetma3[:]; coetf4[:3,:n+2]=coetma4[:]

#        print("\n"); print(coetf1); print("\n"); print(coetg1);
        coetf1[3,:n+2]=coetm1[:]; coetf2[3,:n+2]=coetm2[:];
        coetf3[3,:n+2]=coetm3[:]; coetf4[3,:n+2]=coetm4[:];
                
        coetf3[3,2:2+n]=cof[:]; coetf4[3,2:2+n]=phicf[:]; t=coetf1[3,1]   
       # print(coetf1); print(coetf2); print(coetf3); 
        
    elif len(sc3)==2:  
        filsc3=sc3[0]
        #se debe tomar en cuenta que para utilizar dicha cantidad como índice de un vector/matriz debe 
        #restarsele uno
        #coetf1, coetf2, coetf3, coetf4 tomarán en cuenta las filas de coetma1, coetma2, coetma3, coetma4
        #y las filas de coetg1, coetg2, coetg3, coetg4
        #print(sc3)
        coetf1=np.zeros((filsc3+3,n+2)); coetf2=np.zeros((filsc3+3,n+2)); 
        coetf3=np.zeros((filsc3+3,n+2)); coetf4=np.zeros((filsc3+3,n+2)); 
    
        #en python, el ultimo valor de una asignacion de filas y/o matrices no se toma en cuenta
        #por ejemplo en b[0:2,0:3], para las filas se tomarán los valores de 0 y 1; para las 
        #columnas se utilizarán los valores de 0, 1 y 2. 
        #print(coetf1); print(coetma1); print(coetg1)    
    
        coetf1[0:3,:n+2]=coetma1[:]; coetf1[3:filsc3+3,:n+2]=coetm1[:]; 
        coetf2[0:3,:n+2]=coetma2[:]; coetf2[3:filsc3+3,:n+2]=coetm2[:];    
        coetf3[0:3,:n+2]=coetma3[:]; coetf3[3:filsc3+3,:n+2]=coetm3[:]; 
        coetf4[0:3,:n+2]=coetma4[:]; coetf4[3:filsc3+3,:n+2]=coetm4[:];    
    
        sc4=coetf1.shape;        
        #print(sc4)
        fil4=sc4[0]-1;  #print(fil4)
        #print(coetf2); #print(phicf)
        
        coetf4[fil4,2:2+n]=phicf[:];     
        t=coetf1[fil4,1]    
        #print(coetf1); print("\n"); print(coetf3)
     
    coetf_gru=[coetf1,coetf2,coetf3,coetf4]
    car1="T"; car2="x"; car3="Tem"; nfile=r"\RocioT"; name=r"Rocio T"
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)    
    imp_op_tabN(vri2,pathDir,imp,nfile,name)    
        
    catalog=["rocio",p,t,x,y,cof,phicf]
#    print("\n\n Linea 395 RoT")    
#    print(catalog)    
#    print("\n\n")
    
    return catalog


