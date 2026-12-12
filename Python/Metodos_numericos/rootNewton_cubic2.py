# -*- coding: utf-8 -*-
"""
Created on Fri Jan 20 17:09:08 2017

@author: RAZZ
"""

"""
rootNewton.sci
Implementa el método de Newton para encontrar una raíz f(x)=0.
Requiere dos funciones: y=f(x) y y=fp(x) donde fp(x) es la derivada de f(x).
La búsqueda comienza en x0. La raíz es retornada como r
"""
import numpy as np
from inspect import isfunction

class ErrorArgumento(Exception):
    def _init_(self,value):
        Exception._init_(self,value)


def rootNewton_cubic2(x0,f,fp,arg,tol,imax,store):
    
    if not isfunction(f):
    #Debe ser una funcion (sin compilar o compilada?) o una lista
        raise ErrorArgumento("\n%s: Tipo erróneo de argumento #%d: se espera una función\n" % ("rootBracket_3",1))
    
    if not isfunction(fp):
    #Debe ser una funcion (sin compilar o compilada?) o una lista
        raise ErrorArgumento("\n%s: Tipo erróneo de argumento #%d: se espera una función\n" % ("rootBracket_3",1))
    
    vi=[]; vx=[]; f_x=[]; ve=[]
    ve.append(0);
    iterv=0;
    
    vx.append(x0) #primera raíz del vector x
    rv=vx[iterv] #primera raiz a utilizar en el error%
    vi.append(iterv+1); #guarda el número de iteración
    fx=rootNewton_cubic2_evalf(f,x0,arg); f_x.append(fx)
    x=x0;
    
    fpv=rootNewton_cubic2_evalf(fp,x0,arg);
    r=x0-fx/fpv; #Fórmula de Newton para la próxima raíz estimada
    iterv=iterv+1
    vx.append(r)  #segunda raíz del vector vx
    rn=vx[iterv] #segunda raíz a utilizar en el error%
    vi.append(iterv+1) #guarda el número de iteracion
    fr=rootNewton_cubic2_evalf(f,r,arg); f_x.append(fr); 
    
    if(rn!=0):
      ve.append(abs((rv-rn)/rn)*100); #obtiene el error%
    else:
      ve.append(0); #caso en el que el denominador es cero, error% se ajusta
      #a 0     
        
    while (abs(r-x)>tol)&(iterv<=imax):
       x=r #Se asigna el valor de r anterior
       fr=rootNewton_cubic2_evalf(f,x,arg);
       fpv=rootNewton_cubic2_evalf(fp,x,arg);
       r=x-fr/fpv #Fórmula de Newton para la próxima raíz estimada
       iterv=iterv+1;
       vx.append(r)  #Se asigna a la columna iterv-isima el valor de iterv   
       rn=vx[iterv] #valor nuevo de raíz a utilizar en el error%
       rv=vx[iterv-1] #antiguo valor de raíz a utilizar en el error%
       vi.append(iterv) #guarda el numero de iteracion       
       f_x.append(fr)
        
       if(rv!=0):
         ve.append(abs((rv-rn)/rn)*100)
       else:
         ve.append(iterv-1); #caso en el que el denominador es cero, error% se ajusta
      #al valor de la anterior iteracion ;       

    if (store==True):
        
        vm=np.zeros([iterv,4]) 
        
        vm[:,0] = vi[0:iterv]  #//extrae los valores del vector vi desde 
         #la columna 0 hasta la columna iter-isima
        vm[:,1] = vx[0:iterv]  #igual que en la anterior linea pero con el vector vx
        vm[:,2]= f_x[0:iterv]
        vm[:,3] = ve[0:iterv] #igual que en la anterior linea pero con el vector vx        
              
    else:
        vm=np.array([iterv,vx[iterv-1],f_x[iterv-1],ve[iterv-1]])
    return vm

def rootNewton_cubic2_evalf(func, x, param):
    if param is not None: 
        argsf=(x,)+param
        y=func(*argsf)
        
    else:
        y=func(x)
    return y
