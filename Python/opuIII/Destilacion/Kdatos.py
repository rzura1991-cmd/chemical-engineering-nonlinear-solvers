
# -*- coding: utf-8 -*-2
"""
Created on Sun Feb 26 18:43:37 2017

@author: RAZZ
"""
def cad_comp_imp(car,n):  
    st1=[]; st2=[]; st3=""; st4=""
    
    for i in range(n):
        if n==2:
            if i==0:                
                st1t="".join(("\n\t",car,str(i+1),"=%6.5f y "))
                st1.append(st1t)
                st2_1="".join((car,"[")); st2_2=str(i); st2_3="], "                
                st2t="".join((st2_1,st2_2,st2_3))
                st2.append(st2t)
            
            elif i==1:
                st1t="".join((car,str(i+1)+"=%6.5f\n"))
                st1.append(st1t)
                st2_1="".join((car,"[")); st2_2=str(i); st2_3="]"
                st2t="".join((st2_1,st2_2,st2_3))
                st2.append(st2t)
         
        elif n!=2:
            if i!=n-1:
                if i!=n-2:
                    if i==0:
                        st1t="".join(("\n\t",car,str(i+1),"=%6.5f, "))
                        st1.append(st1t)
                        #print(st(j))
                        #print(j)
                        st2_1="".join((car,"[")); st2_2=str(i); st2_3="], "
                        st2t="".join((st2_1,st2_2,st2_3))
                        st2.append(st2t)
                    
                    elif i!=0:
                        st1t="".join((car,str(i+1),"=%6.5f, "))
                        st1.append(st1t)
                        #print(st(j))
                        #print(j)
                        st2_1="".join((car,"[")); st2_2=str(i); st2_3="], "
                        st2t="".join((st2_1,st2_2,st2_3))
                        st2.append(st2t)
    
                elif i==n-2:
                    st1t="".join((car,str(i+1),"=%6.5f y "))
                    st1.append(st1t)                    
                    st2_1="".join((car,"[")); st2_2=str(i); st2_3="], "
                    st2t="".join((st2_1,st2_2,st2_3))
                    st2.append(st2t)
                    
            elif i==n-1:
                st1t="".join((car,str(i+1),"=%6.5f\n"))
                st1.append(st1t)
                #print(j)
                st2_1="".join((car,"[")); st2_2=str(i); st2_3="]"
                st2t="".join((st2_1,st2_2,st2_3))
                st2.append(st2t)
                #print(st2_2)
                #print(st2(i))             

        st3="".join((st3,st1[i]))
        st4="".join((st4,st2[i]))
        #print(st3)
        
    return [st3,st4]


#prueba unión de métodos
import os
import numpy as np
r_prin = os.path.abspath(""); os.chdir(r_prin)
#print(direc)

#### ESTE PROGRAMA PERMITE CALCULAR LOS VALORES K DE EQUILIBRIO LÍQUIDO VAPOR DE MEZCLAS DE 2, 3 Y 4 COMPONENTES####/

while True:
    try:
        print("\n\nSeleccione el tipo de mezcla en solución con Equlibrio Líquido Vapor:\n")
        print("1. Sistema Binario\n")
        print("2. Sistema Ternario\n")
        print("3. Sistema Cuaternario\n")
        opC=int(input("?: "));
        break
    except:
        print("\nDebe ingresar 1, 2 o 3")

while (np.all(opC!=np.array([1,2,3]))):
    print("\nError en los datos de entrada")

    while True:
        try:
            print("\n\nSeleccione el tipo de mezcla en solución con Equlibrio Líquido Vapor:\n")
            print("1. Sistema Binario\n")
            print("2. Sistema Ternario\n")
            print("3. Sistema Cuaternario\n")
            opC=int(input("?: "));
            break
        except:
            print("\nDebe ingresar 1, 2 o 3")

while True:
    try:
        print("\n\nSeleccione el tipo de cálculo a realizar: \n")
        print("1. Puntos de Burbuja y de Rocío P\n")
        print("2. Puntos de Burbuja y de Rocío T\n")
        op_p=int(input("?: "));
        break
    except:
        print("\nDebe ingresar 1 o 2")

while (np.all(op_p!=np.array([1,2]))):    
    print("\nError en los datos de entrada")
    
    while True:
        try:
            print("\n\nSeleccione el tipo de mezcla en solución con Equlibrio Líquido Vapor:\n")
            print("1. Puntos de Burbuja y de Rocío P\n")
            print("2. Puntos de Burbuja y de Rocío T\n")
            op_p=int(input("?: "));
            break
        except:
            print("\nDebe ingresar 1 o 2")

while True: 
    try:    
        print("\n\nSeleccione el grado de idealidad de la solución a tomar en cuenta en los cálculos: \n")
        print("1. Se consideran mezclas gaseosas y soluciones liquidas ideales\n")
        print("2. La fase vapor es un gas ideal pero se consideran desviaciones de la idealidad en la fase líquida (Ley de\n")
        print("   de Raoult modificada.\n")
        print("3. La fase vapor y la fase líquida presentan desviaciones de la idealidad (Formulación Gamma-Phi)\n")
        op_gid=int(input("?: "));  
        break
    except:
        print("\nDebe ingresar 1, 2 o 3. Grado de idealidad de la solución a tomar en cuenta.")    

while (np.all(op_gid!=np.array([1,2,3]))):    
    print("\nError en los datos de entrada.")    
    
    while True: 
        try:    
            print("\n\nSeleccione el grado de idealidad de la solución a tomar en cuenta en los cálculos: \n")
            print("1. Se consideran mezclas gaseosas y soluciones liquidas ideales\n")
            print("2. La fase vapor es un gas ideal pero se consideran desviaciones de la idealidad en la fase líquida (Ley de\n")
            print("   de Raoult modificada.\n")
            print("3. La fase vapor y la fase líquida presentan desviaciones de la idealidad (Formulación Gamma-Phi)\n")
            op_gid=int(input("?: "));  
            break
        except:
            print("\nDebe ingresar 1, 2 o 3.")    
            

op_gid=op_gid-1;

if op_gid==2:
    while True:    
        try:
            print("\n\nEl cálculo de los coeficientes de fugacidad utiliza los segundos coeficientes del virial para los")
            print("\ncompuestos. ¿Cuenta con coeficientes del virial?: \n\n")
            print("1. Si\n")
            print("2. No\n")        
            opB=int(input("?: "))
            break
            
        except:
            print("\n\nDebe ingresar 1 o 2. ¿Cuenta con coeficientes del virial?: \n\n")
            
    while (np.all(opB!=np.array([1,2]))):        
        print("\n\nError en los datos d en trada. Debe ingresar 1 o 2.")
        print("\n¿Cuenta con coeficientes del virial?: \n\n")
        
        while True:    
            try:
                print("\n\nEl cálculo de los coeficientes de fugacidad utiliza los segundos coeficientes del virial para los")
                print("\ncompuestos. ¿Cuenta con coeficientes del virial?: \n\n")
                print("1. Si\n")
                print("2. No\n")        
                opB=int(input("?: "))
                break
            
            except:
                print("\n\nDebe ingresar 1 o 2. ¿Cuenta con coeficientes del virial?: \n\n")    
    
    if opB==1:
        opB=2
    elif opB==2:
        opB=1    
    
    while True:
        try:
            print("\n\n¿Puede considerarse la fase vapor como una solución ideal?\n")
            print("1. Si\n")
            print("2. No\n")
            opi=int(input("?: "))
            break
        
        except:
            print("\n\nDebe ingresar 1 o 2. ¿Puede considerarse la fase vapor como una solución ideal?\n")
    
    while (np.all(opi!=np.array([1,2]))):        
        while True:
            try:
                print("\n\n¿Puede considerarse la fase vapor como una solución ideal?\n")
                print("1. Si\n")
                print("2. No\n")
                opi=int(input("?: "))
                break
            
            except:
                print("\n\nDebe ingresar 1 o 2. ¿Puede considerarse la fase vapor como una solución ideal?\n")            
else:
    opB=1; opi=1

print("\n")
print("\nPara los cálculos de vaporización instantánea se necesitan la temperatura y presión del sistema:")
print("Ingrese la temperatura del sistema en Kelvin.")

while True:
    try:
        t=float(input("? :"));
        break;
    except:
        print("\nError en el dato de entrada. Ingrese la temperatura del sistema en Kelvin")        

while t<0:
    print("Ingrese una temperatura positiva")
    
    while True:
        try:
            t=float(input("? :"));
            break
        except:
            print("\nError en el dato de entrada. Ingrese la temperatura del sistema en Kelvin")        
       
print("\n")
print("Ingrese la presión del sistema en Kpa: ")

while True:
    try:
        p=float(input("? :"));
        break
    except:
        print("\nError en el dato de entrada. Ingrese la presión del sistema en Kpa: ")        

while p<0:
    print("Ingrese una presión positiva.")
    
    while True:
        try:
            p=float(input("? :"));
            break
        except:
            print("\nError en el dato de entrada. Ingrese la presión emperatura del sistema en Kpa")     

r1=os.path.join(r_prin,r"opcionesK"); os.chdir(r1)  
from opcK import com_ing
from opcK import opcK
from opdK import opdK

n=opC+1
car="z"
sf_aux1="".join(("\nIngrese el vector de las composiciones molares ",car," en el orden indicado."))
sf_aux2="".join(("\nLa suma de los elementos del vector de las composiciones ",car," debe ser igual a 1\n"))
sf_aux3="".join(("\nAdemás dicho vector debe tener ",str(n)," columnas.\n"))
z=com_ing(n,car,sf_aux1,sf_aux2,sf_aux3)            

#op_gid=1; op_p=1; opi=1; opB=1; 

while True:
       try:
           print("\nPuede imprimir los resultados para los cálculos de punto de burbuja y rocío\n")
           print("y de vaporización instantánea\n")
           print("1. Imprimir en la consola de Spyder\n")
           print("2. Imprimir en archivos .csv (pueden abrise en excel)\n")
           print("3. No imprimir nada\n")                
           imp_op=int(input("? "))
           break
      
       except:
           print("\nDebe ingresar 1, 2 o 3 \n")

while (np.all(imp_op!=np.array([1,2,3]))):
        print("\nDebe ingresar 1, 2 o 3\n")
        print("1. Imprimir en la consola de Scilab\n")
        print("2. Imprimir en archivos .csv (pueden abrise en excel)\n")
        print("3. No imprimir nada\n")                            
           
        while True:   
            try:        
                imp_op=int(input("?: ")); 
                break

            except ValueError:
                print("\nDebe ingresar 1, 2 o 3")          
    

if imp_op==2:    
    now=int(np.random.rand()*10000)          
    imp=[imp_op,now]        
else:
    imp=[imp_op]

if op_gid==0 or op_gid==1:
    param=None
    ct=opcK(op_gid,op_p,n,r_prin,p,t,z,imp,param)
    #print(op_gid); print(op_p);print(r_prin); print(r2arch)
elif op_gid==2:
    param=[opi,opB]
    ct=opcK(op_gid,op_p,n,r_prin,p,t,z,imp,param)

#print("\n")
#print(ct)
#print("\n")
lpk=opdK(op_gid,op_p,ct)

#print(lpk); print("\n"); print(lpk[2]); print("\n"); print(lpk[3])

r4=os.path.join(r_prin,r"cal_K"); os.chdir(r4)  
#print(r4)
from Vaporz_ins2 import vi

#print(r_prin); print(r4)

np.set_printoptions(precision=6)
if op_gid==0 or op_gid==1:
    param=None
    resultados=vi(op_gid,op_p,p,t,z,lpk,n,r_prin,imp,param)
elif op_gid==2:
    param=(opi,opB)
    resultados=vi(op_gid,op_p,p,t,z,lpk,n,r_prin,imp,param)    

#2
#print(resultados)
#print("linea 142 Kdatos, resultados")
#print(resultados)

if resultados==0:
    print("\n\tPruebe diferentes condiciones de presiones y temperatura")

else:
    v=resultados[0]; x=resultados[1]; y=resultados[2]; K=resultados[3]
    
    #print("linea 152 Kdatos"); print(resultados); print(x); print(y); print(K)
    #print(x)
    print("\n\t*****Estos son los resultados*****"); 
    print("\n\tLas moles de vapor son: %f" % v)
    
    car="x"; 
    catx_car=cad_comp_imp(car,n)
    st1xcar=catx_car[0]; st1ximp="".join(("(",catx_car[1],")"))
    
    car="y"; 
    caty_car=cad_comp_imp(car,n)
    st1ycar=caty_car[0]; st1yimp="".join(("(",caty_car[1],")"))        
        
    car="K";
    catk_car=cad_comp_imp(car,n)
    st1kcar=catk_car[0]; st1kimp="".join(("(",catk_car[1],")"))        
        
#    print(st1xcar); print(st1ycar); print(st1kcar); print(st1ximp); print(st1yimp); print(st1kimp)
    
    #print(st1xcar); print(st1ximp)    
    
    print("".join(("\n\tLos valores de x son:  ",st1xcar)) % eval(st1ximp))
    print("".join(("\n\tLos valores de y son: ",st1ycar)) % eval(st1yimp))
    print("".join(("\n\tLos valores de K son: ",st1kcar)) % eval(st1kimp))    
    