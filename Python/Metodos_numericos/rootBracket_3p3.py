# -*- coding: utf-8 -*-
"""
Created on Mon Jan 16 08:51:37 2017

@author: RAZZ
"""

"""rootBracket.sci
Dada una función f(x), un valor inicial x=x0 y un tama;o de
paso, busca un xl y un xu tal que f(x) cambien de signo 
dentro del intervalo [a,b], por lo tanto acotando una raíz.

la funcion original aceptaba unicamente tres argumentos: f, x0 y h
los argumentos de entrada se cambiaron por varargin para poder admitir los parametros 
de la funcion"""

from inspect import isfunction
import numpy as np

class ErrorArgumento(Exception):
    def _init_(self,value):
        Exception._init_(self,value)
        
class IntervaloNoEncontrado(Exception):
    def _init_(self,value):
        Exception._init_(self,value)

def rootBracket_3(func,x0,param,h):
    #Obtiene los argumentos de entrada   
    
    if not isfunction(func):
    #Debe ser una funcion (sin compilar o compilada?) o una lista
        raise ErrorArgumento("\n%s: Tipo erróneo de argumento #%d: se espera una función\n" % ("rootBracket_3",1));
    
       #disp("este es __comprob_f__")
       #disp(__comprob_f__)
    
    #print(param)
    xl=x0
    #disp("Este es xl")
    #disp(xl)
    
    fxl=rootBracket_evalf(func, xl, param)
    #disp("Este es fxl")
    #disp(fxl)
    
    xu=xl+h
    #disp("Este es xu")
    #disp(xu)
    fxu=rootBracket_evalf(func, xu, param)    
    #disp("Este es fxu")
    #disp(fxu)
    
    done=(np.sign(fxl)!=np.sign(fxu)); #si los signos de fxl y fxu difieren el programa ha cumplido su proposito
   
    if(not done): #si no hemos acotado la raíz
        if(abs(fxu)>abs(fxl)): #chequea si a -> b se está moviendo lejos del eje x
            h=-h #si es asi, utiliza un paso en la otra direccion
            xu=xl #y comenzaremos desde xl en lugar de xu 
            fxu=fxl
            
    while(not done):
        xl=xu #toma otro paso
        fxl=fxu
        h=2*h #toma pasos mas grandes cada vez
        
        xu=xl+h
        fxu=rootBracket_evalf(func, xu, param)    
        done=(np.sign(fxu)!=np.sign(fxl))
        
        if ((abs(fxu)>abs(fxl))&(not done)):
            raise IntervaloNoEncontrado("rootBracket_3: No se puede obtener un intervalo")            
    
    if xu<0:
        xu=0
    elif xl<0:
        xl=0
    
    return xl, xu
#Aqui termina rootBracket_3

def rootBracket_evalf(func, x, param):
    if param is not None: 
        argsf=(x,)+param
        y=func(*argsf)
        
    else:
        y=func(x)
    return y

"""def f(x):
    y=x**2-3*x+2
    return y
    
x0=0; h=0.001; param=()
xl,xu=rootBracket_3(f,x0,param,h)
print(xl)
print(xu)"""