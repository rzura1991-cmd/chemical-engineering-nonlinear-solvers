# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 21:26:26 2017

@author: RAZZ
"""
import os
import numpy as np

#prueba unión de métodos
r_prin=os.path.abspath(""); 

dir1=os.path.join(r_prin,"cal_HSK"); os.chdir(dir1)
import cK

dir3=os.path.join(r_prin,"opcionesRxn"); os.chdir(dir3)
import func_cad as fncad

dir4=os.path.join(r_prin,"opcionesRxn"); os.chdir(dir4)
import defK

os.chdir(r_prin)
dir5=os.path.abspath("..\..\Metodos_numericos"); os.chdir(dir5)
from rootRegulaFA2p3 import rootRegulaFA3

while True:
    try:
        print("\n\nIngrese el número de reactivos:\n")        
        numR=int(input("?: "));
        break
    except:
        print("\nLa cantidad de reactivos es un número positivo")    

while numR<0:
    print("\nError en los datos de entrada. Ingrese el número de reactivos:")

    while True:
        try:            
            numR=int(input("?: "));
            break
        except:
            print("\nLa cantidad de reactivos es un número positivo")    
   
car="R"
sf_aux1="\nIngrese las cantidades molares iniciales de los reactivos en el orden indicado."
sf_aux2="\nLas cantidades molares iniciales de los reactivos pueden ser positivas o igual a 0\n"
sf_aux3="".join(("\nAdemás dicho vector debe tener ",str(numR)," columnas.\n"))
CantR=fncad.com_ing(numR,car,sf_aux1,sf_aux2,sf_aux3)    

car="vR"
sf_aux1="\nIngrese los coeficientes estequioétricos de los reactivos en el orden indicado."
sf_aux2="\nLos coeficientes estequiométricos de los reactivos deben ser negativos\n"
sf_aux3="".join(("\nAdemás dicho vector debe tener ",str(numR)," columnas.\n"))
vR=fncad.com_ingR(numR,car,sf_aux1,sf_aux2,sf_aux3)    


while True:
    try:
        print("\n\nIngrese el número de productos:\n")        
        numP=int(input("?: "));
        break
    except:
        print("\nLa cantidad de productos es un número positivo")    

while numP<0:
    print("\nError en los datos de entrada. Ingrese el número de productos:")

    while True:
        try:            
            numP=int(input("?: "));
            break
        except:
            print("\nLa cantidad de productos es un número positivo") 

car="P"
sf_aux1="\nIngrese las cantidades molares iniciales de los productos en el orden indicado."
sf_aux2="\nLas cantidades molares iniciales de los reactivos deben ser positivas\n"
sf_aux3="".join(("\nAdemás dicho vector debe tener ",str(numP)," columnas.\n"))
CantP=fncad.com_ing(numP,car,sf_aux1,sf_aux2,sf_aux3)    

car="vP"
sf_aux1="\nIngrese los coeficientes estequioétricos de los productos en el orden indicado."
sf_aux2="\nLos coeficientes estequiométricos de los productos deben ser negativos \n"
sf_aux3="".join(("\nAdemás dicho vector debe tener ",str(numP)," columnas.\n"))
vP=fncad.com_ing(numP,car,sf_aux1,sf_aux2,sf_aux3) 

Cant=np.hstack((CantR,CantP)); v=np.hstack((vR,vP))
#disp(Cant)


print("\n¿Hay presencia de compuestos inertes?")

while True:
    try:        
        print("\n1. Si")
        print("\n2. No")        
        CmI=int(input("?: "));
        break
    except:
        print("\nDebe ingresar 1 o 2")

while CmI<0:
    print("\nError en los datos de entrada. ¿Hay presencia de compuestos inertes?")

    while True:
        try:
            print("\n1. Si")
            print("\n2. No")        
            CmI=int(input("?: "));
            break
        except:
            print("\nDebe ingresar 1 o 2")

numI=0

if CmI==1:  
    print("\n¿Cuantos compuestos inertes son?")
    while True:
        try:            
            numI=int(input("?: "));
            break
        except:
            print("\nLa cantidad de compuesto inertes debe ser positiva")  

    while numI<0:
        print("\nLa cantidad de compuestos inertes debe ser positiva")   
        
        while True:
            try:            
                numI=int(input("?: "));
                break
            except:
                print("\nLa cantidad de productos es un número positivo")     
        
    car="I"
    sf_aux1="\nIngrese las cantidades molares iniciales de los productos en el orden indicado."
    sf_aux2="\nLas cantidades molares iniciales de los compuestos inertes deben ser positivas\n"
    sf_aux3="".join(("\nAdemás dicho vector debe tener ",str(numI)," columnas.\n"))
    CantIn=fncad.com_ing(numI,car,sf_aux1,sf_aux2,sf_aux3) 
    
    vI=np.zeros(numI)
    
    Cant=np.hstack((Cant,CantIn)); v=np.hstack((v,vI))

#disp(Cant); disp(v)
n=len(Cant)

print("\nIngrese la temperatura de reacción en K")

while True:
    try:        
        T=float(input("?: "));
        break
    except:
        print("\nLa temperatura debe ser positiva")    

while T<0:
    print("\nError en los datos de entrada. La temperatura debe ser positiva") 

    while True:
        try:            
            T=float(input("?: "));
            break
        except:
            print("\nLa temperatura debe ser positiva")


print("\nIngrese la presión de reacción en bares")

while True:
    try:        
        P=float(input("?: "));
        break
    except:
        print("\nIngrese la presión de reacción en bares")

while P<0:
    print("\nError en los datos de entrada. Ingrese la presión en bares") 

    while True:
        try:            
            P=float(input("?: "));
            break
        except:
            print("\nLa presión debe ser positiva")

datc=[numR,numP,numI]
K=defK.defConsEq(datc,T,P,v,r_prin); print(K)

e0=cK.Rlimit(Cant,v,K); #disp(e0)

tol=0.00001; imax=100; param=(Cant,v,K,P); h=0.0000005; e0=e0-h; bracket=[0+h,e0]; 
                                                   
vm1=rootRegulaFA3(e0,cK.comEq,param,bracket,tol,imax,store=True)
s1=vm1.shape;    

if len(s1)==1: 
    e_eq=vm1[1]
elif len(s1)==2:
    f1=s1[0]-1    
    e_eq=vm1[f1][1]
    

molv=[]; compv=[]
for i in range(n):
    molv.append(Cant[i]+v[i]*e_eq)

molT=sum(molv)

for i in range(n):
    compv.append(molv[i]/molT)


#numR=2; numP=1
numP2=numR+numP; 

R=molv[:numR]; P=molv[numR:numP2]; 
cR=compv[:numR]; cP=compv[numR:numP2]; 

print("\n\n\t*****Estos son los resultados*****"); 
print("\nEl grado de avance de la reacción es %5.3f " % e_eq)
print("\nCANTIDADES MOLARES")

car="R"; 
catR_car=fncad.cad_comp_imp(car,numR)
stRcar=catR_car[0]; stRimp="".join(("(",catR_car[1],")"))

stRc="".join(("\n\tLas cantidades molares de equilibrio de los reactivos R son:  ",stRcar))
print(stRc % eval(stRimp))

car="P"; 
catP_car=fncad.cad_comp_imp(car,numP)
stPcar=catP_car[0]; stPimp="".join(("(",catP_car[1],")"))    
stPc="".join(("\n\tLas cantidades molares de equilibrio de los productos P son:  ",stPcar))
print(stPc % eval(stPimp))


print("\nCOMPOSICIONES MOLARES")

car="cR"; 
catR_car=fncad.cad_comp_imp(car,numR)
stRcar=catR_car[0]; stRimp="".join(("(",catR_car[1],")"))
stRc="".join(("\n\tLas cantidades molares de equilibrio de los reactivos R son:  ",stRcar))
print(stRc % eval(stRimp))

car="cP"; 
catP_car=fncad.cad_comp_imp(car,numP)
stPcar=catP_car[0]; stPimp="".join(("(",catP_car[1],")"))    
stPc="".join(("\n\tLas cantidades molares de equilibrio de los productos P son:  ",stPcar))
print(stPc % eval(stPimp))


if CmI==1:
    
    print("\nCOMPUESTOS INERTES")
    numI2=numP2+numI; I=molv[numP2:numI2]; cI=compv[numP2:numI2]
        
    car="I"; 
    catI_car=fncad.cad_comp_imp(car,numI)
    stIcar=catI_car[0]; stIimp="".join(("(",catI_car[1],")"))
    stIc="".join(("\n\tLas cantidades molares de los compuestos inertes son:  ",stIcar))
    print(stIc % eval(stIimp))    
    
    car="cI"; 
    catI_car=fncad.cad_comp_imp(car,numI)
    stIcar=catI_car[0]; stIimp="".join(("(",catI_car[1],")"))
    stIc="".join(("\n\tLas cantidades molares de los compuestos inertes son:  ",stIcar))
    print(stIc % eval(stIimp))   
