# -*- coding: utf-8 -*-
"""
Created on Mon Mar  6 21:32:52 2017

@author: RAZZ
"""
import os
import numpy as np

def calc_phi_lv_cubic(zcat,opn):
        
    zv=zcat[0]; zl=zcat[1]; bet=zcat[2]; q=zcat[3]; sig=zcat[4]; epsi=zcat[5]
    
    if opn=="B" or opn=="C" or opn=="D":
        
        I_v=np.log((zv+sig*bet)/(zv+epsi*bet))/(sig-epsi);
        I_l=np.log((zl+sig*bet)/(zl+epsi*bet))/(sig-epsi);

    elif opn=="A":

        I_v=bet/zv;
        I_l=bet/zl;
    
    
    lnphi_v=zv-1-np.log(zv-bet)-q*I_v; phi_v=np.exp(lnphi_v)
    lnphi_l=zl-1-np.log(zl-bet)-q*I_l; phi_l=np.exp(lnphi_l)
    tab=[phi_v,phi_l]
    
    return tab     


def calc_pres(t,tc,pold,pc,opn,fac,r_prin,zcat0):
                       
    dir1=os.path.join(r_prin,r"sat_condicion"); os.chdir(dir1)
    from fv2 import fv2     
          
                 
    itp=0; itmax=100
        
    tab=calc_phi_lv_cubic(zcat0,opn); phi_v=tab[0]; phi_l=tab[1];
    #print("linea 35 pres_sat_cubic")    
    #print(phi_v); print(phi_l); print("\n\n")
    
    pnew=pold*phi_l/phi_v   
    difp=abs(pnew-pold); pold=pnew        
        
    itp=0; itmax=100
    
    while difp>0.0001:
        if opn=="C" or opn=="D":
            zcat=fv2(t,tc,pnew,pc,opn,r_prin,fac)

        elif opn=="A" or opn=="B":
            fac=None
            zcat=fv2(t,tc,pnew,pc,opn,r_prin,fac)              
        
        tab=calc_phi_lv_cubic(zcat,opn); phi_v=tab[0]; phi_l=tab[1];
        pnew=pold*phi_l/phi_v; #pag 43-46 de Properties of Gases and Liquids % 4th edition
        #y ecuacion 11.41 pag 397 Van Ness
         
        difp=abs(pnew-pold); pold=pnew
        #print(pnew)        
        
        itp=itp+1
        if itp>itmax:
            break
        #    print("linea 58, pres_sat_cubic")
        #    print(pnew); print(itp)
        #print(pnew); print(pold)        
        
    return pnew
    

def pres_sat_cubic(t,tc,pold,pc,opn,fac,r_prin,zcat0):                   
        
    dir1=os.path.join(r_prin,r"sat_condicion"); os.chdir(dir1)
    from fv2 import fv2            
    
    if zcat0!=0:
    #print(zcat0)
        zv0=zcat0[0]; zl0=zcat0[1]
        difz0=(abs(zv0-zl0))**2
        #print(difz0)    
    
        if difz0<=0.0001:        
            zeval=3
            while zeval!=1:    
   
                pnew=0.95*pold; pold=pnew                
                zcat0=fv2(t,tc,pnew,pc,opn,r_prin,fac)

                if zcat0!=0:
                    zv0=zcat0[0]; zl0=zcat0[1]
                    difz0=(abs(zv0-zl0))**2
                
                    if difz0>=0.0001: 
                        zeval=1
                    
            pnew=calc_pres(t,tc,pold,pc,opn,fac,r_prin,zcat0)
        
        else:        
            pnew=calc_pres(t,tc,pold,pc,opn,fac,r_prin,zcat0)                
    
    else:    
        zeval=3
        
        while zeval!=1:    
            pnew=0.95*pold; pold=pnew
            
            if opn=="C" or opn=="D":
                zcat0=fv2(t,tc,pnew,pc,opn,r_prin,fac)

            elif opn=="A" or opn=="B":
                fac=None
                zcat0=fv2(t,tc,pnew,pc,opn,r_prin,fac)              
                    
            if zcat0!=0:
                zv0=zcat0[0]; zl0=zcat0[1]
                difz0=(abs(zv0-zl0))**2
                
                if difz0>=0.0001:
                    zeval=1
    
        pnew=calc_pres(t,tc,pold,pc,opn,fac,r_prin,zcat0)    
        
    return pnew


def desc_region_cubic(t,tc,p,pc,opn,r_prin):
    
    os.chdir(r_prin); dir1=os.path.join(r_prin,r"sat_condicion"); 
#    print(dir1)    
    os.chdir(dir1)
    from fv2 import fv2 
    
    if t<tc:        
        if opn=="C" or opn=="D":
            print("\n")
#            print("linea 215, desc_region_consat2")
            print("\nIngrese el factor acéntrico. ")                    

            while True:   
                try:        
                    fac=float(input(" ?: ")); 
                    break
                except ValueError:
                    print("\nError en el dato de entrada. Ingrese el factor acéntrico. ")                       
                     
            zcat0=fv2(t,tc,p,pc,opn,r_prin,fac);
                
        elif opn=="A" or opn=="B":            
            fac=None
            zcat0=fv2(t,tc,p,pc,opn,r_prin,fac)                       
                                            
        pold=p
        pr=pres_sat_cubic(t,tc,pold,pc,opn,fac,r_prin,zcat0)  
           
#        print("linea 219, consat 2 %f" % pr)
        tab=calc_phi_lv_cubic(zcat0,opn); phi_v=tab[0]; 
        #print("linea 112, desc_region")
        #print(phi_v); print(p); print(pr)
                
        dif_fug=(abs(p*phi_v-pr*phi_v)/p)**2; #print(dif_fug)
        if dif_fug>0.001:
            if p>pr:
                print("\n                  ******* *** *** *******")
                print("\nPresión de vapor calculada: %7.6f" % pr)
                print("\nPresión de la sustancia: %5.3f" % p)                            
                print("\nLa sustancia se encuentra en la región de líquido comprimido") 
                
                lz=0
                    
            elif p<pr:
                print("\n                  ******* *** *** *******")
                print("\nLa sustancia se encuentra en la región de gas sobrecalentado")
                print("\nPresión de vapor calculada: %7.6f" % pr)
                print("\nPresión de la sustancia: %5.3f" % p)                            
                
                    
                if opn=="A" or opn=="B":
                    lz=[zcat0]; 
#                    print("linea 179")                    
                    
                elif opn=="C"or opn=="D":
                    lz=[zcat0,fac]      
#                    print("linea 181")                    
#                    print(lz)
                    
        else:
            if opn=="A" or opn=="B":
                lz=[zcat0]; 
#                print("linea 192")                
            
            elif opn=="C" or opn=="D":
                lz=[zcat0,fac]            
#                print(lz)
#                print("linea 188")
                 
    else:        
                
        if opn=="C" or opn=="D":                        
            print("\n")
            print("\nIngrese el factor acéntrico. ")                    

            while True:   
                try:        
                    fac=float(input(" ?: ")); 
                    break
                except ValueError:
                    print("\nError en el dato de entrada. Ingrese el factor acéntrico. ")    

           # print("linea 402 desc_region_second %f, %f, %f, %f, %d, %s, %d, %s, %f" % (t,tc,p,pc,op,opn,op_extra,r_prin,fac))
            
            zcat=fv2(t,tc,p,pc,opn,r_prin,fac);                 
            lz=[zcat,fac]
#            print("linea 207")
#            print(lz)
                    
        elif opn=="A" or opn=="B": 
            fac=None
            zcat=fv2(t,tc,p,pc,opn,r_prin,fac)
            lz=[zcat];
#            print("linea 212")
#            print(lz)
            
    return lz     
#    print("que rayos")



