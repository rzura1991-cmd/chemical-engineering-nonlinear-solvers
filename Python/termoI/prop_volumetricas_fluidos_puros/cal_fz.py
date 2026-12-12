# -*- coding: utf-8 -*-
"""
Created on Sat Jan 21 17:03:58 2017

@author: RAZZ
"""

import numpy as np
#prueba unión de métodos
import os
r_prin = os.path.abspath(""); os.chdir(r_prin)
#print(direc)

#import fv2
r2 = os.path.join(r_prin,'sub_file')
os.chdir(r2)
#print(filename)
from prueba_sat import desc_region


#se elige la ecuacion de estado
print("\nPor favor, elige la ecuación cúbica de estado o bien la correlacion de")
print("\nPitzer para el tercer coeficiente virial")
print("\n\nA.Ecuación de van der Waals")
print("\nB.Ecuación de Redlich-Kwong")
print("\nC.Ecuación de Soave-Redlich-Kwong")
print("\nD.Ecuación de Peng-Robinson")
print("\nE.Correlación de Pitzer del tercer coeficiente virial")
opn=input("? "); 

while opn!="A" and opn!="B" and opn!="C" and opn!="D" and opn!="E":
    print("\nDebe elegir A, B, C, D o E")
    print("\nA.Ecuación de van der Waals")
    print("\nB.Ecuación de Redlich-Kwong")
    print("\nC.Ecuación de Soave-Redlich-Kwong")
    print("\nD.Ecuación de Peng-Robinson")
    print("\nE.Correlación de Pitzer del tercer coeficiente virial")
    opn=input("?: ");


#se elige el metodo de resolución para la ecuación no lineal
print("\n\nPor favor, elige el método de resolución para la ecuación cúbica del volumen")
print("\n\n1.Método de Regula falsi")
print("\n2.Método de sustitución sucesiva")
print("\n3.Método de Newton-Raphson")

while True:   
    try:        
        op=int(input("?: ")); 
        break
    except ValueError:
        print("\nDebe elegir 1, 2 o 3")

while (np.all(op!=np.array([1,2,3]))):
    print("\nDebe elegir 1, 2 o 3")
    print("\n1.Método de Regula falsi")
    print("\n2.Método de sustitución sucesiva")
    print("\n3.Método de Newton-Raphson")
           
    while True:   
        try:        
            op=int(input("?: ")); 
            break
        except ValueError:
            print("\nDebe elegir 1, 2 o 3")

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
        p=float(input("Ingrese la presión en bares?: ")); 
        break
    except ValueError:
        print("\nError en el dato de entrada. Pruebe otra vez")

while (p<0.000):
    while True:   
        try:        
            p=float(input("Ingrese la presión en bares?: ")); 
            break
        except ValueError:
            print("\nError en el dato de entrada. Pruebe otra vez")   

print("\nSon la temperatura y la presión, condiciones de saturación?")
print("1. Si")
print("2. No o se desconoce")

while True:   
    try:        
        consat=int(input("?: ")); 
        break
    except ValueError:
        print("\nDebe elegir 1 o 2")

while (np.all(consat!=np.array([1,2,3]))):
    print("\nDebe elegir 1, 2 o 3")
    print("\n1.Método de Regula falsi")
    print("\n2.Método de sustitución sucesiva")
    print("\n3.Método de Newton-Raphson")
           
    while True:   
        try:        
            consat=int(input("?: ")); 
            break
        except ValueError:
            print("\nDebe elegir 1, 2 o 3")

print("\nSi escogio 2 se calculará la presión de saturación en base a la ecuación cúbica elegida")
print("y se determinará en base a dicha presión, la región en que se ubica la sustancia")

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
        pc=float(input("Ingrese la presión crítica en bares?: ")); 
        break
    except ValueError:
        print("\nError en el dato de entrada. Pruebe otra vez")

while (pc<0.000):
    while True:   
        try:        
            pc=float(input("Ingrese la presión en bares?: ")); 
            break
        except ValueError:
            print("\nError en el dato de entrada. Pruebe otra vez")   


desc_region(t,tc,p,pc,op,opn,consat,r_prin)
 