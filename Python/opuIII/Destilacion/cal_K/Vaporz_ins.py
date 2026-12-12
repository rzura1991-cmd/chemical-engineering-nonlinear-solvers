# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 18:45:12 2017

@author: RAZZ
"""

#Programa para valores K

import os
import numpy as np
from numpy import linalg as LA

def vpsat(t,cat_mayor,pathDir):
    dir1=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir1)  
    from fpres_vap import Psat    
    
    s=len(cat_mayor)    
    #print("linea 4 de psat para cat_mayor")  
    #print(cat_mayor)  

    #print("Inicia el while")
    psat=np.zeros(s)    
    for i in range(s):
        #print(cat_mayor(i))  
        psat[i]=Psat(t,cat_mayor[i])        
    
    return psat


def x(z,K,v):
    s1=len(z); 
    
    valorx=np.zeros(len(z))    
    for i in range(s1):
        valorx[i]=z[i]/(1+v*(K[i]-1)) 
    
    sum_x=sum(valorx)
    
    for i in range(s1):
        valorx[i]=valorx[i]/sum_x     
    
    return valorx


def valini(op_gid,prsis,prburb,prroc,param):
    
    #print("linea 43")
#    print(param)
    frac=(prsis-prburb)/(prroc-prburb); v=frac
    
    if op_gid==0 and param is None:
        est_ini=[v]
    
    elif op_gid==1 and param is not None:
                
        coets=param[0]
        coet_burb=coets[0]; coet_roc=coets[1]; 

#        print("\nlinea 52")
#        print(coet_burb)
        s1=len(coet_burb);  #print(s1);
        
        coini=np.zeros(s1)
        for i in range(s1):            
            coini[i]=frac*(coet_roc[i]-coet_burb[i])+coet_burb[i]            
    
        est_ini=[v,coini]
        
   
    elif op_gid==2 and param is not None:
        
        coets=param[0]; phis=param[1]
        #print("linea 69 \n coets"); print(coets); print("phis"); print(phis)
        coet_burb=coets[0]; coet_roc=coets[1]; phi_burb=phis[0]; phi_roc=phis[1]
        
        #print(coet_burb)
        s1=len(coet_burb); #print(s1);
        
        coini=np.zeros(s1); phini=np.zeros(s1)
        for i in range(s1):                 
            coini[i]=frac*(coet_roc[i]-coet_burb[i])+coet_burb[i]
            
            phini[i]=frac*(phi_roc[i]-phi_burb[i])+phi_burb[i]            
    
        est_ini=[v,coini,phini]
    
    return est_ini
                  

def obtK(op_gid,psis,tsisK,psat,n,pathDir,param):
    
    dir1=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir1) 
    from coac import coac
    
    if op_gid==1:
        lpar_act=param
        opa=lpar_act[0]; prop=lpar_act[1]; valorx=lpar_act[2]
        #print("linea 9 K, opa, prop, valorx")
        #print(opa); print(prop); print(valorx)        
        cof=coac(opa,prop,tsisK,valorx,n,pathDir)   
        
        K=cof*psat/psis
        
    elif op_gid==2:
        y=param;        
        dir2=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir2)
        from phiCM import phiCM
                
        lpar_act=param[0]; lpar_phi=param[1];
        opa=lpar_act[0]; prop=lpar_act[1]; valorx=lpar_act[2]
        #print("Estos son parametros para calculos de los cof de actividad y")
        #print(v_act); print(aij); print(valorx)
        #print("Aqui termina")
        
        #print("linea 27 obtK, cof, phi,psat")
        cat_mayor=lpar_phi[0]; B=lpar_phi[1]; opi=lpar_phi[2]; opB=lpar_phi[3]; y=lpar_phi[4]
        cof=coac(opa,prop,tsisK,valorx,n,pathDir);     
        p0phi=psis/100; phi=phiCM(tsisK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y)           
        K=cof*psat/(phi*psis)
        #print(cof); print(phi); print(psat); print("\n\n\n")
    return K
    

def fK(v,op_gid,K,z):
    s1=len(z);
        
    for i in range(s1):
        if i==0:
            den=1+v*(K[i]-1)
            num=z[i]*(K[i]-1)
            funK=num/den
        else:
           den=1+v*(K[i]-1)
           num=z[i]*(K[i]-1)
           funK=funK+num/den       
    
    return funK


def vi(op_gid,op_p,psis,tsis,z,lpk,n,pathDir,imp,param):   
    
    tsisK=tsis #+273.15

    vprop=lpk[0]
#    print("op_gid"); print(op_gid)
#    print("op_p"); print(op_p)
#    print("vprop"); print(vprop)
#    print("psis"); print(psis)
#    print("tsis"); print(tsis)    
#    print("z"); print(z)
#    print("lpk"); print(lpk)
#    print("n"); print(n)
#    print("pathDir"); print(pathDir)
#    print("imp"); print(imp)
#    print("param"); print(param)
    vprbur=vprop[0]; vprroc=vprop[1]
    cat_mayor=lpk[1]; 
    
    if op_gid==0:
        
        if op_p==1:
            pbur=vprbur; proc=vprroc     
            
            if psis<pbur:
                if psis>proc:
                    #print("linea 153, Vaporz_ins, op_gid, psis, pbur, proc")
                    param1=None
                    #print(op_gid); print(psis); print(pbur); print(proc)           
                    est_ini=valini(op_gid,psis,pbur,proc,param1)
                    #print(est_ini)
                    
                    param2=None
                    res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,param2)
                                        
                else:
                    print("\n\tEl sistema existe como vapor sobrecalentado.")
                    print("\n\tLa presión del sistema es %f" % psis)
                    print("\n\tLa presión de burbuja a t=%f K es %f" % (tsisK,pbur))
                    print("\n\tLa presión de rocío a t=%f K es %f" % (tsisK,proc))                    
                    res=0
                
            else:
                print("\nEl sistema existe como liquido subenfriado.")                
                print("\n\tLa presión del sistema es %f" % psis)
                print("\n\tLa presión de burbuja a t=%f K es %f" % (tsisK,pbur))
                print("\n\tLa presión de rocío a t=%f K es %f" % (tsisK,proc))
                res=0
                        
        elif op_p==2:        
            tbur=vprbur; troc=vprroc;
             
            if tsisK>tbur:
                if tsisK<troc:
                    param1=None
                    est_ini=valini(op_gid,tsisK,tbur,troc,param1)
                    
                    param2=None
                    res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,param2)
                     
                else:
                    print("\n\tEl sistema existe como vapor sobrecalentado.")
                    print("\n\tLa temperatura del sistema es %f" % tsisK)
                    print("\n\tLa temperatura de burbuja a p=%f Kpa es %f" % (psis,tbur))
                    print("\n\tLa temperatura de rocío a p=%f Kpa es %f" % (psis,troc))                    
                    res=0
                  
            else:             
                print("\nEl sistema existe como liquido subenfriado.")                
                print("\n\tLa temperatura del sistema %f" % tsisK)
                print("\n\tLa temperatura de burbuja a p=%f Kpa es %f" % (psis,tbur))
                print("\n\tLa temperatura de rocío a p=%f Kpa es %f" % (psis,troc))
                res=0             
             
    
    elif op_gid==1:
        #print("op_p")
        #print(op_p)
#        print("\n")        
#        print(lpk)
#        print("\n")
#        print("linea 199")
#        print(lpk[2]); print(lpk[3])
#        print("linea 201")
        lpar_act=lpk[2]; vcof=lpk[3]; param1=[vcof]; param2=[lpar_act]
            
        if op_p==1:
            pbur=vprbur; 
            #print("linea 81 vi, pbur")
            #print(pbur)
            
            proc=vprroc; 
            #print("linea 85 vi, proc")
            #print(proc)
            
            #print("linea 88 vi, psis")
            #print(psis)
            
            if psis<pbur:
                if psis>proc:
                                        
                    est_ini=valini(op_gid,psis,pbur,proc,param1)                    
                    
                    res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,param2) 
                
                else:
                    print("\n\tEl sistema existe como vapor sobrecalentado.")
                    print("\n\tLa presión del sistema es %f" % psis)
                    print("\n\tLa presión de burbuja a t=%f K es %f" % (tsisK,pbur))
                    print("\n\tLa presión de rocío a t=%f K es %f" % (tsisK,proc))                    
                    res=0
                
            else:
                print("\nEl sistema existe como liquido subenfriado.")                
                print("\n\tLa presión del sistema es %f" % psis)
                print("\n\tLa presión de burbuja a t=%f K es %f" % (tsisK,pbur))
                print("\n\tLa presión de rocío a t=%f K es %f" % (tsisK,proc))
                res=0
            
            
        elif op_p==2:
            tbur=vprbur; troc=vprroc             
            
#            print("linea 114, tbur")
#            print(tbur)
#            
#            print("linea 117, troc")
#            print(troc)
#            
#            print("linea 74, tsisK")
#            print(tsisK)
             
            if tsisK>tbur:
                if tsisK<troc:
                     
                     est_ini=valini(op_gid,tsisK,tbur,troc,param1)
#                     print(est_ini)
                     
                     res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,param2)
                                          
                else:
                    print("\n\tEl sistema existe como vapor sobrecalentado.")
                    print("\n\tLa temperatura del sistema es %f" % tsisK)
                    print("\n\tLa temperatura de burbuja a p=%f Kpa es %f" % (psis,tbur))
                    print("\n\tLa temperatura de rocío a p=%f Kpa es %f" % (psis,troc))
                    res=0
                  
            else:
                 print("\nEl sistema existe como liquido subenfriado.")                
                 print("\n\tLa temperatura del sistema %f" % (tsisK))
                 print("\n\tLa temperatura de burbuja a p=%f Kpa es %f" % (psis,tbur))
                 print("\n\tLa temperatura de rocío a p=%f Kpa es %f" % (psis,troc))
                 res=0

                                  
    elif op_gid==2:  
         
        lpar_act=lpk[2]; vcof=lpk[3]; lpar_phi=lpk[4]; vphi=lpk[5];   # print(lpar_phi        
        opi=param[0]; opB=param[1]; lpar_phi2=[lpar_phi,opi,opB]        
        
        
        param1=[vcof,vphi]; param2=[lpar_act,lpar_phi2]
        
        if op_p==1:           
            pbur=vprbur; proc=vprroc
            
            if psis<pbur:
                if psis>proc:
                    
                    est_ini=valini(op_gid,psis,pbur,proc,imp,param1)                    
                    

                    res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,param2)
                                        
                else:
                    print("\n\tEl sistema existe como vapor sobrecalentado.")
                    print("\n\tLa presión del sistema es %f" % (psis))
                    print("\n\tLa presión de burbuja a t=%f K es %f" % (tsisK,tbur))
                    print("\n\tLa presión de rocío a t=%f K es %f" % (tsisK,troc))
                    res=0
                
            else:
                print("\nEl sistema existe como liquido subenfriado.")                
                print("\n\tLa presión del sistema %f" % (psis))
                print("\n\tLa presión de burbuja a t=%f K es %f" % (tsisK,pbur))
                print("\n\tLa presión de rocío a t=%f K es %f" % (tsisK,proc))
                res=0
        
            #print("que rayos?:")
            #print(res)
            return res
            
        elif op_p==2:
                          
             tbur=vprbur; troc=vprroc
             #print("linea 313, tbur, troc"); print(tbur); print(troc)  
             
             if tsisK>tbur:
                  if tsisK<troc:
                      
                     est_ini=valini(op_gid,tsisK,tbur,troc,param1)                     
                     param=[lpar_act,lpar_phi2]
                     res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,param2)        
                     #print(res)
                     
                  else:
                     print("\n\tEl sistema existe como vapor sobrecalentado.")
                     print("\n\tLa temperatura del sistema es %f" % (tsisK))
                     print("\n\tLa temperatura de burbuja a p=%f Kpa es %f" % (psis,tbur))
                     print("\n\tLa temperatura de rocío a t=%f Kpa es %f" % (psis,troc))
                     res=0
                  
             else:
                 print("\nEl sistema existe como liquido subenfriado.")                 
                 print("\n\tLa temperatura del sistema es %f" % tsisK)
                 print("\n\tLa temperatura de burbuja a p=%f Kpa es %f" % (psis,tbur))
                 print("\n\tLa temperatura de rocío a p=%f Kpa es %f" % (psis,troc))
                 res=0
        
#             print("linea 341, res")
#             print(res)     
             return res
    

def calc_int(op_gid,psis,tsisK,z,cat_mayor,estini,n,pathDir,imp,param):           
    
    os.chdir(pathDir); #print(pathDir)
    dir1=os.path.abspath(r"..\..\Metodos_numericos");    
    os.chdir(dir1)
#   dir1=os.path.abspath(r"..\..\..\..\Python"); os.chdir(dir1)
#   dir3=os.path.join(dir1,r"Metodos_numericos"); print(dir3)
#   os.chdir(dir3)
#    
    from rootSecantePlus2Ap2 import rootSecantePlus2A
    
    os.chdir(pathDir);
    dir2=os.path.join(pathDir,r"opcionesK"); os.chdir(dir2)
    from imp_op_tab_Kcal import imp_op_tab_Kcal
    
    #print("linea 349 vaporz_ins, s1, z")    
    s1=len(z); print(s1); print(z)
    delx=np.ones(s1); dely=np.ones(s1); delv=1
    delxg=LA.norm(delx); delyg=LA.norm(s1);
    
    if op_gid==0:                 
        psat=vpsat(tsisK,cat_mayor,pathDir); #print(tsisK); print(tsisK-273.15); print(Psat)
        i=0          
        valork=[]; valorvx=[]; valorvy=[]; valorv=[]; 
        while delxg>0.0001 and delyg>0.0001 and delv>0.0001:
           if i==0:
               K=psat/psis #tsisK está en K, se debe convertir a centigrados para los psat
               v=estini[0]; delv=1;
               xnuevo=x(z,K,v); delxg=1; ynuevo=K*xnuevo; delyg=1
               xant=xnuevo[:]; yant=ynuevo[:]
                               
               valork.append(K); valorvx.append(xnuevo); valorvy.append(ynuevo); valorv.append(v)
           else:
               K=psat/psis; #print("Estos son los valores K"); 
               #print(K)
               
               paramfK=(op_gid,K,z); tol=0.0001; imax=30;
               vri1=rootSecantePlus2A(v,fK,paramfK,tol,imax,store=True);
               s1=vri1.shape
                
               if len(s1)==1:
                   v1=vri1[1]
               elif len(s1)==2:
                   f1=s1[0]-1
                   v1=vri1[f1,1];
                              
               delv=abs(v1-v); v=v1;
               
               xnuevo=x(z,K,v); #print(xnuevo); print(xant)
               delx=xnuevo-xant; 
               ynuevo=K*xnuevo; #print(ynuevo); print(yant)
               dely=ynuevo-yant;
               delxg=LA.norm(delx); delyg=LA.norm(dely);
               xant=xnuevo[:]; yant=ynuevo[:]
               
               valork.append(K); valorvx.append(xnuevo); valorvy.append(ynuevo); valorv.append(v)
                      
           i=i+1 
           if i>50:
               break                          
        
        l=len(valorv)
        it=np.array([i+1 for i in list(range(l))]).reshape(l,1);
        valorv=np.array(valorv).reshape(l,1);
        valorvx=np.array(valorvx); valorvy=np.array(valorvy); valork=np.array(valork)
                        
#        np.set_printoptions(precision=7)
      
        valorvx=np.hstack((it,valorv,valorvx))        
        valorvy=np.hstack((it,valorv,valorvy)); 
        valork=np.hstack((it,valorv,valork)); 
#        print("\nlinea 522")
#        print(valorvx); print("\n\n"); print(valork)
        
        tab_gru=[valorvx,valorvy,valork]; 
        car1="V"; car2_1="x"; car2_2="y"; car2_3="K"; car3="V"; nfile=r"\VapInst"; name=r"Vap Inst"
        print("\n")
        imp_op_tab_Kcal(tab_gru,n,car1,car2_1,car2_2,car2_3,car3,pathDir,imp,nfile,name)      
        print("\n")
        results=[v,xnuevo,ynuevo,K]; print(results)
        
        return results
        
    if op_gid==1:
        psat=vpsat(tsisK,cat_mayor,pathDir); 
#        print("linea 448")        
#        print(tsisK); 
        lpar_cat=param[0]; opa=lpar_cat[0]; prop=lpar_cat[1]# no debe eliminarse v o aij 
#        print("linea 451")        
#        print(opa); print(prop)                
        i=0                        
        valork=[]; valorvx=[]; valorvy=[]; valorv=[]; 
        while delxg>0.0001 and delyg>0.0001 and delv>0.0001:
           if i==0: 
               v=estini[0]; delv=1; 
               coet=estini[1];
               #print("Estas son las presiones de sat"); print(Psat);
               #print("Estos los coeficientes de actividad"); print(coet)
               K=psat*coet/psis #tsisK está en K, se debe convertir a centigrados para los psat
               #print("linea 63, calc_int, Vaporz_ins.sce, K"); print(K)
               xnuevo=x(z,K,v); delxg=1; ynuevo=K*xnuevo; delyg=1
               xant=xnuevo[:]; yant=ynuevo[:]
               valork.append(K); valorvx.append(xnuevo); valorvy.append(ynuevo); valorv.append(v)
#               print("linea 466 calc_int"); print(valork); print(valorvx); print(valorvy)
#               print(valorv)
               
           else:
               param=[opa,prop,xant]
               #print("linea 68 calc_int")
               #print(psat)
               K=obtK(1,psis,tsisK,psat,n,pathDir,param)               
               #print("linea 71, Vapaorz_ins.sce, K")
               #print(K)
               paramfK=(op_gid,K,z); tol=0.0001; imax=30;
               vri1=rootSecantePlus2A(v,fK,paramfK,tol,imax,store=True);
               s1=vri1.shape
               
               if len(s1)==1:
                   v1=vri1[1]
               elif len(s1)==2:
                   f1=s1[0]-1
                   v1=vri1[f1,1];
               
               delv=abs(v1-v); v=v1;
               
               xnuevo=x(z,K,v); delx=xnuevo-xant; ynuevo=K*xnuevo; dely=ynuevo-yant;
               delxg=LA.norm(delx); delyg=LA.norm(dely);
               xant=xnuevo[:]; yant=ynuevo[:]
               
               valork.append(K); valorvx.append(xnuevo); valorvy.append(ynuevo); valorv.append(v)
                      
           i=i+1 
           if i>50:
               break                  
        
        l=len(valorv)
        it=np.array([i+1 for i in list(range(l))]).reshape(l,1);
        valorv=np.array(valorv).reshape(l,1);
        valorvx=np.array(valorvx); valorvy=np.array(valorvy); valork=np.array(valork)
                        
        #np.set_printoptions(precision=6)
      
        valorvx=np.hstack((it,valorv,valorvx))        
        valorvy=np.hstack((it,valorv,valorvy)); 
        valork=np.hstack((it,valorv,valork)); 
#        print("\nlinea 522")
#        print(valorvx); print("\n"); print(valorvy); print("\n"); print(valork)
        
        tab_gru=[valorvx,valorvy,valork]; 
        car1="V"; car2_1="x"; car2_2="y"; car2_3="K"; car3="V"; nfile=r"\VapInst"; name=r"Vap Inst"
        print("\n")
        imp_op_tab_Kcal(tab_gru,n,car1,car2_1,car2_2,car2_3,car3,pathDir,imp,nfile,name)   
        print("\n")                  
        
        results=[v,xnuevo,ynuevo,K]; print(results)
    
        return results
                
    if op_gid==2:
        psat=vpsat(tsisK,cat_mayor,pathDir); #print(tsisK); print(tsisK-273.15); print(Psat)
        lpar_cat=param[0]; opa=lpar_cat[0]; prop=lpar_cat[1]
        lpar_phi=param[1]; B=lpar_phi[0]; opi=lpar_phi[1]; opB=lpar_phi[2]
        
#        print("linea 447")        
#        print(opB)
       # print("linea 442, delxg, delyg")
        #print(delxg); print(delyg)
        i=0; valork=[]; valorvx=[]; valorvy=[]; valorv=[]; 
        while delxg>0.0001 and delyg>0.0001 and delv>0.0001:
           if i==0:  
               v=estini[0]; delv=1; #print("linea 459, v"); print(v)
               coet=estini[1]; phi=estini[2]
#               print("coet"); print(coet); print("phi"); print(phi)
               
               K=psat*coet/(phi*psis) #tsisK está en K, se debe convertir a centigrados para los psat
               
               xnuevo=x(z,K,v); delxg=1;
#               print("linea 471 xnuevo"); print(xnuevo)
               ynuevo=K*xnuevo; 
#               print("ynuevo"); print(ynuevo)
               delyg=1

               xant=xnuevo[:]; yant=ynuevo[:]

               valork.append(K); valorvx.append(xnuevo); valorvy.append(ynuevo); valorv.append(v);               
             
           else:
               lpar_cat2=[opa,prop,xant]; lpar_phi2=[cat_mayor,B,opi,opB,yant]
               param=[lpar_cat2,lpar_phi2]
               #print(psis); print(tsisK); print(Psat); print(lpar_cat2); print(lpar_phi2)
               
               K=obtK(2,psis,tsisK,psat,n,pathDir,param); #print("linea 481: K, z, op_gid, v , iter %d" % i)
#               print(K); print(z); print(op_gid); print(v)
               
               paramfK=(op_gid,K,z); tol=0.0001; imax=30;
               vri1=rootSecantePlus2A(v,fK,paramfK,tol,imax,store=True);
               s1=vri1.shape
               
               if len(s1)==1:
                   v1=vri1[1]
               elif len(s1)==2:
                   f1=s1[0]-1
                   v1=vri1[f1,1];

               delv=abs(v1-v); v=v1;
               
               xnuevo=x(z,K,v); delx=xnuevo-xant; ynuevo=K*xnuevo; dely=ynuevo-yant;
#               print("linea 502 xnuevo iter %d" % i); print(xnuevo); print("ynuevo"); print(ynuevo)
               delxg=LA.norm(delx); delyg=LA.norm(dely);
               xant=xnuevo[:]; yant=ynuevo[:]
              
               valork.append(K); valorvx.append(xnuevo); valorvy.append(ynuevo); valorv.append(v)               
           i=i+1 
           if i>50:
               break
        
        l=len(valorv)
        it=np.array([i+1 for i in list(range(l))]).reshape(l,1);
        valorv=np.array(valorv).reshape(l,1);
        valorvx=np.array(valorvx); valorvy=np.array(valorvy); valork=np.array(valork)
                        
#        np.set_printoptions(precision=6)
      
        valorvx=np.hstack((it,valorv,valorvx))        
        valorvy=np.hstack((it,valorv,valorvy)); 
        valork=np.hstack((it,valorv,valork)); 
#        print("\nlinea 522")
#        print(valorvx); print("\n\n"); print(valork)        
        
        tab_gru=[valorvx,valorvy,valork]; 
        car1="V"; car2_1="x"; car2_2="y"; car2_3="K"; car3="V"; nfile=r"\VapInst"; name=r"Vap Inst"
        print("\n")
        imp_op_tab_Kcal(tab_gru,n,car1,car2_1,car2_2,car2_3,car3,pathDir,imp,nfile,name) 
        print("\n")
                   
        results=[v,xnuevo,ynuevo,K]
    
        return results


#op_gid=0; op_p=1; p=110; t=80; z=[0.45, 0.35, 0.2];
#Pbur=140.26943316384822; Proc=103.11411798554639
#
#vp=[140.26943316384822, 103.11411798554639]
#cat1=[110.0, 80.0, [4], [14.3145, 2756.22, 228.06], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version 12\\Python\\opuIII\\DestilacionInstantanea_valoresK']
#cat2=[110.0, 80.0, [4], [14.895, 3413.1, 250.523], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version 12\\Python\\opuIII\\DestilacionInstantanea_valoresK']
#cat3= [110.0, 80.0, [4], [14.7513, 3331.7, 227.6], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version 12\\Python\\opuIII\\DestilacionInstantanea_valoresK']
#cat_mayor=[cat1,cat2,cat3]
#lpk=[vp,cat_mayor]; n=3; 
#r_prin=os.path.abspath("..\..\DestilacionInstantanea_valoresK");
##print(r_prin)
#param=None
#resultados=vi(op_gid,op_p,p,t,z,lpk,n,r_prin,param)
#print(resultados)
#
#op_gid=1; op_p=1; p=93.1145; t=65; z=[0.3,0.4,0.3];
#Pbur=117.0985; Proc=69.1305
#vp=[Pbur,Proc]
#cat_mayor=[[93.1145, 65.0, [4], [14.3145, 2756.22, 228.06], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK'], [93.1145, 65.0, [4], [16.5785, 3638.27, 239.5], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK'], [93.1145, 65.0, [4], [16.3872, 3885.7, 230.17], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK']]
#opa=1; prop=[[74.05, 40.73, 18.07], np.array([[    0.  ,  -161.88,   291.27], [  583.11,     0.  ,   107.38], [ 1448.01,   469.55,     0.  ]])]
#lpar_act=[opa,prop]; 
#vcof=[np.array([ 1.51708296,  1.04809135,  1.64799018]), np.array([ 4.31832246,  1.42159714,  1.06627366])]
#lpk=[vp,cat_mayor,lpar_act,vcof]; n=3; 
#r_prin=os.path.abspath("..\..\DestilacionInstantanea_valoresK");
#print(r_prin)
#param=None
#resultados=vi(op_gid,op_p,p,t,z,lpk,n,r_prin,imp,param)
#print("\n")
#print(resultados)

#n=4; Psis=101.325; Tsis=61+273.15
#cpre1=[13.821633,2697.55,224.37]; cpre2=[16.896933,3803.98,231.47];
#cpre3=[13.787333,2731,226.04]; cpre4=[13.885833,2788.51,220.79];
#bec=[4]; opa=1; 
#v=[127.301,58.68,109.67,89.41]
#a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9]; a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
#aij=np.zeros((n,n))
#aij[0,:]=a1j[:]; aij[1,:]=a2j[:]; aij[2,:]=a3j[:]; aij[3,:]=a4j[:]; prop=[v,aij]; lpar_cact=[opa,prop]
#op_gid=2
#r_prin=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\opuIII\Destilacion"); 
#cat1=[Psis,Tsis,bec,cpre1,r_prin]; cat2=[Psis,Tsis,bec,cpre2,r_prin];
#cat3=[Psis,Tsis,bec,cpre3,r_prin]; cat4=[Psis,Tsis,bec,cpre4,r_prin]
#cat_mayor=[cat1,cat2,cat3,cat4]; 
##
#
#B=np.zeros((n,n))
#B11=-1360.1; B12=-657; B13=-1274.2; B14=-1218.8; B[0,:]=[B11,B12,B13,B14]
#B21=B12; B22=-1174.7; B23=-621.8; B24=-589.7; B[1,:]=[B21,B22,B23,B24]
#B31=B13; B32=B23; B33=-1191.9; B34=-1137.9; B[2,:]=[B31,B32,B33,B34]
#B41=B14; B42=B24; B43=B34; B44=-1086.9; B[3,:]=[B41,B42,B43,B44] #solucion real
#lpar_phi=B[:]
#opi=2; opB=2
#
#dt=int(np.random.rand()*10000); op_imp=2; imp=[op_imp,dt]; np.set_printoptions(precision=6)
#paramCT=[B,opi,opB]; z=np.array([0.25,0.4,0.2,0.15])
#
#compx=np.zeros(n); compx=z[:]
#
#dir1=os.path.join(r_prin,r"temp_cal\BurbujaT"); os.chdir(dir1)
#from BurbT import yBurbt
#
#catagBt=yBurbt(compx,Psis,cat_mayor,opa,prop,op_gid,r_prin,n,imp,paramCT);
#tbur=catagBt[2]; cofbur=catagBt[5]; phibur=catagBt[6] 
#
#compy=z[:]; compy=z[:]
#
#dir1=os.path.join(r_prin,r"temp_cal\RocioT"); os.chdir(dir1)
#from RoT import xRot
#
#catagRt=xRot(compy,Psis,cat_mayor,opa,prop,op_gid,r_prin,n,imp,paramCT); 
#tro=catagRt[2]; cofro=catagRt[5]; phiro=catagRt[6] 
#
#vt=[tbur,tro]; vcof=[cofbur,cofro]; vphi=[phibur,phiro];
#print(vt)
#
#op_p=2;
#lpK=[vt,cat_mayor,lpar_cact,vcof,lpar_phi,vphi]; param=[opi,opB]
#
#resultados=vi(op_gid,op_p,Psis,Tsis,z,lpK,n,r_prin,imp,param)
#
#if type(resultados)!=list:
#    print("\npruebe condiciones distintas de temperatura y presión")
#else:
#    V=resultados[0]; compx=resultados[1]; compy=resultados[2]; K=resultados[3]
#    print("\nV es %f" % V);
#    print("\nLas composiciones x son: "); print(compx)
#    print("\nLas composiciones y son: "); print(compy)
#    print("\nLos valores K son: "); print(K)
#


#n=4; Psis=101.325; Tsis=15; TsisK=288.15
#cpre1=[59.078,-3492.6,-6.069,1.019E-5,2]; #n-propano #Tmin = 85.47 K, Tmax = 369.83 K
#cpre2=[66.343,-4363.2,-7.046,9.4509E-6,2]; #n-butano #Tmin = 134.86 K, Tmax = 425.12 K
#cpre3=[78.741,-5420.3,-8.8553,9.6171E-6,2];  #n-pentano #Tmin = 143.42 K, Tmax = 469.7 K
#cpre4=[104.65,-6995.5,-12.702,1.2381E-5,2]; #n-hexano #Tmin = 177.83 K, Tmax = 507.6 K
#bec=[3];
#
#op_gid=0
#r_prin=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\opuIII\Destilacion"); 
#cat1=[Psis,Tsis,bec,cpre1,r_prin]; cat2=[Psis,Tsis,bec,cpre2,r_prin];
#cat3=[Psis,Tsis,bec,cpre3,r_prin];
#cat_mayor=[cat1,cat2,cat3]; 
#
#vt=[333.65,335.4]; 
#
#op_p=2; z=np.array([0.25,0.4,0.2,0.15])
#lpK=[vt,cat_mayor,lpar_cact,vcof,lpar_phi,vphi]; 
#dt=int(np.random.rand()*10000); op_imp=2; imp=[op_imp,dt]
#
#param=[opi,opB]
#resultados=vi(op_gid,op_p,Psis,Tsis,z,lpK,n,r_prin,imp,param)
