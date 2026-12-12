# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 11:52:28 2017

@author: RAZZ
"""

#Cálculo de la temperatura en base a las ecuaciones de presion de vapor 
#de Properties of liquids and gases" 4th y 5th bkition

import os
import numpy as np

def ccp_ing(pathDir,st1,Rcons):

    dir1=os.path.join(pathDir,r"cal_HSK"); os.chdir(dir1)
    import CalcDH_DS as HS
        
    print("\nIMPORTANTE")
    print("\nTomar en cuenta en la selección de la ecuación de vapor a ocupar, los intervalos de validez")
    print("\nde temperatura y presión, en caso de haber disponibilidad.")    
    
    print("\nElige el libro a ocupar para las constantes de las ecuaciones de presión de vapor")
    print("\n1.Properties of Liquids and Gases, cuarta edición")
    print("\n2.Properties of Liquids and Gases, quinta edición")
    print("\n3.Chemical Engineers Handbook, séptima edición")
    print("\n4.Chemical Engineers Handbook, octava edición")
    print("\n5.Introducción a la Termodinámica en Ingeniería Química")    

    while True:   
        try:        
            bk=int(input("?: ")); 
            break
        except ValueError:
            print("\nDebe elegir 1, 2, 3, 4 o 5")
            
    while (np.all(bk!=np.array([1,2,3,4,5]))):
        print("\nDebe elegir 1, 2, 3, 4 o 5")
        print("\nElige el libro a ocupar para las constantes")
        print("\n1.Properties of Liquids and Gases, cuarta edición")
        print("\n2.Properties of Liquids and Gases, quinta edición")
        print("\n3.Chemical Engineers Handbook, septima u octava edición")
        print("\n4.Introducción a la Termodinámica en Ingeniería Química")
        print("\n5.Introducción a la Termodinámica en Ingeniería Química")    
           
        while True:   
            try:        
                bk=int(input("?: ")); 
                break
            except ValueError:
                print("\nDebe elegir 1, 2, 3, 4 o 5")      

    if bk==3:
        print("\nElige el tipo ecuación de la capacidad calorífica a utilizar")        
        print("\nA.Ecuación de ajuste hiberbólico")
        print("\nB.Ecuación de ajuste polinomial de grado 4")
        print("\nC.Ecuación con términos polinomiales y logarítmicos")
        eco=input("? ");
        
        while eco!="A" and eco!="B" and eco!="C":
            print("\nDebe elegir A, B o C")
            print("\nA.Ecuación de ajuste hiberbólico")
            print("\nB.Ecuación de ajuste polinomial de grado 4")
            print("\nC.Ecuación con términos polinomiales y logarítmicos")
            eco=input("?: ");          
                
    elif bk==4:
        print("\nElige el tipo ecuación de la capacidad calorífica a utilizar")                
        print("\nA.Ecuación de ajuste polinomial de grado 4")
        print("\nB.Ecuación de ajuste hiberbólico") 
        eco=input("? ");
        
        while eco!="A" and eco!="B":
            print("\nDebe elegir A o B")
            print("\nA.Ecuación de ajuste hiberbólico")
            print("\nB.Ecuación de ajuste polinomial de grado 4")
            eco=input("?: ");                  
    
    if bk==1:
        print("\n\nEcuación de ajuste polinomial de grado 3")
        print("\nIngrese las constantes en el orden indicado.")                    
        print("\n.") 
           
        st2="".join(("A, B, C, D del compuesto ",st1," ?:"))
           
        while True:
           try: 
              ccp_st=input(st2).split(", ");        
              ccp=[float(i) for i in ccp_st]
              break
          
           except ValueError:
              print("\nError en el dato de entrada. La ecuación requiere 4 constantes.")
              print("\nIngrese las constantes en el orden indicado")
              print("\n.") 
            
        while len(ccp)!=4:
              print("\nError en el dato de entrada. La ecuación nrequiere 4 constantes.")                 
              print("\nIngrese las constantes en el orden indicado")
              print("\n.") 
                 
              while True:
                  try: 
                      ccp_st=input(st2).split(", ");        
                      ccp=[float(i) for i in ccp_st]
                      break
                  except ValueError:
                      print("\nError en el dato de entrada. La ecuación requiere 4 constantes.")
                      print("\nIngrese las constantes en el orden indicado")
                      print("\n.")

        catg1=[ccp,HS.cpH_Prausnitz_4ed]
        
        return catg1
    
    elif bk==2:
        print("\n\nEcuación de ajuste polinomial de grado 4")
        print("\nIngrese las constantes en el orden indicado.")
            
        st2="".join(("a0, a1, a2, a3, a4 del compuesto ",st1," ?:"))                
           
        while True:
           try: 
              ccp_st=input(st2).split(", ");        
              ccp=[float(i) for i in ccp_st]
              break
          
           except ValueError:
              print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
              print("\nIngrese las constantes en el orden indicado")
              print("\n.") 
            
        while len(ccp)!=5:
              print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")                 
              print("\nIngrese las constantes en el orden indicado")
              print("\n.") 
                 
              while True:
                  try: 
                      ccp_st=input(st2).split(", ");        
                      ccp=[float(i) for i in ccp_st]
                      break
                  except ValueError:
                      print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                      print("\nIngrese las constantes en el orden indicado")
                      print("\n.")                
            
        catg1=[ccp,HS.cpH_Prausnitz_5ed,Rcons]          

        return catg1        
                
    elif bk==3:
        if eco=="A":
           print("\n\nEcuación de ajuste hiberbólico") 
           print("\nIngrese las constantes en el orden indicado")
           print("\n.") 
           st2="".join(("C1, C2, C3, C4, C5 del compuesto ",st1," ?:"))
           
           while True:
               try: 
                   ccp_st=input(st2).split(", ");        
                   ccp=[float(i) for i in ccp_st]
                   break
          
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.") 
            
           while len(ccp)!=5:
               print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       ccp_st=input(st2).split(", ");        
                       ccp=[float(i) for i in ccp_st]
                       break
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.")        
                                        
           catg1=[ccp,HS.cpH_Perry7_1]
           
           return catg1
               
        elif eco=="B":
           print("\n\nEcuación de ajuste polinomial de grado 4")
           print("\nIngrese las constantes en el orden indicado.")

           st2="".join(("C1, C2, C3, C4, C5 del compuesto ",st1," ?:"))           
             
           while True:
               try: 
                   ccp_st=input(st2).split(", ");        
                   ccp=[float(i) for i in ccp_st]
                   break
          
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.") 
            
           while len(ccp)!=5:
               print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       ccp_st=input(st2).split(", ");        
                       ccp=[float(i) for i in ccp_st]
                       break
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.")     
                      
           catg1=[ccp,HS.cpH_Perry7_2]
           
           return catg1               
       
        elif eco=="C":
           
           print("\n\nEcuación con términos polinomiales y logarítmicos")   
           print("\nIngrese las constantes en el orden indicado.")       
           
           st2="".join(("C1, C2, C3, C4 del compuesto ",st1," ?:"))
           
           while True:
               try: 
                   ccp_st=input(st2).split(", ");        
                   ccp=[float(i) for i in ccp_st]
                   break
          
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación requiere 4 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.") 
            
           while len(ccp)!=4:
               print("\nError en el dato de entrada. La ecuación requiere 4 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       ccp_st=input(st2).split(", ");        
                       ccp=[float(i) for i in ccp_st]
                       break
                   
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación requiere 4 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.")     
                     
           catg1=[ccp,HS.cpH_Perry7_3]
           
           return catg1
           
    elif bk==4:
        
        if eco=="A":
           print("\n\nEcuación de ajuste polinomial de grado 4")
           print("\nIngrese las constantes en el orden indicado.")

           st2="".join(("C1, C2, C3, C4, C5 del compuesto ",st1," ?:"))
           
           while True:
               try: 
                   ccp_st=input(st2).split(", ");        
                   ccp=[float(i) for i in ccp_st]
                   break
          
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.") 
            
           while len(ccp)!=5:
               print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       ccp_st=input(st2).split(", ");        
                       ccp=[float(i) for i in ccp_st]
                       break
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.")     
           
           catg1=[ccp,HS.cpH_Perry8_1]
           
           return catg1
    
        elif eco=="B":
           print("\n\nEcuación de ajuste hiberbólico") 
           print("\nIngrese las constantes en el orden indicado")
           print("\n.") 
           
           st2="".join(("C1, C2, C3, C4, C5 del compuesto ",st1," ?:"))
           
           while True:
               try: 
                   ccp_st=input(st2).split(", ");        
                   ccp=[float(i) for i in ccp_st]
                   break
          
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.") 
            
           while len(ccp)!=5:
               print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")                 
               print("\nIngrese las constantes en el orden indicado")
               print("\n.") 
                 
               while True:
                   try: 
                       ccp_st=input(st2).split(", ");        
                       ccp=[float(i) for i in ccp_st]
                       break
                   except ValueError:
                       print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                       print("\nIngrese las constantes en el orden indicado")
                       print("\n.")     
                      
           catg1=[ccp,HS.cpH_Perry8_2]       
           
           return catg1
    
    elif bk==5:
        print("\n\nEcuación de ajuste polinomial")
        print("\nIngrese las constantes en el orden indicado.") 
            
        st2="".join(("A, B, C, D del compuesto ",st1," ?:"))
        
        while True:
               try: 
                   ccp_st=input(st2).split(", ");        
                   ccp=[float(i) for i in ccp_st]
                   break
          
               except ValueError:
                   print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                   print("\nIngrese las constantes en el orden indicado")
                   print("\n.") 
            
        while len(ccp)!=4:
            print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")                 
            print("\nIngrese las constantes en el orden indicado")
            print("\n.") 
                 
            while True:
                try: 
                    ccp_st=input(st2).split(", ");        
                    ccp=[float(i) for i in ccp_st]
                    break
                
                except ValueError:
                    print("\nError en el dato de entrada. La ecuación requiere 5 constantes.")
                    print("\nIngrese las constantes en el orden indicado")
                    print("\n.")           
            
        catg1=[ccp,HS.cpH_SVN,Rcons]
        
        return catg1        
        


#pathDir="C:\Users\RAZZ\Desktop\tesis\version12\Scilab\termoII\Equilibrio_rxns\"
#Rcons=8.314
##catalog=[)
##n=1
##
#n=4
#numR=2; numP=1; numI=1; numP2=numR+numP;
#catalog=[)
#for i=1:n
#    if i<=numR
#        st1="R"+string(i)
#    elif i>numR & i<=numP2
#        st1="P"+string(i-numR)
#    elif i>numP2
#        st1="I"+string(i-numP2)
#    def
#    print("\nCONSTANTES PARA EL CÁLCULO DE LA PRESIÓN DE VAPOR DEL COMPUESTO %s\n",st1)   
#    catalog(i)=ccp_ing(pathDir,st1,Rcons)
#def  
#
#disp(catalog)
##
##lc=[); lf_cpH=[); lf_cpS=[)
##for i=1:n
##    compt=catalog(i); valc=compt(1); valf_H=compt(2); valf_S=compt(2)
##               
##    if length(compt)==3
##        valc=[valc,Rcons)
##    def
##    disp(compt); disp("hola compt")
##    disp(valc); disp("hola valc")
##    disp(valf_H); disp("hola valf_H")
##    disp(valf_S); disp("hola valf_S")
##    lc(i)=valc; 
##    lf_cpH(i)=valf_H; 
##    lf_cpS(i)=valf_S
##def
##           
###Psis=101.33; #las unidades de las presiones deben ser kPa
###Tsis0=30; TsisK0=Tsis0+273.15; #las unidades de las presiones deben ser K
###pathDir="C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Scilab\\termoII\\Equilibrio_Fases_Multi\\"
###st1=string(1)
###cat1=ccp_ing(pathDir,Psis,TsisK0,st1)
#
