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
    

def calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,fac,zcat0):
    
    dir1=os.path.join(r_prin,r"sub_file"); os.chdir(dir1)
    from fv2 import fv2     
    
    tab=calc_phi_lv_cubic(zcat0,opn); phi_v=tab[0]; phi_l=tab[1];
    #print("linea 35 pres_sat_cubic")    
    #print(phi_v); print(phi_l); print("\n\n")
    
    pnew=pold*phi_l/phi_v   
    difp=abs(pnew-pold); pold=pnew
    
    itp=0; itmax=100
    
    while difp>0.0001:
        if opn=="C" or opn=="D":
            zcat=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)

        elif opn=="A" or opn=="B":
            fac=None
            zcat=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)              
        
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


def pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,fac,r_prin,zcat0):
        
    dir1=os.path.join(r_prin,r"sub_file"); os.chdir(dir1)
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
                zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)

                if zcat0!=0:
                    zv0=zcat0[0]; zl0=zcat0[1]
                    difz0=(abs(zv0-zl0))**2
                
                    if difz0>=0.0001: 
                        zeval=1
                    
            pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,fac,zcat0)
        
        else:
            pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,fac,zcat0)
    
    else:    
        zeval=3
        
        while zeval!=1:    
            pnew=0.95*pold; pold=pnew
            
            if opn=="C" or opn=="D":
                zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)

            elif opn=="A" or opn=="B":
                fac=None
                zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)              
                    
            if zcat0!=0:
                zv0=zcat0[0]; zl0=zcat0[1]
                difz0=(abs(zv0-zl0))**2
                
                if difz0>=0.0001:
                    zeval=1
    
        pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,fac,zcat0)    
    
    return pnew


def desc_region(t,tc,p,pc,op,opn,consat,r_prin):
    
#    print(r_prin)
    os.chdir(r_prin)
    dir1=os.path.join(r_prin,r"sub_file"); 
#    print(dir1)    
    os.chdir(dir1)
    from fv2 import fv2    
    
    r=83.14

    if opn!="E":    
        if consat==1:        
            if t<tc:
                desc_region_cubic_first(t,tc,p,pc,op,opn,r_prin)            
                # para t<tc
         
        elif consat==2:
            desc_region_cubic_second(t,tc,p,pc,op,opn,r_prin);
#            print("hola como estan todos")
         
         
         #else de opn=="E"
    else:
        print("\n Para la ecuación de Kammerlingh-Onnes + correlaciones tipo Pitzer, se asume")
        print("que la sustancia se encuentra en fase gaseosa. A condiciones de saturación, la presión de")
        print("la sustancia es menor o igual a la presión de saturación, pero a temperaturas mayores que")
        print("la crítica, el programa puede trabajar con diferentes valores de presión")        
        op_extra=3
        r=83.14
        
        print("\nIngrese el factor acéntrico. ")                    

        while True:   
            try:        
                fac=float(input(" ?: ")); 
                break
            except ValueError:
                print("\nError en el dato de entrada. Ingrese el factor acéntrico. ")
                        
        zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)  
        vol_vap=zcat*r*t/p;
                
        print("\n\n****** Los resultados son ******")
        print("\nEl factor de compresibilidad del gas o vapor, en cm^3/mol, es:  % 6.5f" % zcat)        
        print("\nEl volumen del gas o vapor,  en cm^3/mol, es:  % 6.3f\n\n\n" % vol_vap)        
             # para opn !=E
 
 
def desc_region_cubic_first(t,tc,p,pc,op,opn,r_prin):
    r=83.14
    
    os.chdir(r_prin); dir1=os.path.join(r_prin,r"sub_file"); 
#    print(dir1)    
    os.chdir(dir1)
    from fv2 import fv2     
    
    op_extra=1    
    
    if opn=="C" or opn=="D":
        print("\n")
        print("\nIngrese el factor acéntrico. ")                    

        while True:   
            try:        
                fac=float(input(" ?: ")); 
                break
            except ValueError:
                print("\nError en el dato de entrada. Ingrese el factor acéntrico. ")                       
                     
        zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac);
                
    elif opn=="A" or opn=="B":        
        fac=None
        zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)       
                
#       print(zcat0)
    
    if zcat0!=0:
        zv=zcat0[0]; zl=zcat0[1]; difz=(abs(zv-zl))**2
        
        if difz>0.0001:
            print("\nEs posible calcular el volumen de líquido a traves de ecuaciones")
            print("cúbicas de estado.")
            print("\n1 Si")
            print("\n2 No")

            while True:   
                try:        
                    op_sat=int(input("?: ")); 
                    break
                except ValueError:
                    print("\nDebe elegir 1 o 2")
                                    
            while (np.all(op_sat!=np.array([1,2]))):
                print("\nDebe elegir 1 o 2")
                print("\n1.Si")
                print("\n2.No")
           
                while True:   
                    try:        
                        op_sat=int(input("?: ")); 
                        break
                    except ValueError:
                        print("\nDebe elegir 1 o 2")                          
                                                                                            
            if op_sat==1:
                vol_vap=zv*r*t/p; vol_liq=zl*r*t/p
                    
                print("\n\n****** Los resultados son ******")
                print("\nEl factor de compresibilidad de vapor saturado es:  % 6.5f" % zv)    
                print("\nEl factor de compresibilidad de liquido saturado es:  % 6.5f" % zl)    
                print("\nEl volumen de vapor saturado en cm^3/mol es:  % 6.3f" % vol_vap)    
                print("\nEl volumen de líquido saturado en cm^3/mol es:  % 6.3f\n\n\n" % vol_liq)        
            else:
                vol_vap=zv*r*t/p;
                print("\n\n****** Los resultados son ******")
                print("\nEl factor de compresibilidad de vapor saturado en cm^3/mol es:  % 6.5f" % zv)
                print("\nEl volumen de vapor saturado en cm^3/mol es:  % 6.3f\n\n\n" % vol_vap)         
        else:
            print("\n                   ***************")
            print("\nLa sustancia se encuentra en la región de líquido comprimido\n") 
    else:
        print("\n                   ***************")
        print("\nLa sustancia se encuentra en la región de líquido comprimido\n")                           
    

def desc_region_cubic_second(t,tc,p,pc,op,opn,r_prin):
#    print("hola")    
    op_extra=1 
    r=83.14
    #print("linea 23 zcat % type(zcat)")
    #print(zcat); print("\n\n")
    #print(type(zcat))
    
    os.chdir(r_prin); dir1=os.path.join(r_prin,r"sub_file"); 
#    print(dir1)    
    os.chdir(dir1)
    from fv2 import fv2 
    
    if t<tc:
        if op!=2:
            if opn=="C" or opn=="D":
                print("\n")
#                print("linea 215, desc_region_consat2")
                print("\nIngrese el factor acéntrico. ")                    

                while True:   
                    try:        
                        fac=float(input(" ?: ")); 
                        break
                    except ValueError:
                        print("\nError en el dato de entrada. Ingrese el factor acéntrico. ")                       
                     
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac);
                
            elif opn=="A" or opn=="B":            
                fac=None
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)       
                
#               print(zcat0)
                                
            zv=zcat0[0]; zl=zcat0[1]
            pold=p
            pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,fac,r_prin,zcat0)            
#           print("linea 219, consat 2 %f" % pr)
            tab=calc_phi_lv_cubic(zcat0,opn); phi_v=tab[0]; 
            #print("linea 112, desc_region")
            #print(phi_v); print(p); print(pr)
                
            dif_fug=(abs(p*phi_v-pr*phi_v))**2; #print(dif_fug)
            if dif_fug>0.001:
                if p>pr:
                    print("\n                  ******* *** *** *******")
                    print("\nPresión de vapor calculada: %7.6f" % pr)
                    print("\nPresión de la sustancia: %5.3f" % p)                            
                    print("\nLa sustancia se encuentra en la región de líquido comprimido") 
                    print("\nPruebe distintas condiciones de temperatura y presión\n\n")
                elif p<pr:
                    print("\n                  ******* *** *** *******")
                    print("\nLa sustancia se encuentra en la región de gas sobrecalentado")
                    vol_vap=zv*r*t/p;
                
                    print("\n\n****** Los resultados son ******")
                    print("\nPresión de vapor calculada: %7.6f" % pr)
                    print("\nPresión de la sustancia: %5.3f" % p)                            
                    print("\nEl factor de compresibilidad en cm^3/mol es:  % 6.5f" % zv)
                    print("\nEl volumen en cm^3/mol es:  % 6.3f\n\n\n" % vol_vap)     
                    
            else:
                #print("\nhola2 % linea 35 prueba_sat")
                #print("linea 27 prueba_sat % zv % zl"); print(zv); print(zl)
        
                print("\nEs posible calcular el volumen de líquido a traves de ecuaciones")
                print("cúbicas de estado.")
                print("\n1 Si")
                print("\n2 No")
                
                while True:   
                    try:        
                        op_sat=int(input("?: ")); 
                        break
                    except ValueError:
                        print("\nDebe elegir 1 o 2")
                                
                while (np.all(op_sat!=np.array([1,2]))):
                    print("\nDebe elegir 1 o 2")
                    print("\n1.Si")
                    print("\n2.No")
           
                    while True:   
                        try:        
                            op_sat=int(input("?: ")); 
                            break
                        except ValueError:
                            print("\nDebe elegir 1 o 2")                          
                        
                if op_sat==1:
                    vol_vap=zv*r*t/p; vol_liq=zl*r*t/p
                    
                    print("\n\n****** Los resultados son ******")
                    print("\nPresión de vapor calculada: %7.6f" % pr)
                    print("\nPresión de la sustancia: %5.3f" % p)                    
                    print("\nEl factor de compresibilidad de vapor saturado es:  % 6.5f" % zv)    
                    print("\nEl factor de compresibilidad de liquido saturado es:  % 6.5f" % zl)    
                    print("\nEl volumen de vapor saturado en cm^3/mol es:  % 6.3f" % vol_vap)    
                    print("\nEl volumen de líquido saturado en cm^3/mol es:  % 6.3f\n\n\n" % vol_liq)        
                     
                else:
                    vol_vap=zv*r*t/p;
                    print("\n\n****** Los resultados son ******")                    
                    print("\nPresión de vapor calculada: %7.6f" % pr)
                    print("\nPresión de la sustancia: %5.3f" % p)        
                    print("\nEl factor de compresibilidad de vapor saturado en cm^3/mol es:  % 6.5f" % zv)
                    print("\nEl volumen de vapor saturado en cm^3/mol es:  % 6.3f\n\n\n" % vol_vap)        
                                                                                                                              
        elif op==2:
                 
            if opn=="C" or opn=="D":
                print("\n")
                print("\nIngrese el factor acéntrico. ")                    
                    
                while True:   
                    try:        
                        fac=float(input(" ?: ")); 
                        break
                    except ValueError:
                        print("\nError en el dato de entrada. Ingrese el factor acéntrico. ")                    
                    
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)
                
            elif opn=="A" or opn=="B":     
                print("\n\n")
                fac=None
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)
            
#            print(zcat0)            
            
            if zcat0!=0:
                zv=zcat0[0]; zl=zcat0[1]
                pold=p
                pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,fac,r_prin,zcat0)    
                
                tab=calc_phi_lv_cubic(zcat0,opn); phi_v=tab[0];
                #print(phi_v)
                
                dif_fug=(abs(p*phi_v-pr*phi_v))**2; #print(dif_fug)
#                print(pr); print(p)
                    
                if dif_fug>0.001:
                    if p>pr:
                        print("\n                *************")
                        print("\nPresión de vapor calculada: %7.6f" % pr)
                        print("\nPresión de la sustancia: %5.3f" % p)        
                        print("\nLa sustancia se encuentra en la región de líquido comprimido") 
                                        
                    elif p<pr:
                        print("\n                *************")
                        print("\nPresión de vapor calculada: %7.6f" % pr)
                        print("\nPresión de la sustancia: %5.3f" % p)        
                        print("\nLa sustancia se encuentra en la región de gas sobrecalentado")
                        vol_vap=zv*r*t/p;
                
                        print("\n\n****** Los resultados son ******")
                        print("\nEl factor de compresibilidad en cm^3/mol es:  % 6.5f" % zv)
                        print("\nEl volumen en cm^3/mol es:  % 6.3f\n\n\n" % vol_vap)                                             
                                        
                else:
                    #print("\nhola2 % linea 35 prueba_sat")
                    #print("linea 27 prueba_sat % zv % zl"); print(zv); print(zl)                    
                        
                    print("\nEs posible calcular el volumen de líquido a traves de ecuaciones")
                    print("\ncúbicas de estado.")
                    print("\n1 Si")
                    print("\n2 No")

                    while True:   
                        try:        
                            op_sat=int(input("?: ")); 
                            break
                        except ValueError:
                            print("\nDebe elegir 1 o 2")
                                
                    while (np.all(op_sat!=np.array([1,2]))):
                        print("\nDebe elegir 1 o 2")
                        print("\n1.Si")
                        print("\n2.No")
           
                        while True:   
                            try:        
                                op_sat=int(input("?: ")); 
                                break
                            except ValueError:
                                print("\nDebe elegir 1 o 2")                          
                                                                                        
                    if op_sat==1:
                        vol_vap=zv*r*t/p; vol_liq=zl*r*t/p
                        print("\n\n****** Los resultados son ******")
                        print("\nPresión de vapor calculada: %7.6f" % pr)
                        print("\nPresión de la sustancia: %5.3f" % p)                            
                        print("\nEl factor de compresibilidad de vapor saturado es:  % 6.5f" % zv)    
                        print("\nEl factor de compresibilidad de liquido saturado es:  % 6.5f" % zl)    
                        print("\nEl volumen de vapor saturado en cm^3/mol es:  % 6.3f" % vol_vap)    
                        print("\nEl volumen de líquido saturado en cm^3/mol es:  % 6.3f\n\n\n" % vol_liq)        
                    else:
                        vol_vap=zv*r*t/p;
                        print("\n\n****** Los resultados son ******")
                        print("\nEl factor de compresibilidad de vapor saturado en cm^3/mol es:  % 6.5f" % zv)
                        print("\nEl volumen de vapor saturado en cm^3/mol es:  % 6.3f\n\n\n" % vol_vap)        
                        
            elif zcat0==0:
                pold=p
#                print("t es %f" % t); print("tc es %f" % tc); print("pold es %f" % pold); print("pc es %f" % pc);
#                print("op es %d" % op); print("op_extra es %d" % op_extra); print("fac es %f" % fac)
#                print(r_prin); print("zcat0 es %d" % zcat0)             
                pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,fac,r_prin,zcat0)                

                print("                                         ***********************")            
                print("\nPresión de vapor calculada: %7.6f" % pr)
                print("\nPresión de la sustancia: %5.3f" % p)        
                print("\nLas condiciones de presión y temperatura ubican a la sustancia en la región de líquido comprimido.")
                print("\nPruebe distintas condiciones de temperatura y presión\n\n")
                                
              # para op!=2           
    else:
        op_extra=2
                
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
            
            zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac);                 
            zv=zcat;    
                    
        elif opn=="A" or opn=="B": 
            fac=None
            zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)
            zv=zcat;
        print("\n                           *********************")
        print("\nLa sustancia se encuentra en la región de gas sobrecalentado a una temperatura mayor")
        print("que la temperatura crítica")
            
        vol_vap=zv*r*t/p;
        
        print("\n\n****** Los resultados son ******")
        print("\nEl factor de compresibilidad en cm^3/mol es:  % 6.5f" % zv)
        print("\nEl volumen en cm^3/mol es:  % 6.3f\n\n\n" % vol_vap)     
        
#    print("que rayos")



