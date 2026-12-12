# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 15:01:42 2017

@author: RAZZ
"""

import numpy as np

def TrapEq(nit,numc,a,b,lfun_pri):
        
    fun=lfun_pri[0]; lfun_sec=lfun_pri[1]; pathDir=lfun_pri[2]
    h=(b-a)/nit; #print(h)
    x=a
    
    suma=fun(x,lfun_sec,numc,pathDir); #print("linea 25 RomberT %f" % suma)

    for i in range(nit-1):
        x=x+h  
        
        suma=suma+2*fun(x,lfun_sec,numc,pathDir)
        
    suma=suma+fun(b,lfun_sec,numc,pathDir)
    
    res=(b-a)*suma/(2*nit)
    
    return res
    
                    
def Romberg(numc,a,b,lfun,itermax,tol):
    #print(lfun)
    I=np.zeros((10,10))
    nit=1
    #print(lfun)
    I[0,0]=TrapEq(nit,numc,a,b,lfun)
#    print("primer valor de I")
#    print(I[0,0])
    it=0    
    ea=10; es=tol*100
    
    while ea>=es:
        
        it=it+1; #print("iter: %d" % iter); 
        nit=2**it; #print("nit: %d" % nit)
        
        iterI=it-1 #porque en Python el primer índice es de 0
        (fil,col)=np.array(I).shape
        
        if iterI+1>fil:
            I=np.vstack((I,np.zeros((1,col))))
        
        #print(iterI+1)
        I[iterI+1,0]=TrapEq(nit,numc,a,b,lfun); #print(I[iterI+1,0])
        
        #print("hola linea 56"); print
        for k in range(1,it+1):
            
            j=1+iterI-k
            
            if j>col:
                I=np.hstack(I,np.zeros((fil,1)))
            
            kcof=k+1; 
            
            I[j,k]=(4**(kcof-1)*I[j+1,k-1]-I[j,k-1])/(4**(kcof-1)-1); #print(I[j,k])
                        
            
       # print(I[0,iterI+1]); print(I[0,iterI]); print(I[0,iterI+1])
        
        ea=abs((I[0,iterI+1]-I[0,iterI])/I[0,iterI+1])*100
        
        if it>=itermax: 
            break
                
    ultI=I[0,iterI+1]
    res=[np.array(I),ultI]; #print(np.array(I)); print(ultI)
    
    return res
    

#def y=f(x)
#    y=0.2+25*x-200*x**2+675*x**3-900*x**4+400*x**5
#
#
#def y=f1(x)
#    y=x**2-2*x+1
#
#

#n=1;
#res=TrapEq(n,a,b,cpH)
#print(res)

#Rcons=8.314
#l1=[[1.702,9.081E-3,-2.164E-6,0],Rcons]

#import os
#path1=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoII\Equilibrio_rxns")
#path2=os.path.join(path1,r"cal_HSK"); os.chdir(path2)
#import CalcDH_DS as HS
##import cK
## 
#path3=os.path.join(path1,r"cal_HSK"); os.chdir(path3)
###print(path3)
#import CalcDH_DS as HS
##
#itermax=10; tol=0.0001; numc=1
#
#lf_cpH=[HS.cpH_SVN,l1]; lf_cpH_evalf=[HS.Int_cpH_evalf,lf_cpH,path1];
#
#a=260+273.15; b=600+273.15;
#(I,integ)=Romberg(numc,a,b,lf_cpH_evalf,itermax,tol)
#print(I); print(integ)
#

#ejemplo Watson-Ragatz
#Rcons=8.314
#l1=[[1.424,14.397E-3,-4.392E-6,0E5],Rcons]; f1=HS.cpH_SVN; v1=-1
#l2=[[3.47,1.45E-3,0E-6,0.1210E5],Rcons]; f2=HS.cpH_SVN; v2=-1
#l3=[[3.518,20.001E-3,-6.0020E-6,0E5],Rcons]; f3=HS.cpH_SVN; v3=1
#delH0=-45792; delG0=-8378
#mol_ini=[1,1,0]; 
#lv=[-1,-1,1]; #K=85;
#P=1.01325;
#
#lc=[l1,l2,l3]; lf=[f1,f2,f3]; lv=[v1,v2,v3]
#lf_cpH=[lf,lc,lv]; lf_cpS=[lf,lc,lv]
#lf_cpH_evalf=[HS.Int_cpH_evalf,lf_cpH,path1]; lf_cpS_evalf=[HS.Int_cpS_evalf,lf_cpS,path1];
#
#itemRom=10; tol=0.0001; 
#a=298.15; b=773.5
#numc=3
#(I,integ)=Romberg(numc,a,b,lf_cpH_evalf,itemRom,tol)
##Ejemplos Van Ness
#numc=3; T0=298.15; T=418.15
#(tab_intH,IntH)=Romberg(numc,T0,T,lf_cpH_evalf,itemRom,tol)
#delH=IntH/Rcons; print(tab_intH); print(delH)
#
#(tab_intS,IntS)=Romberg(numc,T0,T,lf_cpS_evalf,itemRom,tol)
#delS=IntS/Rcons; print(tab_intS); print(delS)

#itermax=10; tol=0.0001
#res2=Romberg(a,b,cpH,itermax,tol)
#print(res2)
#
#a=533.15; b=873.15

#a=298.15; b=1073.15
#itermax=10; tol=0.0001; 
#
##l1=list(1.702,9.081E-3,-2.164E-6,0)
#l1=list(-7.663,10.815E-3,-3.45E-6,-0.135E5)
#lf_cpH=list(cpH,l1)
#lf_cpH_evalf=list(cpH_evalf,lf_cpH)
#
#Hint=Romberg(a,b,lf_cpH_evalf,itermax,tol); Rcons=8.314
#delH=Rcons*Hint
#print(delH)
#
