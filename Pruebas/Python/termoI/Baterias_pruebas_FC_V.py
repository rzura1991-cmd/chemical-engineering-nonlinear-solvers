# -*- coding: utf-8 -*-
"""
Created on Tue Mar 14 15:18:28 2017

@author: RAZZ
"""

#variables importantes
#cuatro juegos, únicas variables: estado de la sustancia, ecuación de estado utilizada y método de resolución

def bat(est,ec,met):
    import os      
    
    
    dir1=os.path.abspath(""); os.chdir(dir1); #print(dir1)
    dir2=os.path.abspath("..\..\..\Python"); #print(dir2)
    r_prin=os.path.join(dir2,r"termoI\prop_volumetricas_fluidos_puros"); #print(pathDir)    
    r2=os.path.join(r_prin,r"sub_file"); os.chdir(r2)
    from prueba_sat import desc_region
        
    tc=425.1; pc=37.96
    
    if est==1:
        consat=1; t=350; p=9.4573; 
    
    elif est==2:
        consat=2; t=350; p=25;
    
    elif est==3:
        consat=2; t=350; p=8; tc=425.1; pc=37.96
    
    elif est==4:
        consat=2; t=510; p=25; tc=425.1; pc=37.96    
        
    desc_region(t,tc,p,pc,met,ec,consat,r_prin)


#est=1 para condiciones de saturación
#est=2 para condiciones de liquido comprimido
#est=3 para condiciones de sobrecalentamiento, T<Tc
#est=4 para condiciones de sobrecalentamiento, T>Tc

est=1; ec="E"; met=3

bat(est,ec,met)
