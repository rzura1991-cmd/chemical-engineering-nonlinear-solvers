# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:56:53 2017

@author: RAZZ
"""

#entrada de datos

#pathname = get_absolute_file_path('op2cB.sci'); cd(pathname)

def opdK(op_gid,op_p,ct):
    
    lbur=ct[0]; lroc=ct[1]; 
   
    if op_gid==0:
        if op_p==1:   
             pbur=lbur[1]; proc=lroc[1]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio    
             vp=[pbur,proc] 
             cat_mayor=ct[2]
             lpK=[vp,cat_mayor]
            
        elif op_p==2:
            
            tbur=lbur[2]; troc=lroc[2]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio
            vt=[tbur,troc]
            cat_mayor=ct[2]
            lpK=[vt,cat_mayor]        
    
    elif op_gid==1:
                  
        if op_p==1:            
             pbur=lbur[1]; proc=lroc[1]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio             
             vp=[pbur,proc]
             cat_mayor=ct[2]
                
             cofbur=lbur[5]; cofroc=lroc[5]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio
             vcof=[cofbur,cofroc]
             
             lopa_cact=ct[3]; lprop_cact=ct[4]; #print(lprop_cact)
             lpar_cact=[lopa_cact,lprop_cact]; #print(lpar_cact)
             
             lpK=[vp,cat_mayor,lpar_cact,vcof]
            
        elif op_p==2:
            
            tbur=lbur[2]; troc=lroc[2]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica          
            #disp("tbur"); disp(tbur)
            #disp("troc"); disp(troc)
            
             #a la sublista del punto de burbuja o de rocio
            vt=[tbur,troc]
            
            cat_mayor=ct[2]
            
            cofbur=lbur[5]; cofroc=lroc[5]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio
            vcof=[cofbur,cofroc]
            
            lopa_cact=ct[3]; lprop_cact=ct[4]
            lpar_cact=[lopa_cact,lprop_cact]
             
            lpK=[vt,cat_mayor,lpar_cact,vcof]        
        
    elif op_gid==2:
        if op_p==1:                                     
             pbur=lbur[1]; proc=lroc[1]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio
             vp=[pbur,proc]
             
             cat_mayor=ct[2]
                       
             cofbur=lbur[5]; cofroc=lroc[5]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio
             vcof=[cofbur,cofroc]
             
             lopa_cact=ct[3]; lprop_cact=ct[4]
             lpar_cact=[lopa_cact,lprop_cact]
             
             phibur=lbur[6]; phiroc=lroc[6]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio
             vphi=[phibur,phiroc]
                          
             lpar_phi=ct[5]; #disp(phibur); disp(phiroc)
             
             lpK=[vp,cat_mayor,lpar_cact,vcof,lpar_phi,vphi]
                         
        elif op_p==2:
            
            tbur=lbur[2]; troc=lroc[2];
            vt=[tbur,troc]
            
            cat_mayor=ct[2]
            
            cofbur=lbur[5]; cofroc=lroc[5];
            vcof=[cofbur,cofroc] 
            
            lopa_cact=ct[3]; lprop_cact=ct[4]
            lpar_cact=[lopa_cact,lprop_cact]
             
            phibur=lbur[6]; phiroc=lroc[6]; #el primer valor de la lista lbur y lro es una cadena de texto que identifica
             #a la sublista del punto de burbuja o de rocio
            vphi=[phibur,phiroc]
                          
            lpar_phi=ct[5]
             
            lpK=[vt,cat_mayor,lpar_cact,vcof,lpar_phi,vphi]        
    
#    print("\n\n Linea113 opdK")    
#    print(lpK)
#    print("\n\n")
    return lpK
    

#import numpy as np
#op_gid=1; op_p=1
##vp=[117.09844844514632, 69.130523078926672];
##cat_mayor=[[93.1145, 65.0, [4], [14.3145, 2756.22, 228.06], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK'], [93.1145, 65.0, [4], [16.5785, 3638.27, 239.5], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK'], [93.1145, 65.0, [4], [16.3872, 3885.7, 230.17], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK']]
##lpar_act=[1, [[74.05, 40.73, 18.07], np.array([[    0.  ,  -161.88,   291.27], [  583.11,     0.  ,   107.38], [ 1448.01,   469.55,     0.  ]])]]
##vcof=[np.array([ 1.51708296,  1.04809135,  1.64799018]), np.array([ 4.31832246,  1.42159714,  1.06627366])]
#
#cat1=['burbuja', 117.09844844514632, 338.15, [0.3, 0.4, 0.3], np.array([ 0.52694094,  0.36707957,  0.10597949]), np.array([ 1.51708296,  1.04809135,  1.64799018]), np.array([ 1.0000001,  1.0000001,  1.0000001])]
#cat2=['rocio', 69.130523078926672, 338.15, np.array([ 0.03542366,  0.18971451,  0.77486183]), [0.3, 0.4, 0.3], np.array([ 4.31832246,  1.42159714,  1.06627366]), np.array([ 1.0000001,  1.0000001,  1.0000001])]
#
#catalog1=[[93.1145, 65.0, [4], [14.3145, 2756.22, 228.06], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK'], [93.1145, 65.0, [4], [16.5785, 3638.27, 239.5], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK'], [93.1145, 65.0, [4], [16.3872, 3885.7, 230.17], 'C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Python\\opuIII\\DestilacionInstantanea_valoresK']]
#opa=1
#prop=[[74.05, 40.73, 18.07], np.array([[    0.  ,  -161.88,   291.27], [  583.11,     0.  ,   107.38], [ 1448.01,   469.55,     0.  ]])]
#ct=[cat1,cat2,catalog1,opa,prop]
##
#catalog2=opdK(op_gid,op_p,ct)
#print("\n")
#print(catalog2)