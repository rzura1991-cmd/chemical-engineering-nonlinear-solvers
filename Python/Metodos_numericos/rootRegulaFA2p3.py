# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 06:25:35 2017

@author: RAZZ
"""

import numpy as np
from inspect import isfunction

class IntervaloNoEncontrado(Exception):
    def _init_(self,value):
        Exception._init_(self,value)
        
class ErrorArgumento(Exception):
    def _init_(self,value):
        Exception._init_(self,value)


def rootRegulaFA3(x0,func,param,bracket,tol,imax,store):
        
    if not isfunction(func):    
        raise ErrorArgumento("\n%s: Tipo erróneo de argumento #%d: se espera una función\n" % ("rootBracket_3",1));
    
    #print("xl es %f, xu es %f" % (xl, xu))
    ve=[0,0];
    iterv = 0;   
    
    (xl,xu)=bracket
    fxl=rootRegulaFA3_evalf(func, xl, param);
    
    fxu=rootRegulaFA3_evalf(func, xu, param);
    
    x=xu-fxu*(xl-xu)/(fxl-fxu); #Punto medio del interavalo
    fx=rootRegulaFA3_evalf(func, x, param)
    
    if(np.sign(fx)==np.sign(fxl)): #r esta en x,xu
       xl=x                #Se mueve xl a x
       fxl=fx
    elif(np.sign(fx)==np.sign(fxu)): #r esta en xl,x
       xu=x                    #Se mueve xu a x
       fxu=fx
    else: #Caso improbable en el que fx==0, la raíz se ha encontrado 
       xl=x #El intervalo se reduce a xl = xu = x  
       xu=x
    #print("Este es fxu: %f, este es fxl: %f" % (fxu, fxl))
    vi=[]; vx=[]; f_x=[]
    vi.append(iterv+1);
    vx.append(x);
    f_x.append(fx); #primera iteracion

    #print("Este es vi: %d, este es vx: %f, este es f_x: %f" % (vi[iterv],vx[iterv],f_x[iterv]))        
    iterv=iterv+1;
    
    if (fxl*fxu>=0): #Se asegura que a,b contiene una raíz
        raise IntervaloNoEncontrado('rootRegulaFA2: fxl*fxu>=0');    
    
    iu=0; #iu servira para contar el numero de veces que permanece inalterado
    il=0; #il servira para contar el numero de veces que permanece inalterado
    
    op=1
    while op==1:
        #Se detiene cuando el error en la raíz <tol y el
        #numero de iteraciones > 100
        x=xu-fxu*(xl-xu)/(fxl-fxu); #Punto medio del interavalo

        fxw=fx        
        
        fx=rootRegulaFA3_evalf(func, x, param)
        
        if(np.sign(fx)==np.sign(fxl)): #r esta en x,xu
            xl=x;                #Se mueve xl a x
            fxl=fx;
            iu=iu+1;
            if(iu>=2):
                fxu=fxu/2; #si xu permanece "estancado", el valor de la 
                #funcion en este valor de "estancamiento" se divide a la mitad            
            
        elif(np.sign(fx)==np.sign(fxu)): #r esta en xl,x
            xu=x;                    #Se mueve xu a x
            fxu=fx;
            il=il+1;
            if(il>=2):
                fxl=fxl/2; #si xl permanece "estancado", el valor de la 
                #funcion en este valor de "estancamiento" se divide a la mitad            
            
        else: #Caso improbable en el que fx==0, la raíz se ha encontrado 
            xl=x; #El intervalo se reduce a xl = xu = x  
            xu=x;
                 
        vi.append(iterv+1)   #Se asigna a la columna iter-isima de vi el  
        #print(vi[iterv])        
        #valor de iter
        vx.append(x)   #Se asigna a la columna iter-isima de vx el  
        #print(vx[iterv])        
        #valor de iter  
        f_x.append(fx);
        #print(f_x[iterv])
        rn=vx[iterv];
        rv=vx[iterv-1];  
        
        if(iterv>=1):
            if(rv!=0):
                ve.append(abs((rv-rn)/rn)*100);
            else:
                ve.append(0);          
        
        iterv = iterv +1;
                           
        if np.isreal(abs(xu-xl)/2):
        
            if abs(xu-xl)/2<tol:
               dif_fx=abs(fxw-fx)
           
               if dif_fx>tol:
                   op=1
               else:
                   op=2
            
        else:
            print("\nSe necesita una nueva estimación inicial")
            print("\nse obtuvo un resultado irreal para la raiz")
            print([xl,xu])
            break
        
        if iterv>=imax:
           break
    
    
    if (store==True):        
        #itervm=iterv-1
        #print(itervm)
        vm=np.zeros([iterv,4]) 
        
        vm[:,0] = vi[0:iterv]  #//extrae los valores del vector vi desde 
         #la columna 0 hasta la columna iter-isima
        vm[:,1] = vx[0:iterv]  #igual que en la anterior linea pero con el vector vx
        vm[:,2]= f_x[0:iterv]
        vm[:,3] = ve[0:iterv] #igual que en la anterior linea pero con el vector vx        
        
    else:
        #print(iterv); print(vi); print(vx); print(f_x); print(ve)
        vm=np.array([iterv,vx[iterv-1],f_x[iterv-1],ve[iterv-1]])
        #print(vm)
    return vm            
 

def rootRegulaFA3_evalf(func, x, param):
    if param is not None: 
        argsf=(x,)+param
        y=func(*argsf)
        
    else:
        y=func(x)
    return y