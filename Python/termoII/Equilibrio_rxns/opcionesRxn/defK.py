# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 13:21:56 2017

@author: RAZZ
"""
import os 
import numpy as np

def defConsEq(datc,T,P,v,pathDir):
    
    n=len(v)        
    
    print("\n¿Cuenta con el valor de la constante de equilibrio?")
    print("\n1. Si")
    print("\n2. No")
    
    while True:   
        try:        
            op_vK=int(input("?: ")); 
            break
        except ValueError:
            print("\nDebe elegir 1 o 2")
    
    while (np.all(op_vK!=np.array([1,2]))):
        print("\nError en los datos de entrada")        
        print("\n1. Si")
        print("\n2. No")
           
        while True:   
            try:        
                op_vK=int(input("?: ")); 
                break
            except ValueError:
                print("\nDebe ingresar 1 o 2")           
        
    if op_vK==1:
        print("\nIngrese el valor de la constante de equilibrio")

        while True:   
            try:        
                K=float(input("?: ")); 
                break
            except ValueError:
                print("\nLa constante de equilibrio debe ser positiva") 
                
        while K<0:
            print("\nError en los datos de entrada. La constante de equilibrio debe ser positiva")                    
           
            while True:   
                try:        
                    K=float(input("?: ")); 
                    break
                except ValueError:
                    print("\nLa constante de equilibrio debe ser positiva")   
            
    elif op_vK==2:
        
        print("\n¿Puede suponerse que el cambio de entalpía ∆H° es independiente de T (K se calculara") 
        print("\n con la ayuda de una K0 a una temperatura T0)?")
        print("\n1. Si")
        print("\n2. No")
              
        while True:   
            try:        
                op_Kri=float(input("?: ")); 
                break
            except ValueError:
                print("\nDebe elegir 1 o 2")
    
        while (np.all(op_Kri!=np.array([1,2]))):
            print("\nError en los datos de entrada")        
            print("\n1. Si")
            print("\n2. No")
           
            while True:   
               try:        
                   op_Kri=int(input("?: ")); 
                   break
               except ValueError:
                   print("\nDebe ingresear 1 o 2")           
        
        if op_Kri==1:
            
            print("\nIngrese el valor de la temperatura T0 en K")

            while True:   
                try:        
                    T0=float(input("?: ")); 
                    break
                except ValueError:
                    print("\nLa temperatura T0 debe ser positiva") 
                
            while T0<0:
               print("\nError en los datos de entrada. La temperatura T0 debe ser positiva")                    
           
               while True:   
                   try:        
                       T0=float(input("?: ")); 
                       break
                   except ValueError:
                       print("\nLa temperatura T0 debe ser positiva")        

            
            print("\nIngrese el valor de la constante de equilibrio K0: ")

            while True:   
                try:        
                    K0=float(input("?: ")); 
                    break
                except ValueError:
                    print("\nLa constante de equilibrio K0 debe ser positiva") 
                
            while K0<0:
                print("\nError en los datos de entrada. La constante de equilibrio K0 debe ser positiva")                    
           
                while True:   
                    try:        
                        K0=float(input("?: ")); 
                        break
                    except ValueError:
                        print("\nLa constante de equilibrio debe ser positiva")                   
                        
            
            print("\nIngrese el cambio de entalpía ∆H° en J/mol")
            while True:   
                try:        
                    delHrxn=float(input("?: ")); 
                    break
                except ValueError:
                    print("\nEl cambio de entalpía ∆H° es un número no un vector")                                
                
            Rcons=8.314
            K=K0*np.exp(-(delHrxn/Rcons)*(1/T-1/T0))
            
        elif op_Kri==2:
            
           ring=os.path.join(pathDir,"opcionesRxn"); os.chdir(ring)
           import ccp_ing as cing
           
           rcK=os.path.join(pathDir,"cal_HSK"); os.chdir(rcK)
           import cK as cK
           
           
           print("\nIngrese el valor de la temperatura T0 en K (por lo general es 298.15)")

           while True:   
                try:        
                    T0=float(input("?: ")); 
                    break
                except ValueError:
                    print("\nLa temperatura T0 debe ser positiva") 
                
           while T0<0:
               print("\nError en los datos de entrada. La temperatura T0 debe ser positiva")                    
           
               while True:   
                   try:        
                       T0=float(input("?: ")); 
                       break
                   except ValueError:
                       print("\nLa constante de equilibrio debe ser positiva")  
           

           print("\nIngrese el cambio de entalpía ∆H°ref a la temperatura T0 = %4.2f K en J/mol" % T0)                     
           
           while True:   
                try:        
                    delHrxn0=float(input("?: ")); 
                    break
                except ValueError:
                    print("\nEl cambio de entalpía ∆H°ref es un número no un vector") 

           
           print("\nIngrese el cambio de entalpía ∆G°ref a la temperatura T0 = %4.2f K en J/mol" % T0)                     
           
           while True:   
                try:        
                    delGrxn0=float(input("?: ")); 
                    break
                except ValueError:
                    print("\nEl cambio de entalpía ∆G°ref es un número no un vector") 
           
           Rcons=8.314; numR=datc[0]; numP=datc[1]; numI=datc[2]
           numP2=numR+numP;
           
           catalog=[]
           for i in range(n):
               if i<numR:
                   st1="".join(("R",str(i+1)))
                   
               elif i>=numR and i<numP2:
                   st1="".join(("P",str(i-numR+1)))
               
               if numI!=0:
                   if i>=numP2:
                      st1="".join(("I",str(i-numP2+1)))
                                  
               print("\n\nCONSTANTES PARA EL CÁLCULO DE LA PRESIÓN DE VAPOR DEL COMPUESTO %s\n" % st1)   
               catalog.append(cing.ccp_ing(pathDir,st1,Rcons))
                         
           lc=[]; lf=[]; 
           
           for i in range(n):
               
               valc=catalog[i][0]; valf=catalog[i][1]; 
               
               if len(catalog[i])==3:                   
                   valc=[valc,Rcons]
               
               #disp(compt); disp(valc); disp(valf_H); disp(valf_S)
               lc.append(valc); lf.append(valf);
           
#           print("lc"); print(lc)
#           print("\n")
#           print("lf"); print(lf)
#           print("\n")
#           print("v"); print(v)
           lf_cpH=[lf,lc,v]; lf_cpS=[lf,lc,v]; 
           itemRom=10
           
           K=cK.consEq(n,T,T0,lf_cpH,lf_cpS,pathDir,itemRom,delHrxn0,delGrxn0);# disp(K)
    
    return K
                
#datc=[2,2,0]
#K=defK(datc,T,P,v,mol_ini,pathDir)
#
#datc=[2,2,0]; T=1100; P=1; v=[-1,-1,1,1];
#pathDir=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\termoII\Equilibrio_rxns")
#K=defConsEq(datc,T,P,v,pathDir)