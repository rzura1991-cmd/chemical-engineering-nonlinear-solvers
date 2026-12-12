# -*- coding: utf-8 -*-
"""
Created on Sat Jan 21 17:03:58 2017

@author: RAZZ
"""

#prueba unión de métodos
import os
r_prin = os.path.abspath(""); os.chdir(r_prin)
#print(direc)

#import fv2
r2 = os.path.join(r_prin,r'sat_condicion')
os.chdir(r2)
#print(filename)
from prueba_sat import desc_region_cubic

r3 = os.path.join(r_prin,r'calc_res')
os.chdir(r3)
#print(filename)
from Hr_Sr_calc import Hr_Sr_imp


#se elige la ecuacion de estado
print("\nElige la ecuación cúbica de estado a ocupar")
print("\n\nA.Ecuación de van der Waals")
print("\nB.Ecuación de Redlich-Kwong")
print("\nC.Ecuación de Soave-Redlich-Kwong")
print("\nD.Ecuación de Peng-Robinson")
opn=input("? "); 

while opn!="A" and opn!="B" and opn!="C" and opn!="D":
    print("\nDebe elegir A, B, C, D")
    print("\nA.Ecuación de van der Waals")
    print("\nB.Ecuación de Redlich-Kwong")
    print("\nC.Ecuación de Soave-Redlich-Kwong")
    print("\nD.Ecuación de Peng-Robinson")
    opn=input("?: ");


#se ingresan las condiciones de temperatura y presion

while True:   
    try:        
        t=float(input("Ingrese la temperatura en K?: ")); 
        break
    except ValueError:
        print("\nError en el dato de entrada. Pruebe otra vez.")

while (t<0.000):
    while True:   
        try:        
            t=float(input("Ingrese la temperatura en K?: ")); 
            break
        except ValueError:
            print("\nError en el dato de entrada. Pruebe otra vez")   

while True:   
    try:        
        p=float(input("Ingrese la presión en Kpa?: ")); 
        break
    except ValueError:
        print("\nError en el dato de entrada. Pruebe otra vez")

while (p<0.000):
    while True:   
        try:        
            p=float(input("Ingrese la presión en Kpa?: ")); 
            break
        except ValueError:
            print("\nError en el dato de entrada. Pruebe otra vez")   


#Si la temperatura es menor que la temperatura crítica, se calculará la presión de saturación 
#en base a la ecuación cúbica elegida 

while True:   
    try:        
        tc=float(input("\nIngrese la temperatura crítica en K?: ")); 
        break
    except ValueError:
        print("\nError en el dato de entrada. Pruebe otra vez")

while (tc<0.000):
    while True:   
        try:        
            tc=float(input("Ingrese la temperatura en K?: ")); 
            break
        except ValueError:
            print("\nError en el dato de entrada. Pruebe otra vez")   

while True:   
    try:        
        pc=float(input("Ingrese la presión crítica en Kpa?: ")); 
        break
    except ValueError:
        print("\nError en el dato de entrada. Pruebe otra vez")

while (pc<0.000):
    while True:   
        try:        
            pc=float(input("Ingrese la presión en Kpa?: ")); 
            break
        except ValueError:
            print("\nError en el dato de entrada. Pruebe otra vez")   


lz=desc_region_cubic(t,tc,p,pc,opn,r_prin)    
#print("lz"); print(lz); print("\n")
#print(lz(1))

res=Hr_Sr_imp(lz,t,tc,p,pc,opn)

if res!=0:
    Hr=res[0]; Sr=res[1]
    print("\nLa Entalpía Residual Hr en J/mol es: %f" % Hr)
    print("\nLa Entropía Residual Sr en J/mol K es: %f\n" % Sr)

else:
    print("\nPruebe distintas condiciones de temperatura y presión\n")
