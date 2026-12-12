# -*- coding: utf-8 -*-
"""
Created on Mon Mar 20 21:59:02 2017

@author: RAZZ
"""

import numpy as np

def UNIFAC2(Tsis,x):

    n=2

    dfil=4; dcol=3+n

    tabRk_Qk=np.zeros((dfil,dcol))
    tabRk_Qk[0]=[1,0.9011,0.848,1,0]; 
    tabRk_Qk[1]=[2,0.6744,0.540,2,0]; 
    tabRk_Qk[2]=[15,1.000,1.200,1,0]
    tabRk_Qk[3]=[17,0.920,1.400,0,1]; 

    Rk=np.zeros((dfil,1)); Qk=np.zeros((dfil,1)); vki=np.zeros((dfil,n));
    Rk[:]=tabRk_Qk[:,[1]]; Qk[:]=tabRk_Qk[:,[2]]; 
    vki[:]=tabRk_Qk[:,3:dcol+1]; 
    
#    print("vk"); print(vki)
#    
#    
#    vk2=tabRk_Qk[:4,1:2]; print(vk2)

#    print("Rk"); print(Rk); 
#    print("Qk"); print(Qk)

    nk=dfil; ni=n

    ri=[]; 
    for i in range(ni):
        sri=[]    
        for k in range(nk):
            fit=vki[k][i]*Rk[k]; sri.append(fit)
                
        rit=sum(sri); ri.append(rit)


    qi=[]; 
    for i in range(ni):
        sqi=[]    
        for k in range(nk):
            fit=vki[k][i]*Qk[k]; sqi.append(fit)
        
        qit=sum(sqi); qi.append(qit)
        
#    print(qi)

    eki=np.zeros((nk,ni));

    for k in range(nk):
        for i in range(ni):
            eki[k][i]=vki[k][i]*Qk[k]/qi[i]
    
#    print(eki)

    amk=np.zeros((nk,nk))
    amk[0][0]=0; amk[0][1]=0; amk[0][2]=986.5; amk[0][3]=1318; 
    amk[1][0]=0; amk[1][1]=0; amk[1][2]=986.5; amk[1][3]=1318;  
    amk[2][0]=156.4; amk[2][1]=156.4; amk[2][2]=0; amk[2][3]=353.5;
    amk[3][0]=300; amk[3][1]=300; amk[3][2]=-229.1; amk[3][3]=0;    
    
#    print(amk)    
    
    tau_mk=np.zeros((nk,nk))
    for m in range(nk):
        for k in range(nk):
            tau_mk[m][k]=np.exp(-amk[m][k]/Tsis)


    bik=np.zeros((ni,nk))
    for i in range(ni):
        for k in range(nk):
            smk=[]
            for m in range(nk):
                fit=eki[m][i]*tau_mk[m][k]; smk.append(fit)            
        
            bik[i][k]=sum(smk)     
     
#    print(bik)     
    
    tek=[]
    for k in range(nk):
        sn=[]    
        for i in range(ni):
            snt=x[i]*qi[i]*eki[k][i]; sn.append(snt)
    
        num=sum(sn)
    
        sd=[]    
        for i in range(ni):
            sdt=x[i]*qi[i]; sd.append(sdt)
    
        den=sum(sd); tekt=num/den; tek.append(tekt)


    sk=[]
    for k in range(nk):
        suk=[]    
        for m in range(nk):
            fit=tek[m]*tau_mk[m][k]; suk.append(fit)
    
        sk.append(sum(suk))
        
#    print(sk)

    Ji=np.zeros(ni)
    for i in range(ni):
        sd=[]
        for j in range(ni):
            sdt=ri[j]*x[j]; sd.append(sdt)
    
        den=sum(sd); Ji[i]=ri[i]/den


    Li=np.zeros(ni)
    for i in range(ni):
        sd=[]
        for j in range(ni):
            sdt=qi[j]*x[j]; sd.append(sdt)
    
        den=sum(sd); #print("den1, Li"); print(den)
    
        Li[i]=qi[i]/den
    
#    print("Li, Ji"); print(Li); print(Ji)

    ln_coetiC=[]
    for i in range(ni):
    
        ln_coetitCt=1-Ji[i]+np.log(Ji[i])-5*qi[i]*(1-Ji[i]/Li[i]+np.log(Ji[i]/Li[i]))
        ln_coetiC.append(ln_coetitCt)
    
#    print(ln_coetiC)    
    
    fc=[]; ln_coetiR=[]
    for i in range(ni):
        sfi=[]    
        for k in range(nk):
            fit=tek[k]*bik[i][k]/sk[k]-eki[k][i]*np.log(bik[i][k]/sk[k])
            sfi.append(fit)
    
        fc.append(sum(sfi))
    
        ln_coetiRt=qi[i]*(1-fc[i]); ln_coetiR.append(ln_coetiRt)    
    

    ln_coeti=np.array(ln_coetiC)+np.array(ln_coetiR)
    coeti=np.exp(ln_coeti); coeti=coeti.reshape(n)
    
    
    return coeti
    
#Tsis=360.15; x=[0.3,0.7]
#cof=UNIFAC2(Tsis,x)
#print(cof)