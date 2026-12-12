# -*- coding: utf-8 -*-
"""
Created on Fri Mar  3 16:34:17 2017

@author: RAZZ
"""

import os
import numpy as np
import csv


def imp_op_tabN(vri2,pathDir,imp,nfile,name1):
    
     
    if len(imp)==2:
        op_imp=imp[0]; datn=imp[1]
    else:
        op_imp=imp[0]    
    
    #path1=r"C:\Users\RAZZ\Desktop\tesis\version12\Python\opuIII\DestilacionInstantanea_valoresK\opcionesK" 
    
    st3=["iter","raiz","fx","%error"]
    st4=name1
            
    if op_imp==2:  
        
        os.chdir(pathDir); #print(pathDir)
        dir3=os.path.abspath("..\Archivos_usuario"); 
        dir4="".join((dir3,r"\tablas",str(datn),nfile))        
                        
        name2="".join(("data_vri",str(datn),".csv"))
         
        filename = os.path.join(dir4,name2);        
        
        #print(coetf_g2[i])
        with open(filename, 'w', newline='') as f:
            calc_ELV = csv.writer(f)
            calc_ELV.writerow(st3)
            #       print(tabB[i])
            calc_ELV.writerow([st4])    
            #       print([tabC[i],"",""])
            calc_ELV.writerows(vri2)            


#coetf_g1=np.zeros((2,6)); coetf_g2=[coetf_g1]*4; 
#coetf_g2[0][:]=1.0000001; coetf_g2[1][:]=1.0000001; coetf_g2[2][:]=1.0000001; coetf_g2[3][:]=1.0000001;
#n=4; car1="T"; car2="x"; 
#pathDir=r"C:\Users\RAZZ\Desktop\tesis\version12\Python\opuIII\DestilacionInstantanea_valoresK" 
##pathDir=r"C:\Users\RAZZ\Desktop"
#op_imp=1; now = datetime.datetime.now(); imp=[op_imp,now]
#nfile=r"\BurbujaT"; name=r"Burbuja T"
#
#imp_op_tab(coetf_g2,n,car1,car2,pathDir,imp,nfile,name) 