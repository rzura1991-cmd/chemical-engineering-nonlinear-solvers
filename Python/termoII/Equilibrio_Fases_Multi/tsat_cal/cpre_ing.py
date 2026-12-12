# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:54:17 2017

@author: RAZZ
"""
import numpy as np

#Cálculo de la temperatura en base a las ecuaciones de presion de vapor 
#de Properties of liquids and gases" 4th y 5th bkition

def cpre_ing(pathDir,p,t,st1):
            
    print("\nElige el libro a ocupar para las constantes de las ecuaciones de presión de vapor")
    print("\n1.Properties of Liquids and Gases, cuarta edición")
    print("\n2.Properties of Liquids and Gases, quinta edición")
    print("\n3.Chemical Engineers Handbook, séptima u octava edición")
    print("\n4.Introducción a la Termodinámica en Ingeniería Química")    
    
    while True:   
        try:        
            bk=int(input("?: ")); 
            break
        except ValueError:
            print("\nDebe elegir 1, 2, 3 o 4")

    while (np.all(bk!=np.array([1,2,3,4]))):   
        print("\nDebe elegir 1, 2, 3 o 4")
        print("\nElige el libro a ocupar para las constantes")
        print("\n1.Properties of Liquids and Gases, cuarta edición")
        print("\n2.Properties of Liquids and Gases, quinta edición")
        print("\n3.Chemical Engineers Handbook, septima u octava edición")
        print("\n4.Introducción a la Termodinámica en Ingeniería Química")
           
        while True:   
            try:        
                bk=int(input("?: ")); 
                break
            except ValueError:
                print("\nDebe elegir 1, 2, 3 o 4")        
        
    if bk==1:
        print("\nElige la ecuación de presión de vapor a utilizar")
        print("\nA.Ecuación de Frost-Kalkwarf-Thodos")
        print("\nB.Ecuación de Wagner")
        print("\nC.Ecuación de Antoine")
        eco=input("? ")
    
        while eco!="A" and eco!="B" and eco!="C" and eco!="D" and eco!="E":
            print("\nDebe elegir A, B, C, D o E")
            print("\nA.Ecuación de Frost-Kalkwarf-Thodos")
            print("\nB.Ecuación de Wagner")
            print("\nC.Ecuación de Antoine")
            eco=input("?: ");         
    
    elif bk==2:
        print("\nElige la ecuación de presión de vapor a utilizar")
        print("\nA.Ecuación de Antoine")
        print("\nB.Ecuación de Antoine modificada")
        print("\nC.Ecuación de Wagner modificada")
        eco=input("? ")
            
        while eco!="A" and eco!="B" and eco!="C":
            print("\nElige la ecuación de presión de vapor a utilizar")            
            print("\nA.Ecuación de Antoine")
            print("\nB.Ecuación de Antoine modificada")
            print("\nC.Ecuación de Wagner modificada")            
            eco=input("? ")            
            
    if bk==1:
        if eco=="A":
           print("\nEcuación de Frost-Kalkwarf-Thodos")             
           print("\nIngrese las constantes en el orden indicado")
           print("\n.") 
           
           st2="".join(("A, B, C, D del compuesto ",st1," ?:"))
           
           while True:
               try: 
                   cpre_st=input(st2).split(", ");        
                   cpre=[float(i) for i in cpre_st]
                   break
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación de Frost-Kalwarf-Thodos")
                   print("\nrequiere 4 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.") 
            
           while len(cpre)!=4:
               print("\nError en el dato de entrada. La ecuación de Frost-Kalwarf-Thodos")
               print("\nrequiere 4 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       cpre_st=input(st2).split(", ");        
                       cpre=[float(i) for i in cpre_st]
                       break
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación de Frost-Kalwarf-Thodos")
                       print("\nrequiere 4 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.")
                         
        elif eco=="B":
           print("\nEcuación de Wagner")          
           print("\nIngrese las constantes en el orden indicado.")                      
           print("\n.") 

           st2="".join(("A, B, C, D del compuesto ",st1," ?:"))
           
           while True:
               try: 
                   cpre_st=input(st2).split(", ");        
                   cpre=[float(i) for i in cpre_st]
                   break
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación de Wagner")
                   print("\nrequiere 4 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.")
            
           while len(cpre)!=4:
               print("\nError en el dato de entrada. La ecuación de Wagner")
               print("\nrequiere 4 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       cpre_st=input(st2).split(", ");        
                       cpre=[float(i) for i in cpre_st]
                       break
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación de Wagner")
                       print("\nrequiere 4 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.") 
           
           print("\n")           
           st3="".join(("Ingrese la temperatura critica en K del compuesto ",st1," : "))           
           
           while True:
               try:
                   tc=float(input(st3));
                   break
               except ValueError:
                   print("\nError en el dato de entrada")

           print("\n")
           st4="Ingrese la presión critica en Kpa del compuesto "+st1+" : "
           
           while True:
               try:
                   pc=float(input(st4));
                   break
               except ValueError:
                   print("\nError en el dato de entrada")                              
            
           cpre=[cpre,tc,pc]
           #print("linea 166 cpre_ing"); print(cpre)
           
        elif eco=="C":
           print("\nEcuación de Antoine")           
           print("\nIngrese las constantes de Antoine en el orden indicado.")       
           
           st2="".join(("A, B, C del compuesto ",st1," ?:"))
                      
           while True:
               try: 
                   cpre_st=input(st2).split(", ");        
                   cpre=[float(i) for i in cpre_st]
                   break
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación de Antoine")
                   print("\nrequiere 3 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.")
            
           while len(cpre)!=3:
               print("\nError en el dato de entrada. La ecuación de Antoine")
               print("\nrequiere 3 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       cpre_st=input(st2).split(", ");        
                       cpre=[float(i) for i in cpre_st]
                       break
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación de Antoine")
                       print("\nrequiere 3 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.")                      

    elif bk==2:
        if eco=="A":
            print("\nEcuación de Antoine")          
            print("\nIngrese las constantes de la ecuación de Antoine modificada en el orden indicado.") 
            
            st2="".join(("A, B, C del compuesto ",st1," ?:"))
                      
            while True:
                try: 
                     cpre_st=input(st2).split(", ");        
                     cpre=[float(i) for i in cpre_st]
                     break
                except ValueError:
                     print("\nError en el dato de entrada. La ecuación de Antoine")
                     print("\nrequiere 3 constantes.")
                     print("\nIngrese las constantes en el orden indicado")
                     print("\n.")
            
            while len(cpre)!=3:
                print("\nError en el dato de entrada. La ecuación de Antoine")
                print("\nrequiere 3 constantes.")                 
                print("\nIngrese las constantes en el orden indicado")
                print("\n.") 
                 
                while True:
                    try: 
                         cpre_st=input(st2).split(", ");        
                         cpre=[float(i) for i in cpre_st]
                         break
                    except ValueError:
                         print("\nError en el dato de entrada. La ecuación de Antoine")
                         print("\nrequiere 3 constantes.")
                         print("\nIngrese las constantes en el orden indicado")
                         print("\n.")                                                              
            
        elif eco=="B":
            print("\nEcuación de Antoine modificada")            
            print("\nIngrese las constantes de la ecuación de Antoine modificada en el orden indicado.") 
            
            st2="".join(("A, B, C, E, n, F, t0, Tc (K) del compuesto ",st1," ?:"))  
                      
            while True:
                try: 
                     cpre_st=input(st2).split(", ");        
                     cpre=[float(i) for i in cpre_st]
                     break
                except ValueError:
                     print("\nError en el dato de entrada. La ecuación de Antoine")
                     print("\nrequiere 8 constantes.")
                     print("\nIngrese las constantes en el orden indicado")
                     print("\n.")
            
            while len(cpre)!=8:
                print("\nError en el dato de entrada. La ecuación de Antoine")
                print("\nrequiere 8 constantes.")                 
                print("\nIngrese las constantes en el orden indicado")
                print("\n.") 
                 
                while True:
                    try: 
                         cpre_st=input(st2).split(", ");        
                         cpre=[float(i) for i in cpre_st]
                         break
                    except ValueError:
                         print("\nError en el dato de entrada. La ecuación de Antoine")
                         print("\nrequiere 8 constantes.")
                         print("\nIngrese las constantes en el orden indicado")
                         print("\n.")                                                              
                                                     
        elif eco=="C":
            print("\nEcuación de Wagner modificada")        
            print("\nIngrese las constantes de la ecuación de Wagner modificada en el orden indicado")
            
            st2="".join(("A, B, C, D, Tc (K), Pc (Kpa) del compuesto ",st1," ?:"))
                      
            while True:
                try: 
                     cpre_st=input(st2).split(", ");        
                     cpre=[float(i) for i in cpre_st]
                     break
                except ValueError:
                     print("\nError en el dato de entrada. La ecuación de Antoine")
                     print("\nrequiere 6 constantes.")
                     print("\nIngrese las constantes en el orden indicado")
                     print("\n.")
            
            while len(cpre)!=6:
                print("\nError en el dato de entrada. La ecuación de Antoine")
                print("\nrequiere 6 constantes.")                 
                print("\nIngrese las constantes en el orden indicado")
                print("\n.") 
                 
                while True:
                    try: 
                         cpre_st=input(st2).split(", ");        
                         cpre=[float(i) for i in cpre_st]
                         break
                    except ValueError:
                         print("\nError en el dato de entrada. La ecuación de Antoine")
                         print("\nrequiere 6 constantes.")
                         print("\nIngrese las constantes en el orden indicado")
                         print("\n.")                                                              
                                                 
    elif bk==3:
        print("\nEcuación de Riedel")        
        print("\nIngrese las constantes de Riedel en el orden indicado")
        
        st2="".join(("A, B, C, D, E del compuesto ",st1," ?:"))
                      
        while True:
            try: 
                cpre_st=input(st2).split(", ");        
                cpre=[float(i) for i in cpre_st]
                break
            except ValueError:
                print("\nError en el dato de entrada. La ecuación de Riedel")
                print("\nrequiere 5 constantes.")
                print("\nIngrese las constantes en el orden indicado")
                print("\n.")
            
        while len(cpre)!=5:
            print("\nError en el dato de entrada. La ecuación de Riedel")
            print("\nrequiere 5 constantes.")                 
            print("\nIngrese las constantes en el orden indicado")
            print("\n.") 
                 
            while True:
                try: 
                   cpre_st=input(st2).split(", ");        
                   cpre=[float(i) for i in cpre_st]
                   break
                except ValueError:
                   print("\nError en el dato de entrada. La ecuación de Riedel")
                   print("\nrequiere 5 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.")                                                              
                    
    elif bk==4:
        print("\nEcuación de Antoine")
        print("\nIngrese las constantes de Antoine en el orden indicado")
        
        st2="".join(("A, B, C del compuesto ",st1," ?:"))
                      
        while True:
            try: 
                cpre_st=input(st2).split(", ");        
                cpre=[float(i) for i in cpre_st]
                break
            except ValueError:
                print("\nError en el dato de entrada. La ecuación de Antoine")
                print("\nrequiere 3 constantes.")
                print("\nIngrese las constantes en el orden indicado")
                print("\n.")
            
        while len(cpre)!=3:
            print("\nError en el dato de entrada. La ecuación de Antoine")
            print("\nrequiere 3 constantes.")                 
            print("\nIngrese las constantes en el orden indicado")
            print("\n.") 
                 
            while True:
                try: 
                    cpre_st=input(st2).split(", ");        
                    cpre=[float(i) for i in cpre_st]
                    break
                except ValueError:
                    print("\nError en el dato de entrada. La ecuación de Antoine")
                    print("\nrequiere 3 constantes.")
                    print("\nIngrese las constantes en el orden indicado")
                    print("\n.")                                                          
        
    if bk==1 or bk==2:
        #print("linea 226 bk, eco")
        #print(bk); print(eco)
        bec=[bk,eco]
        #print("linea 227 cpre_ing, bec para prausnitz 4 y 5 ed")
        #print(bec)
       
    elif bk==3 or bk==4:
        
       #print("linea 226 bk, eco")
       #print(bk);         
       bec=[bk]
       #print("linea 231 cpre_ing, bec para perry y van ness")
       #print(bec)         

    catg1=[p,t,bec,cpre,pathDir]
#    print("\n\nlinea394 cre_ing")
#    print(catg1)
#    print("\n\n")
    return catg1

    
    
def cpre_ing2_t(tK,cat):
        
    cat[1]=tK
    
    return cat