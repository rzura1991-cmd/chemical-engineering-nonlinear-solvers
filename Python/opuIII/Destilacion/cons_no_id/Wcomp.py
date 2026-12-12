# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 18:48:14 2017

@author: RAZZ
"""
import numpy as np

def Wcomp(v,aij,Tsis,x,n): #R debe ser 1.987 cal/(mol*K) porque los coeficientes aij
    #tienen unidades de cal/mol, R puede evitarse como parámetro
    R=1.987
    
    np.set_printoptions(6)
    lamb=np.zeros((n,n))
    for i in range(n):
        for j in range(n):
           lamb[i][j]=v[j]*np.exp(-aij[i][j]/(R*Tsis))/v[i];         
            
    #disp(lamb) 
    s1=np.zeros(n); sk=np.zeros(n); ln_coef_act=np.zeros(n)
    for i in range(n):
        
        p1=np.zeros(n)        
        for j in range(n):
            p1[j]=x[j]*lamb[i][j]
                
        s1[i]=1-np.log(sum(p1))
        #disp("s1")
        #disp(s1(1,i))
        
        p2=np.zeros(n); rk=np.zeros(n)
        for k in range(n):
            p2[k]=x[k]*lamb[k][i]
            
            p3=np.zeros(n)
            for j in range(n):
               p3[j]=x[j]*lamb[k][j]

            s3=sum(p3)              
              
            rk[k]=p2[k]/s3   
            #disp("rk")
            #disp(rk(k))        
           
        sk[i]=-sum(rk)           
        #disp("sk")
        #disp(sk(1,i))
           
        #disp(s1(1,i))
        #disp(sk(1,i))
        ln_coef_act[i]=s1[i]+sk[i]
        #disp(ln_coef_act(1,i))    
    
    Cof=np.zeros(n)
    for i in range(n):
        Cof[i]=np.exp(ln_coef_act[i]);

    return Cof

#n=2 #sistema 1-propanol(1) / agua(2)
#v=[75.14,18.07];
#aij=[0,775.48;1351.9,0]
#x=[0.3,0.7]
#Tsis=361.107695 #solucion ideal
#Tsis=361.424235 #solucion ideal, resuelto con secante
#Tsis=361.243071 #phi, solucion ideal
#Tsis=361.246329 #phi, solucion real
#cof=Wcomp(v,aij,Tsis,x,n)
#disp("los coeficientes de actividad son ")
#disp(cof)
#
#n=3 #sistema acetona(1) / metanol(2) / agua(3)
#v=[74.05,40.73,18.07];
#aij=[[0,-161.88,291.27],[583.11,0,107.38],[1448.01,469.55,0]]
#x=[0.3,0.4,0.3]
#Tsis=334.085037 #solucion ideal
##Tsis=334.09455 #phi, solucion ideal
##Tsis=334.093 #phi, solucion real
#cof=Wcomp(v,aij,Tsis,x,n)
#
#print("los coeficientes de actividad son ")
#print(cof)

#n=4 #sistema benceno(1)/etanol(2)/metilciclopentano(3)/benceno(4)
#v=[127.301,58.68,109.67,89.41]
#a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9]; a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
#aij(1,1:4)=a1j; aij(2,1:4)=a2j; aij(3,1:4)=a3j; aij(4,1:4)=a4j
#x=[0.162,0.068,0.656,0.114]

#sin coeficientes del virial
#Tsis=335.858656; #ley de Raoult modificada
#Tsis=335.496877 #phi, solucion ideal
#Tsis=335.484745 #phi, solucion real

#con coeficientes del virial
#Tsis=335.469004 #phi, solucion ideal
#Tsis=335.699134
#disp("los coeficientes de actividad son ")
#cof=Wcomp(v,aij,Tsis,x,n)
#disp(cof)
