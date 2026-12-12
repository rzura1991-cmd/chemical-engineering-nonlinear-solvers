# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 08:38:47 2017

@author: RAZZ
"""

import os
import numpy as np

def consEq(numc,T,T0,lf_cpH,lf_cpS,pathDir,itemRom,delH0,delG0):
    #print(pathDir)
    os.chdir(pathDir)
    dir2=os.path.abspath(r"..\..\Metodos_numericos"); os.chdir(dir2)
    import RomberT as Rombt
    
    dir3=os.path.join(pathDir,r"cal_HSK"); os.chdir(dir3)
    import CalcDH_DS as HS
        
    
    #print(dir3)
    Rcons=8.314
    lf_cpH_evalf=[HS.Int_cpH_evalf,lf_cpH,pathDir]; lf_cpS_evalf=[HS.Int_cpS_evalf,lf_cpS,pathDir]; 
    
    tol=0.0001
    #print(Int_cpH_evalf)
               
    IntH=Rombt.Romberg(numc,T0,T,lf_cpH_evalf,itemRom,tol); 
    #Rint=IntH[0]; #print(Rint)
    delH=IntH[1]/Rcons; #print(delH)

    IntS=Rombt.Romberg(numc,T0,T,lf_cpS_evalf,itemRom,tol); 
    #Rint=IntS[0]; #print(Rint)
    delS=IntS[1]/Rcons; #print(delS)
    
    K0=np.exp(-delG0/(Rcons*T0))
    K1=np.exp(delH0*(1-T0/T)/(Rcons*T0))
    K2=np.exp(-delH/T+delS)

    K=K0*K1*K2

    return K
    

def comEq(e,mol_ini,lv,K,P):
    
    n=len(lv)
       
    molv=[]
    for i in range(n):
        molv.append(mol_ini[i]+lv[i]*e)
    
    molT=sum(molv)
        
    compv=[]; fc=1

    for i in range(n):
        
        compv.append(molv[i]/molT)
        
        if lv[i]!=0:
            fc=(compv[i])**(lv[i])*fc
        
        elif lv[i]==0:
            fc=fc*1
        
    #print(lv)
    v=sum(lv);     
    
    fun=-K*(P**(-v))+fc
    #print("fun"); print(fun)    
    
    return fun    
    

def Rlimit(mol_ini,lv,K):
    n=len(mol_ini)

    cont=0; e_limit=[]; ek=[]; iv=[]
    
    for i in range(n):
    
        if lv[i]<0:
            if abs(lv[i])>0:                
                e_limit.append((0-mol_ini[i])/(lv[i]))
                iv.append(i); #print("i"); print(iv(cont))                        
                cont=cont+1                
                
    ek.extend([e_limit,iv]); #print(ek)

    cont=0;
    lnr=len(e_limit); mol_rxn=np.zeros((lnr,n)); minv=[]; iv2=[]; iv3=[]
    
    #print(iv)
    for i in range(n):
                
        if np.any(i==np.array(iv)):            

            for j in range(n):
                mol_rxn[cont,j]=mol_ini[j]+lv[j]*e_limit[cont]
                        
                        
            if np.all(mol_rxn[cont,:]>=0):
                #print(mol_rxn(cont2,:)
                
                minv.append(min(mol_rxn[cont,:]))
            
                iv2.append(i); #print("iv2(cont3)"); print(iv2(cont3))
                iv3.append(cont); #print("iv3(cont3)"); print(iv3(cont3))                  
            
            cont=cont+1
            
    #print("minv"); disp(minv); 
    
    s=np.array(minv).shape; #print(s)

    if len(s)==1:
#        print(e_limit)
        e_max=e_limit[iv3[0]]; #print(e_max)
        #e0=e_max/2;    
    else:
        e_max=e_limit[iv3[0]]; 
    
    return e_max
    
    
#mol_ini=[7.8,10.8,0,81.4]; lv=[-1,-1,1,0]; K=85; e=7.9995; P=1
#fun=comEq(e,mol_ini,lv,K,P); print(fun)

#e_eq=Rlimit(mol_ini,lv,K)
#print(e_eq)
#pathDir=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoII\Equilibrio_rxns");
#dir1=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoII\Equilibrio_rxns\cal_HSK"); 
#os.chdir(dir1)
#import CalcDH_DS as HS

#dir2=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\Metodos_numericos"); 
#os.chdir(dir2)
#import RomberT as Rombt

#Rcons=8.314
#f1=HS.cpH_SVN; f2=HS.cpH_SVN; f3=HS.cpH_SVN; f4=HS.cpH_SVN; 
#l1=[[3.376,0.557E-3,0E-6,-0.031E5],Rcons]; v1=-1
#l2=[[3.47,1.45E-3,0E-6,0.121E5],Rcons]; v2=-1
#l3=[[5.457,1.045E-3,0E-6,-1.157E5],Rcons]; v3=1
#l4=[[3.249,0.422E-3,0E-6,0.083E5],Rcons]; v4=1
#
#delH0=-41166; delG0=-28618; itemRom=10
#numc=4; T=1100; T0=298.15;
#
#lf=[f1,f2,f3,f4]; lc=[l1,l2,l3,l4]; lv=[v1,v2,v3,v4]
#lf_cpH=[lf,lc,lv]; lf_cpS=[lf,lc,lv]
#K=cK(numc,T,T0,lf_cpH,lf_cpS,pathDir,itemRom,delH0,delG0)
#  
#print(K)

#Rcons=8.314
#l1=[[1.424,14.397E-3,-4.392E-6,0E5],Rcons]; f1=HS.cpH_SVN; v1=-1
#l2=[[3.47,1.45E-3,0E-6,0.1210E5],Rcons]; f2=HS.cpH_SVN; v2=-1
#l3=[[3.518,20.001E-3,-6.0020E-6,0E5],Rcons]; f3=HS.cpH_SVN; v3=1
#delH0=-45792; delG0=-8378
#lv=[-1,-1,1]; #K=85;
#P=1.01325;
#
#lc=[l1,l2,l3]; lf=[f1,f2,f3]; lv=[v1,v2,v3]
#lf_cpH=[lf,lc,lv]; lf_cpS=[lf,lc,lv]
#lf_cpH_evalf=[HS.Int_cpH_evalf,lf_cpH,pathDir]; lf_cpS_evalf=[HS.Int_cpS_evalf,lf_cpS,pathDir];
#
#itemRom=10; tol=0.0001; 
#a=298.15; b=773.5
#numc=3
#(I,integ)=Rombt.Romberg(numc,a,b,lf_cpH_evalf,itemRom,tol)
