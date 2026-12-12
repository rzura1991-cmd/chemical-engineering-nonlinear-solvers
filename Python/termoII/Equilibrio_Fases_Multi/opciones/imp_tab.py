# -*- coding: utf-8 -*-
"""
Created on Fri Mar  3 12:36:18 2017

@author: RAZZ
"""

def phitab_imp(n,car1,car3):    
    st1=[]; st1t=""; st3B=""
    for i in range(n+2):
       if i==0:
           st1t="  N iter,"           
           st1.append(st1t)
           
       elif i==1:
           st1t="".join(("           ",car1,","))
           st1.append(st1t)
           
       elif i==2:
           st1t="".join(("           phi",str(i-1),","))
           st1.append(st1t)
            
       elif i!=0 or i!=1 or i!=2:
           st1t="".join(("        phi",str(i-1),","))
           st1.append(st1t) 
       #disp(st3)           
#       print(i)     
       st3B="".join((st3B,st1[i]))
    
    st3B=st3B.split(","); st3="".join(st3B)  
    st4="   "+car3 
    
    return [st3,st3B,st4]

def coactab_imp(n,car1,car3):    
    st1=[]; st1t=""; st3B=""
    for i in range(n+2):
       if i==0:
           st1t="  N iter,"           
           st1.append(st1t)
           
       elif i==1:
           st1t="".join(("           ",car1,","))
           st1.append(st1t)
           
       elif i==2:
           st1t="".join(("         cof act",str(i-1),","))
           st1.append(st1t)
            
       elif i!=0 or i!=1 or i!=2:
           st1t="".join(("    cof act",str(i-1),","))
           st1.append(st1t) 
       #disp(st3)           
#       print(i)        
       st3B="".join((st3B,st1[i]))
    
    st3B=st3B.split(","); st3="".join(st3B)     
    st4="   "+car3 
        
    return [st3,st3B,st4]


def pstab_imp(n,car1,car3):    
    st1=[]; st1t=""; st3B=""
    for i in range(n+2):
       if i==0:
           st1t="  N iter,"           
           st1.append(st1t)
           
       elif i==1:
           st1t="".join(("           ",car1,","))
           st1.append(st1t)
           
       elif i==2:
           st1t="".join(("           p",str(i-1),"s",","))
           st1.append(st1t)
            
       elif i!=0 or i!=1 or i!=2:
           st1t="".join(("         p",str(i-1),"s",","))
           st1.append(st1t) 
       #disp(st3)           
#       print(i)         
       st3B="".join((st3B,st1[i]))    
       
    st3B=st3B.split(","); st3="".join(st3B)     
    st4="   "+car3 
    
    return [st3,st3B,st4]


def comptab_imp(n,car1,car2,car3):    
    st1=[]; st1t=""; st3B=""
    for i in range(n+2):
       if i==0:
           st1t="  N iter,"           
           st1.append(st1t)
           
       elif i==1:
           st1t="".join(("           ",car1,","))
           st1.append(st1t)
           
       elif i==2:
           st1t="".join(("            ",car2,str(i-1),","))
           st1.append(st1t)
            
       elif i!=0 or i!=1 or i!=2:
           st1t="".join(("          ",car2,str(i-1),","))
           st1.append(st1t) 
       #disp(st3)           
#       print(i)     
       st3B="".join((st3B,st1[i]))
    
    st3B=st3B.split(","); st3="".join(st3B) 
    st4="   "+car3 
        
    return [st3,st3B,st4]

#import numpy as np
#n=4; car1="T"; car2="x"; car3="Tem"
#coet=np.zeros((8,6)); coet[:]=1.0000001
###
#tab=comptab_imp(n,car1,car2,car3)
#st1=tab[0]; st4=tab[2]; #st1A=tab[1]
#print("\n"); print(st1); print(st4); print(coet)
#print("\n")
##print(st1A); 
###
#tab=coactab_imp(n,car1,car3)
#st1=tab[0]; st4=tab[2]
#print("\n"); print(st1); print(st4); print(coet)
##
#tab=pstab_imp(n,car1,car3)
#st1=tab[0]; st4=tab[2]
#print("\n"); print(st1); print(st4); print(coet)
##
#tab=phitab_imp(n,car1,car3)
#st1=tab[0]; st4=tab[2]
#print("\n"); print(st1); print(st4); print(coet)
#
