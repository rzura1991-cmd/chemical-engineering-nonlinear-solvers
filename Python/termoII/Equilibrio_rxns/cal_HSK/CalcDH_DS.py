# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 09:16:58 2017

@author: RAZZ
"""
import numpy as np
import os 


def cpH_SVN(t,l1):
    #disp(l1)
    ccp=l1[0]; Rcons=l1[1]
    A=ccp[0]; B=ccp[1]; C=ccp[2]; D=ccp[3]; 
    y=(A+B*t+C*t**2+D*t**-2)*Rcons

    return y


def cpH_Prausnitz_4ed(t,l1):
    A=l1[0]; B=l1[1]; C=l1[2]; D=l1[3];
    y=A+B*t+C*t**2+D*t**3
    
    return y


def cpH_Prausnitz_5ed(t,l1):
    ccp=l1[0]; Rcons=l1[1]
    a0=ccp[0]; a1=ccp[1]; a2=ccp[2]; a3=ccp[3]; a4=ccp[4]; Rcons=l1[1]
    y=(a0+a1*t+a2*t**2+a3*t**3+a4*t**4)*Rcons
    
    return y


def cpH_Perry7_1(t,l1):
    #disp(t); disp(l1)
    C1=l1[0]; C2=l1[1]; C3=l1[2]; C4=l1[3]; C5=l1[4]
    y=(C1+C2*((C3/t)/np.sinh(C3/t))**2+C4*((C5/t)/np.cosh(C5/t))**2)/1000

    return y


def cpH_Perry7_2(t,l1):
    C1=l1[0]; C2=l1[1]; C3=l1[2]; C4=l1[3]; C5=l1[4]
    y=C1+C2*t+C3*t**2+C4*t**3+C5*t**4
    
    return y


def cpH_Perry7_3(t,l1):
    C1=l1[0]; C2=l1[1]; C3=l1[2]; C4=l1(4)
    y=C1+C2*np.ln(t)+C3/t+C4*t

    return y
    

def cpH_Perry8_1(t,l1):
    C1=l1[0]; C2=l1[1]; C3=l1[2]; C4=l1[3]; C5=l1[4]
    y=C1+C2*t+C3*t**2+C4*t**3+C5*t**4

    return y


def cpH_Perry8_2(t,l1):
    C1=l1[0]; C2=l1[1]; C3=l1[2]; C4=l1[3]; C5=l1[4]
    y=C1+C2*((C3/t)/np.sinh(C3/t))**2+C4*((C5/t)/np.cosh(C5/t))**2

    return y


def Int_cpH_evalf(t,lf_cpH,numc,pathDir):
    #disp("hola Int_cpH_evalf")
        
    if numc==1:        
        y = lf_cpH[0](t,lf_cpH[1]);
        #cinstr=[instr,lf_cpH]
        
    elif numc>1:        
        dir1=os.path.join(pathDir,r"opcionesRxn"); os.chdir(dir1)
        import func_cad as fncad        
        #disp(dir1)    
        
        car="func";
        lf=lf_cpH[0]; lc=lf_cpH[1]; lv=lf_cpH[2]

        vf=fncad.func_def(car,numc); exec(vf); #print(vf)
        sum_fun=fncad.func_cad_impH(car,lv,numc)
        #print(sum_fun)        
        
        y=eval(sum_fun); #print("y: "); print(y)

    return y


def Int_cpS_evalf(t,lf_cpS,numc,pathDir):
    #disp("hola")
    
    if numc==1:        
        y = lf_cpS[0](t,lf_cpS[1])/t;        
        
    elif numc>1:
        dir1=os.path.join(pathDir,r"opcionesRxn"); os.chdir(dir1)
        import func_cad as fncad
                
        car="func";
        lf=lf_cpS[0]; lc=lf_cpS[1]; lv=lf_cpS[2]; 
        vf=fncad.func_def(car,numc); exec(vf); 
        sum_fun=fncad.func_cad_impS(car,lv,numc)
        
        y=eval(sum_fun); #print("y: "); print(y)
        
    return y
  
      
#Rcons=8.314
#l1=[[1.424,14.397E-3,-4.392E-6,0E5],Rcons]; f1=cpH_SVN; v1=-1
#l2=[[3.47,1.45E-3,0E-6,0.1210E5],Rcons]; f2=cpH_SVN; v2=1
#lf=[f1,f2]; lc=[l1,l2]; lv=[v1,v2]
#lf_cpH=[lf,lc,lv]
##lf_cpH=[f1,l1]
#numc=2
#t=300; 
#pathDir=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoII\Equilibrio_rxns")
#
#I=Int_cpH_evalf(t,lf_cpH,numc,pathDir)
#print(I)
##t=cpH_SVN(t,l1); print(t)
##
