# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:17:14 2017

@author: RAZZ
"""
import numpy as np
import os

def te2(tpr,x,pt,cof,phicf,cat_mayor,n,pathDir): #las constantes de Antoine para el sistema n-hexano(1)/etanol(2)/meticiclopentano(3)/benceno(4) trabajan con las unidades de presiones en atm y temperatura en K        
    
    np.set_printoptions(precision=10)
    dir3=os.path.join(pathDir,r"tsat_cal");
    #print("linea 13, te2")    
    #print(dir3)
    #print(cof)    
    
    os.chdir(dir3); 
    from fpres_vap import Psat    
        
    #disp(x); disp(cof); disp(phicf); disp(vant)
    
    sum1=np.zeros(n); presat=np.zeros(n)
    for i in range(n):        
        presat[i]=Psat(tpr,cat_mayor[i])        
        
        sum1[i]=x[i]*cof[i]*presat[i]/phicf[i]

    sum2=sum(sum1)    
    
#    matrix1=np.zeros(n+n); 
    #matrix2=np.zeros(n+n+1); #matrix3=np.zeros(n+2)    
    
    #print("\n")
    #print("x te2"); print(x); print(cof); print(presat); print(phicf); #print("funct %f" % sum2)
    #print("\n")
    
    funct=-pt+sum2
#    np.set_printoptions(precision=7)
#    matrix1=np.hstack((cof,presat)); 
##    matrix2=np.hstack((phicf,sum2,sum1)); 
#    #matrix3=np.hstack((x,funct,pt));     
#    print("linea 37 te2, matrix1: cof, presat")    
#    print(matrix1);
#    print("linea 40 te2, matrix2: phicf, sum2, sum1")        
#    print(matrix2);
#    print("linea 42 te2, matrix3: x, funct, pt")
#    print(matrix3)   
    #print("\n")
#    print("\n")
#    print("funct %f" % funct)
#    print("\n")    
    
    return funct        
    

def yBurbt(x,p,cat_mayor,opa,prop,op_gid,pathDir,n,imp,param):
    
    #print(cat_mayor)
#    print("linea 33 BurbT")
#    print(pathDir)
    dir1=os.path.join(pathDir,r"cons_no_id"); #print(dir1)
    os.chdir(dir1)  
    from coac import coac      
    from phiCM import phiCM
    
    dir3=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir3)  
    from fpres_vap import t_pv        
    from fpres_vap import Psat
    from cpre_ing import cpre_ing2_t
    
    dir2=os.path.abspath(r"..\..\..\Metodos_numericos");
    #print(dir2)    
    os.chdir(dir2)  
    from rootSecantePlus2Ap2 import rootSecantePlus2A    
    
    dir4=os.path.join(pathDir,r"opciones"); os.chdir(dir4)  
    from imp_op_tab import imp_op_tab
        
    tsat=np.zeros(n)
    for i in range(n):
        tsat[i]=t_pv(p,cat_mayor[i]) 
        #disp("linea 16 BurbT, tsat") ; disp(tsat(i))         
        
#    print("linea 84, yBurbT")
#    print(tsat)
    t0=0    
    for i in range(n):
       t0=t0+x[i]*tsat[i]
       #disp("linea 22 BurbT, t0 sumatoria") ;disp(t0)    
    
    #print("Esta es tsat:")
    #print(tsat)
    
    #condiciones iniciales en grados centigrados #modificado para que la tempeartura inicial sea en K
    t0K=t0
    #print("linea 30 BurbT, t0K=%8.7f",t0K)
   # print(t0K)    
#    print(cat_mayor)
    
    cof=np.zeros(n); phicf=np.zeros(n); ps=np.zeros(n); y=np.zeros(n)
    
    for i in range(n):
        cof[i]=1.00001
        phicf[i]=1.00001      
                
        ps[i]=Psat(t0K,cat_mayor[i]) 
        y[i]=1/n    
    
    coetma1=np.zeros(n+2); coetma2=np.zeros(n+2); coetma3=np.zeros(n+2); coetma4=np.zeros(n+2)  
    
    #disp("Esta es la temperatura t0K")
    #disp(t0K)
    #tomando en cuenta el diagrama de van ness para dew T (aplicando el método de
    #Newton una vez en lugar de calcular una vez Pj)
    
    #IMPORTANTE: LA def DE CALCULO DE COEFICIENTES DE FUGACIDAD UTILIZA BARES COMO UNIDADES DE PRESIÓN
    #phiM1=phicf(1,1); phiM2=phicf(1,2); phiM3=phicf(1,3); phiM4=phicf(1,4)
        
    if op_gid!=0:
        cof=coac(opa,prop,t0K,x,n,pathDir);         
        
    #disp("linea 66 BurbT, cof, opa, prop, t0K, x, n, pathDir")
    #disp(cof); disp(opa); disp(prop); disp(t0K); disp(x); disp(n); disp(pathDir)
        
    for i in range(n+2):        
        if i==0:                
            coetma1[i]=1; coetma2[i]=1; coetma3[i]=1; coetma4[i]=1

        elif i==1:
            coetma1[i]=t0K; coetma2[i]=t0K; coetma3[i]=t0K; coetma4[i]=t0K    
#    print(y); print(coetma1)
    coetma1[2:2+n]=y[:]; coetma2[2:2+n]=ps[:]; coetma3[2:2+n]=cof[:]; coetma4[2:2+n]=phicf[:]
    #print(coetma1)
        
#    print(x); print("\n"); print(p); print("\n"); ; print("\n");  print(phicf);
#    print("\n"); print(cat_mayor); print("\n"); print(n)
    
    #print(cof)
    paramT=(x,p,cof,phicf,cat_mayor,n,pathDir) 
    vri=rootSecantePlus2A(t0K,te2,paramT,0.001,1,store=True);
    #print(vri)
    s1=vri.shape
    #print(t0K)    
    
    if len(s1)==1: 
        f1=s1[0]-1
        tK1=vri[1]
    elif len(s1)==2:
        f1=s1[0]-1    
        tK1=vri[f1][1]    
    
    for i in range(n):    
        cat_mayor[i]=cpre_ing2_t(tK1,cat_mayor[i])
    
    #print(cat_mayor)

    #disp(vri)
    delt=3; imaxt=35; it=0
    #disp(tK1)    
    
    coetg1=np.zeros(n+2); coetg2=np.zeros(n+2); coetg3=np.zeros(n+2); coetg4=np.zeros(n+2)
    while(delt>0.0001):
                
        #LA FORMULA DE ANTOINE UTILIZA KPa
        #p1s=P(tK1,vc1); p2s=P(tK1,vc2); p3s=P(tK1,vc3); p4s=P(tK1,vc4); ps=[p1s,p2s,p3s,p4s];  
                
        for i in range(n):
            ps[i]=Psat(tK1,cat_mayor[i])                          
        
        yte=np.zeros(n);
        for i in range(n):    
             yte[i]=x[i]*cof[i]*Psat(tK1,cat_mayor[i])/(phicf[i]*p)            
        sumat=sum(yte)
        
        for i in range(n):
            yte[i]=yte[i]/sumat
        
        del y; y=yte[:]
         
        #para el sistema de n-hexano(1)/etanol(2)/metilciclopentano(3)/benceno(4)
        p0phi=p/100 #la funcion de phi2CMA trabajo con bares para las unidades de presión 
        #p0phi=p*1.01325
        
        if op_gid!=0:
            cof=coac(opa,prop,tK1,x,n,pathDir);             
            
            if op_gid==2:
                B=param[0]; opi=param[1]; opB=param[2];
                phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);                                         
                
        coetg1t=np.zeros(n+2); coetg2t=np.zeros(n+2); coetg3t=np.zeros(n+2); coetg4t=np.zeros(n+2)
        for i in range(n+2):
            if it==0:
                if i==0:                
                    coetg1[i]=it+2; coetg2[i]=it+2; coetg3[i]=it+2; coetg4[i]=it+2

                elif i==1:
                    coetg1[i]=tK1; coetg2[i]=tK1; coetg3[i]=tK1; coetg4[i]=tK1            
            
            elif it>0:
                if i==0:                
                    coetg1t[i]=it+2; coetg2t[i]=it+2; coetg3t[i]=it+2; coetg4t[i]=it+2                    

                elif i==1:
                    coetg1t[i]=tK1; coetg2t[i]=tK1; coetg3t[i]=tK1; coetg4t[i]=tK1                 
        
        if it==0:
           coetg1[2:2+n]=y[:]; coetg2[2:2+n]=ps[:]; coetg3[2:2+n]=cof[:]; coetg4[2:2+n]=phicf[:]                   
            
        elif it>=1:
           coetg1t[2:2+n]=y[:]; coetg2t[2:2+n]=ps[:]; coetg3t[2:2+n]=cof[:]; coetg4t[2:2+n]=phicf[:]                                    
           coetg1=np.vstack((coetg1,coetg1t)); coetg2=np.vstack((coetg2,coetg2t))
           coetg3=np.vstack((coetg3,coetg3t)); coetg4=np.vstack((coetg4,coetg4t))
        
#        print("linea 175, coetg1")        
#        print(coetg1)
        
        paramT=(x,p,cof,phicf,cat_mayor,n,pathDir) 
        vri=rootSecantePlus2A(tK1,te2,paramT,0.001,1,store=False);
        s1=vri.shape
        
        if len(s1)==1: 
            tK1p=vri[1]
        elif len(s1)==2:
            f1=s1[0]-1    
            tK1p=vri[f1][1]                
                
        delt=abs(tK1p-tK1); tK1=tK1p        
        
        for i in range(n):    
            cat_mayor[i]=cpre_ing2_t(tK1,cat_mayor[i])        
        
        #print(cat_mayor)
        it=it+1
        
        if it>imaxt:
            break

    #disp(cof)
    p0phi=p/100
    if op_gid!=0:
        cof=coac(opa,prop,tK1,x,n,pathDir); 
        
        if op_gid==2:
            phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);              
        
    sc2=coetg1.shape;  #shape devuelve la cantidad de filas y columnas de un vector/matriz;
    
    if len(sc2)==1:        
        coetf1=np.zeros(n+2); coetf2=np.zeros(n+2); coetf3=np.zeros(n+2); coetf4=np.zeros(n+2);         
        coetf1=np.zeros((2,n+2)); coetf2=np.zeros((2,n+2)); 
        coetf3=np.zeros((2,n+2)); coetf4=np.zeros((2,n+2));
        
        coetf1[:1,:n+2]=coetma1[:]; coetf2[:1,:n+2]=coetma2[:]  
        coetf3[:1,:n+2]=coetma3[:]; coetf4[:1,:n+2]=coetma4[:]

        coetf1[1,:n+2]=coetg1[:]; coetf2[1,:n+2]=coetg2[:];
        coetf3[1,:n+2]=coetg3[:]; coetf4[1,:n+2]=coetg4[:];
                
        coetf3[1,2:2+n]=cof[:]; coetf4[1,2:2+n]=phicf[:]; t=coetf1[1]
        #print(coetf1)
        
    elif len(sc2)==2:  
        filsc2=sc2[0]
        #se debe tomar en cuenta que para utilizar dicha cantidad como índice de un vector/matriz debe 
        #restarsele uno
        #coetf1, coetf2, coetf3, coetf4 tomarán en cuenta las filas de coetma1, coetma2, coetma3, coetma4
        #y las filas de coetg1, coetg2, coetg3, coetg4
        #print(sc2)
        coetf1=np.zeros((filsc2+1,n+2)); coetf2=np.zeros((filsc2+1,n+2)); 
        coetf3=np.zeros((filsc2+1,n+2)); coetf4=np.zeros((filsc2+1,n+2)); 
    
        #en python, el ultimo valor de una asignacion de filas y/o matrices no se toma en cuenta
        #por ejemplo en b[0:2,0:3], para las filas se tomarán los valores de 0 y 1; para las 
        #columnas se utilizarán los valores de 0, 1 y 2. 
        
        #print(coetf1); print(coetma1); print("\n\n"); print(coetg1)        
        coetf1[0,:n+2]=coetma1[:]; coetf1[1:filsc2+2,:n+2]=coetg1[:]; 
        coetf2[0,:n+2]=coetma2[:]; coetf2[1:filsc2+2,:n+2]=coetg2[:];    
        coetf3[0,:n+2]=coetma3[:]; coetf3[1:filsc2+2,:n+2]=coetg3[:]; 
        coetf4[0,:n+2]=coetma4[:]; coetf4[1:filsc2+2,:n+2]=coetg4[:];    
    
        sc4=coetf1.shape;        
        #print(sc4)
        fil4=sc4[0]-1;  #print(fil4)
        #print(coetf1); print(phicf)
        
        coetf4[fil4,2:2+n]=phicf[:];     
        t=coetf1[fil4,1]; #print(coetf1)
    
#    print(coetf1)
    np.set_printoptions(precision=6); np.set_printoptions(suppress=True)
    
    coetf_gru=[coetf1,coetf2,coetf3,coetf4]
    car1="T"; car2="y"; car3="Tem"; nfile=r"\BurbujaT"; name=r"Burbuja T"
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)                 
    
    catalog=["burbuja",p,t,x,y,cof,phicf]
    #print("\n\n Linea 279 BurbT")    
    #print(catalog)
    #print("\n\n")
    return catalog

