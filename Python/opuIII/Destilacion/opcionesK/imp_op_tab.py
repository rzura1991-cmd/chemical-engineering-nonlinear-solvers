# -*- coding: utf-8 -*-
"""
Created on Fri Mar  3 16:34:17 2017

@author: RAZZ
"""

import os
import numpy as np
import csv


def imp_op_tab(coetf_g2,n,car1,car2,car3,pathDir,imp,nfile,name1):    
    
    #print(imp)
    
    if len(imp)==2:
        op_imp=imp[0]; datn=imp[1]
    else:
        op_imp=imp[0]
        
    #path1=r"C:\Users\RAZZ\Desktop\tesis\version12\Python\opuIII\DestilacionInstantanea_valoresK\opcionesK" 
    path1=os.path.join(pathDir,r"opcionesK")    
    os.chdir(path1)
    from imp_tab import phitab_imp
    from imp_tab import coactab_imp
    from imp_tab import pstab_imp
    from imp_tab import comptab_imp
    
    tab1=comptab_imp(n,car1,car2,car3); tab2=pstab_imp(n,car1,car3);
    tab3=coactab_imp(n,car1,car3); tab4=phitab_imp(n,car1,car3)  
    tab1A=tab1[0]; tab2A=tab2[0]; tab3A=tab3[0]; tab4A=tab4[0]; 
    tab1B=tab1[1]; tab2B=tab2[1]; tab3B=tab3[1]; tab4B=tab4[1]
    tab1C=tab1[2]; tab2C=tab2[2]; tab3C=tab3[2]; tab4C=tab4[2]

    tabB=[tab1B,tab2B,tab3B,tab4B]; tabC=[tab1C,tab2C,tab3C,tab4C]

    #    print(tab1); #print(tab2); print(tab3)
     #   print(tabB)
       
        #print(int(ns))
            
    if op_imp==1:
        print("".join(("\nTablas de cálculo del punto de ",name1)))
        print("".join(("\n",tab1A))); print("".join(("\n",tab1C)))
        print(coetf_g2[0]); 
    
        print("".join(("\n",tab2A))); print("".join(("\n",tab2C)))        
        print(coetf_g2[1]); 

        print("".join(("\n",tab3A))); print("".join(("\n",tab3C)))
        print(coetf_g2[2]); 
    
        print("".join(("\n",tab4A))); print("".join(("\n",tab4C)))
        print(coetf_g2[3]);             
              
    elif op_imp==2:  
        
#        datn=np.zeros(6);
#        datn[0]=date.year; datn[1]=date.month; datn[2]=date.day; datn[3]=date.hour; datn[4]=date.minute; 
#        datn[5]=date.second
#
#        ns=0
#        for i in range(len(datn)-1):
#            ns=datn[i]+ns

        os.chdir(pathDir); #print(pathDir)
        dir3=os.path.abspath("..\Archivos_usuario"); 
        dir4="".join((dir3,r"\tablas",str(datn),nfile))
#        dir4="".join((pathDir,r"\tablas",str(int(ns)),nfile))
        #print(dir4)    
        os.makedirs(dir4)                
        
        cad=["comp","Psat","coet_act","Phi"]
    
        for i in range(4):
            name2="".join(("data",cad[i],(str(datn)),".csv"))
         
            filename = os.path.join(dir4,name2);        
        
            #print(coetf_g2[i])
            with open(filename, 'w', newline='') as f:
                calc_ELV = csv.writer(f)
                calc_ELV.writerow(tabB[i])
             #       print(tabB[i])
                calc_ELV.writerow([tabC[i],"",""])    
#                    print([tabC[i],"",""])
                calc_ELV.writerows(coetf_g2[i])
        
        print("".join(("\nLos archivos del punto de ",name1," se encuentran guardados en: \n\n")))
        print(dir4)    


#coetf_g1=np.zeros((2,6)); coetf_g2=[coetf_g1]*4; 
#coetf_g2[0][:]=1.0000001; coetf_g2[1][:]=1.0000001; coetf_g2[2][:]=1.0000001; coetf_g2[3][:]=1.0000001;
#n=4; car1="T"; car2="x"; 
#pathDir=r"C:\Users\RAZZ\Desktop\tesis\version12\Python\opuIII\DestilacionInstantanea_valoresK" 
##pathDir=r"C:\Users\RAZZ\Desktop"
#op_imp=1; now = datetime.datetime.now(); imp=[op_imp,now]
#nfile=r"\BurbujaT"; name=r"Burbuja T"
#
#imp_op_tab(coetf_g2,n,car1,car2,pathDir,imp,nfile,name) 