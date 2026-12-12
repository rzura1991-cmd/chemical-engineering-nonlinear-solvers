# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 18:47:34 2017

@author: RAZZ
"""

import numpy as np
import os

def phisat(catg1,Bii,Tsis,pathDir):
    
    dir2=os.path.join(pathDir,r"tsat_cal"); 
#    print(dir2)    
    os.chdir(dir2)  
    from fpres_vap import Psat          
    
    #print(Tsis); print(catg1)
    PsatKpa=Psat(Tsis,catg1); #print(PsatKpa)
    Psatbar=PsatKpa/100
    fun=np.exp((Bii*Psatbar)/(Tsis*83.14))#presiones en bar, volumen molar en cm^3/mol y temperatura en K
    
    return fun    
    

def phiCM(Tsis,Psis,cat_mayor,B,opi,opB,n,pathDir,param):                
      
    if opB==1: #sin coeficientes del virial         
        w=B[0][:]; tc=B[1][:]; vc=B[2][:]; zc=B[3][:]; 
        pcKpa=B[4][:]; pc_bar=np.array(pcKpa)/100
        pc=pc_bar.tolist()        
        del B; 
         
        T=Tsis*np.ones(n);
         
        tr=T/tc;
         
        wm=np.zeros((n,n)); tcm=np.zeros((n,n)); vcm=np.zeros((n,n));
        zcm=np.zeros((n,n)); pcm=np.zeros((n,n)); trm=np.zeros((n,n))
         
        #print(wm)
        for i in range(n):
           for j in range(n):
               if i==j:
                   wm[i][j]=w[j]
                   tcm[i][j]=tc[j]
                   vcm[i][j]=vc[j]
                   zcm[i][j]=zc[j]
                   pcm[i][j]=pc[j]
                   trm[i][j]=tr[j]
                                                            
               elif i!=j:
                   wm[i][j]=0.5*(w[i]+w[j]);
                   wm[j][i]=wm[i][j]
                    
                   tcm[i][j]=(tc[i]*tc[j])**0.5;
                   tcm[j][i]=tcm[i,j]
                    
                   vcm[i][j]=((vc[i]**(1/3)+vc[j]**(1/3))/2)**3; 
                   vcm[j][i]=vcm[i,j]
                    
                   zcm[i][j]=(zc[i]+zc[j])/2;
                   zcm[j][i]=zcm[i,j]
                    
                   pcm[i][j]=zcm[i,j]*83.14*tcm[i][j]/vcm[i,j]; 
                   pcm[j][i]=pcm[i][j]
 
                   trm[i][j]=Tsis/tcm[i][j]; 
                   trm[j][i]=trm[i][j]                  

#        print("Esta es la matriz de w")
#        print(wm); print(tcm); print(vcm); print(zcm); print(pcm); print(trm)
        
        Bn_r=np.zeros((n,n)); Bn_i=np.zeros(n); B0=np.zeros(n); B1=np.zeros(n)
        
        for i in range(n):
            for j in range(n):
                if opi!=1:
                   B0[j]=0.083-0.422/(trm[i][j]**1.6);
                   B1[j]=0.139-0.172/(trm[i][j]**4.2);
                   Bn_r[i][j]=(B0[j]+B1[j]*wm[i][j])*83.14*tcm[i][j]/pcm[i][j];
                   Bn_r[j][i]=Bn_r[i][j]
                
                elif opi==1:
                    if i==j:
                        B0[j]=0.083-0.422/(trm[i][j]**1.6);
                        B1[j]=0.139-0.172/(trm[i][j]**4.2);
                    
                        Bn_i[i]=(B0[j]+B1[j]*wm[i][j])*83.14*tcm[i][j]/pcm[i][j];                                            
        
    
    ##Ahora se calcula los coeficientes de fugacidad para opB=1 o para opB=2
    if opi==1:
        if opB==1:          
            B=np.zeros(n); B=Bn_i[:]; #print(B)
            
        ln_phi_solid=np.zeros(n); phi_solid=np.zeros(n); phis=np.zeros(n); phiM=np.zeros(n)
        
        for i in range(n):
            ln_phi_solid[i]=Psis*B[i]/(83.14*Tsis);
            phi_solid[i]=np.exp(ln_phi_solid[i]); phis[i]=phisat(cat_mayor[i],B[i],Tsis,pathDir)
            phiM[i]=phi_solid[i]/phis[i];                          
            
            #print(B)        
            #SE NECESITA LA MATRIZ PARA EL CALCULO DE LOS Bij             
            #print("Estos son phi_solid"); #print(phi_solid); #print("Estos son phi_sat"); #print(phis);

        tabl_calc=phiM[:]; 
        
    elif opi!=1:
        if opB==1:        
            B=np.zeros((n,n)); B=Bn_r[:];
#        print(B)
        
        if param is not None: 
            y=param
            delta_ji=np.zeros((n,n)); delta_jk=np.zeros((n,n)); pro=np.zeros((n,n));
            sp_k=np.zeros(n); sp_i=np.zeros(n)
                
        expr_corch=np.zeros(n); 
        ln_phi_sol=np.zeros(n); phi_sol=np.zeros(n); phis=np.zeros(n); phiM=np.zeros(n)
        
        for i in range(n):
            for j in range(n):                
                if j==i:
                        delta_ji[j][i]=0  
                        
                if j>i:                
                    delta_ji[j][i]=2*B[j][i]-B[j][j]-B[i][i];
                    delta_ji[i][j]=delta_ji[j][i]                                                        

#        print(delta_ji);

        for j in range(n):        
            for k in range(n):                  
                if k==j:
                    delta_jk[k][j]=0
                                            
                if k>j:                        
                    delta_jk[j][k]=2*B[j][k]-B[j][j]-B[k][k];
                    delta_jk[k][j]=delta_ji[j][k]         
        
#        print(delta_jk)        
#        
        for i in range(n):
            for j in range(n):                                
                for k in range(n):                                  
                    #print(delta_ji(j,i)); print(delta_jk(j,k))
                    #print(y(1,j)); print(y(1,k))
                    
                    pro[j][k]=y[j]*y[k]*(2*delta_ji[j][i]-delta_jk[j][k])
              
                sp_k[j]=sum(pro[j][:])
            
#            print("linea 148, pro")
#            print(pro)

#           print("linea 135")                  
            #print("Esta es la suma de sp_k")
            #print("linea 134 phiCM")                
            #print(sp_k[i,j])
            
#            print("linea 157, sp_k")
#            print(sp_k)
            sp_i[i]=sum(sp_k)
            #print("Esta es la suma de sp_i")
#            print("linea 161, sp_i, B")            
#            print(sp_i[i])
#            print(B[i][i])
            
            expr_corch[i]=B[i][i]+0.5*sp_i[i]
            #print("Esta es la expresión de expr_corch")
            #print(expr_corch(1,i))
                                
            ln_phi_sol[i]=Psis*(expr_corch[i])/(83.14*Tsis);
            phi_sol[i]=np.exp(ln_phi_sol[i]); phis[i]=phisat(cat_mayor[i],B[i][i],Tsis,pathDir)
            phiM[i]=phi_sol[i]/phis[i]; #print(phi_sol1)

        tabl_calc=phiM[:];              
                   
    return tabl_calc
