# -*- coding: utf-8 -*-
"""
Created on Fri Jan 20 15:35:05 2017

@author: RAZZ
"""

""""rootSecante.sci
Implementa el método de Newton para encontrar una raíz f(x)=0.
Requiere dos funciones: y=f(x) y y=fp(x) donde fp(x) es la derivada de f(x).
La búsqueda comienza en x0. La raíz es retornada como r
"""

import numpy as np
from inspect import isfunction

class IntervaloNoEncontrado(Exception):
    def _init_(self,value):
        Exception._init_(self,value)
        
class ErrorArgumento(Exception):
    def _init_(self,value):
        Exception._init_(self,value)

def fp(x,f,param):
    h=0.001
    xv=[x-2*h,x-h,x+h,x+2*h]
    
    fxv=[]
    i=0
    while i<=3:
       f_xv=rootSecantePlus2A_evalf(f,xv[i],param); fxv.append(f_xv)
       i=i+1
    
    #print("Este es fxv")
    #print(fxv)
    fun=(-fxv[3]+8*fxv[2]-8*fxv[1]+fxv[0])/(12*h);
    
    #se calcula la derivada de la funcion f7 a traves de la formula de
    #cuatro puntos para diferencias dividas finitas centradas 
    return fun

def rootSecantePlus2A(x0,func,param,tol,imax,store):
    
    #Obtiene los argumentos de entrada
    if not isfunction(func):
    #Debe ser una funcion (sin compilar o compilada?) o una lista
        raise ErrorArgumento("\n%s: Tipo erróneo de argumento #%d: se espera una función\n" % ("rootBracket_3",1));        
   
    vi=[]; vx=[]; f_x=[]; ve=[]
    ve.append(0);
    iterv=0;
    
    vx.append(x0) #primera raíz del vector x
    rv=vx[iterv] #primera raiz a utilizar en el error%
    vi.append(iterv+1); #guarda el número de iteración
    fx=rootSecantePlus2A_evalf(func, x0, param); #print("linea 57 %8.7f" % fx); 
    fx_p=fp(x0, func, param); #print("linea 58 %8.7f" % fx_p); 
    f_x.append(fx)
    x=x0;
    
    r=x0-fx/fx_p; #Fórmula de Newton para la próxima raíz estimada
    
    iterv=iterv+1;
    
    vx.append(r) #segunda raíz del vector vx
    rn=vx[iterv]; #segunda raíz a utilizar en el error%
    vi.append(iterv+1) #guarda el número de iteracion
    fx=rootSecantePlus2A_evalf(func, r, param); #print("linea 69 %8.7f" % fx); 
    fx_p=fp(r, func, param); #print("linea 70 %8.7f" % fx_p); 
    f_x.append(fx)    
    
#    iterv=iterv+1
    if r<0:
        r=0
    
    if(rn!=0):
      ve.append(abs((rv-rn)/rn)*100) #obtiene el error%
    else:
      ve.append(0); #caso en el que el denominador es cero, error% se ajusta
      #a 100     
      
    op=1
    
    while op==1:
       #print("iteración %d" % (iterv+1))
       #Se asigna el valor de r anterior
       x=r
       r=x-fx/fx_p
       
       iterv=iterv+1
       
       vx.append(r)
       rn=vx[iterv]; #segunda raíz a utilizar en el error%
       rv=vx[iterv-1]
       vi.append(iterv+1) #guarda el número de iteracion
       
       fxw=fx
       fx=rootSecantePlus2A_evalf(func, r, param); #print("linea 95 %f" % fx); 
       fx_p=fp(r, func, param); #print("linea 96 %f" % fx_p); 
       f_x.append(fx)
       dif_fx=abs(fxw-fx)    
#       print(x); print(vx[iterv]); print(vi[iterv]); print(fx); print("\n")
       
       if(rv!=0):
         ve.append(abs((rv-rn)/rn)*100)
       else:
         ve.append(ve[iterv-1]); #caso en el que el denominador es cero, error% se ajusta
         #al valor de la anterior iteracion ;
    
       if (r-x)<tol:
           dif_fx=abs(fxw-fx)
           
           if dif_fx>tol:
               op=1
           else:
               op=2
                  
       if iterv>=imax:
           break
    #print(vx); print(vi); print(f_x); print(ve); print("Linea 106"); print(vi)
    
    if (store==True):
        
        vm=np.zeros([len(vi),4]) 
        
        vm[:,0] = vi[0:len(vi)]  #//extrae los valores del vector vi desde 
         #la columna 0 hasta la columna iter-isima
        vm[:,1] = vx[0:len(vi)]  #igual que en la anterior linea pero con el vector vx
        vm[:,2]= f_x[0:len(vi)]
        vm[:,3] = ve[0:len(vi)] #igual que en la anterior linea pero con el vector vx        
        
    else:
        vm=np.array([len(vi),vx[iterv],f_x[iterv],ve[iterv]])
    return vm

def rootSecantePlus2A_evalf(func, x, param):
    if param is not None: 
        argsf=(x,)+param
        y=func(*argsf)
        
    else:
        y=func(x)
    return y

