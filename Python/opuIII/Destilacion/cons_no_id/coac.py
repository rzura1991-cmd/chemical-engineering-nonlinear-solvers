# -*- coding: utf-8 -*-
"""
Created on Tue Feb 28 19:25:44 2017

@author: RAZZ
"""
import os
import numpy as np

def coac(opa,prop,Tsis,x,n,pathDir):
    if opa!=0:      
        if opa==1:
            dir1=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir1)          
            from Wcomp import Wcomp
                            
            v=prop[0]; aij=prop[1]; 
            cof=Wcomp(v,aij,Tsis,x,n)
        
        elif opa==2:
            dir2=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir2)  
            from NRTLcomp import NRTLcomp                
        
            alf=prop[0]; bij=prop[1];
            cof=NRTLcomp(alf,bij,Tsis,x,n)       
            
        elif opa==3:            
            dir2=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir2)
            
            if n==2:
                from UNIFAC2 import UNIFAC2
                cof=UNIFAC2(Tsis,x)                
                
            elif n==3:
                from UNIFAC3 import UNIFAC3                
                cof=UNIFAC3(Tsis,x)

            elif n==4:
                from UNIFAC4 import UNIFAC4                
                cof=UNIFAC4(Tsis,x)
            
    return cof

def in_dat_cof(opa,n):                 
    if opa==1:
        print("\nIngrese el vector de los volúmenes molares de los compuestos en la mezcla en el orden indicado.")        
        st2=""; st=[];     
        
        for i in range(n):
            if i!=n-1:
                s2="v"; s3=str(i+1); s6=", "
                st_t="".join((s2,s3,s6))
                st.append(st_t)

            elif i==n-1:
                s2="v"; s3=str(i+1); s6=": "; 
                st_t="".join((s2,s3,s6))
                st.append(st_t)
                #disp(st(i))
            st2="".join((st2,st[i]))           
                                
        while True:
            try:
                v_st=input(st2).split(", ");
                vtem=[float(i) for i in v_st]
                break
            except:
                print("".join(("\nEl vector debe tener ",str(n)," columnas.\n")))                    
                print("\nIngrese el vector de los volúmenes molares de los compuestos en la mezcla en el orden indicado.")
                                
        while len(vtem)!=n:
            print("".join(("\nEl vector debe tener ",str(n)," columnas.\n")))                    
            print("\nIngrese el vector de los volúmenes molares de los compuestos en la mezcla en el orden indicado.")
                
            while True:
                try:
                    v_st=input(st2).split(", ");
                    vtem=[float(i) for i in v_st]
                    break
                except:
                    print("".join(("\nEl vector debe tener ",str(n)," columnas.\n")))                    
                    print("\nIngrese el vector de los volúmenes molares de los compuestos en la mezcla en el orden indicado.")
             
                       
        v=vtem[:]; del st2
                
        print("\nIngrese la matriz de los parámetros de la ecuación de Wilson en el orden indicado") 
            
        st2_t2=""
        for i in range(n):
            st2_t1=""
                
            st=[]
            for j in range(n):
                if j==i:
                    if j!=n-1:
                        st_t="0, "
                        #print(st(j))
                        #disp(j)
                        st.append(st_t)
                    elif j==n-1:
                        st_t="0"
                        #disp(j)                        
                        st.append(st_t)
                            
                elif j!=i:
                    if j!=n-1:                            
                        s2="a"; s3=str(i+1); s5=str(j+1); s6=", "
                        st_t="".join((s2,s3,s5,s6))
                        #print(st(j)) 
                        #disp(j)
                        st.append(st_t)
                
                    elif j==n-1:
                        s2="a"; s3=str(i+1); s5=str(j+1);
                        st_t="".join((s2,s3,s5))
                        #print(st(j)) 
                        #disp(j)
                        st.append(st_t)                        
    
                st2_t1="".join((st2_t1,st[j]))
            
            if i!=n-1:
                st2_t2="".join((st2_t2,st2_t1,"; "))
            
            elif i==n-1:
                st2_t2="".join((st2_t2,st2_t1))
        
        st2=st2_t2.split("; ")        
        
        aij=np.zeros((n,n))
        
        for i in range(n):            
            sf="".join((st2[i]," (incluya el cero en la columna ",str(i+1),"): "))
            
            while True:
                try:
                    aij_tem=input(sf).split(", ");
                    aijtem2=[float(i) for i in aij_tem]                    
                    break
                
                except:
                    print("".join(("\nEl vector debe tener",str(n)," valores, incluyendo al cero")))
            
            while len(aijtem2)!=n or aijtem2[i]!=0:
                while True:
                    try:
                        aij_tem=input(sf).split(", ");
                        aijtem2=[float(i) for i in aij_tem]                    
                        break
                
                    except:
                        print("".join(("\nEl vector debe tener",str(n)," valores, incluyendo al cero")))            
                    
            aij[i,:]=aijtem2                                            
            #disp("Este es aij")
            #disp(aij)
         
        prop=[v,aij]
        #disp(prop)
        #disp(opa)
        del st2; del v; del aij
             
    elif opa==2:
        print("\n")            
        print("\nIngrese el parámetro (n=2) o los parámetros (n>2) alfa\n ") 
        print("\nEl parámetro alfa es el mismo para un juego de 2 componentes\n")
        print("\nAsí que por ejemplo alfa(1,2) es igual a alfa(2,1)\n")
              
        alf=np.zeros((n,n))
        for i in range(n):
            for j in range(n):
                if j>i:
                    print("\nIngrese alfa(%d,%d): " % (i+1,j+1))
                    
                    while True:
                        try:
                            alftem=float(input("?: "))
                            break
                        except:
                            print("\nIngrese una vez el parámetro alfa para un juego de 2 componentes\n")
                            print("\nalfa(%d,%d): " % (i+1,j+1))
                                
                    alf[i][j]=alftem; 
                    alf[j][i]=alf[i][j]
                    #disp("Este es alf")
                    #disp(alf)   
            
        print("\nIngrese la matriz de los parámetros de la ecuación NRTL en el orden indicado")
        
        st2_t2=""
        for i in range(n):
            st2_t1=""
                
            st=[]
            for j in range(n):
                if j==i:
                    if j!=n-1:
                        st_t="0, "
                        #print(st(j))
                        #disp(j)
                        st.append(st_t)
                    elif j==n-1:
                        st_t="0"
                        #disp(j)                        
                        st.append(st_t)
                            
                elif j!=i:
                    if j!=n-1:                            
                        s2="b"; s3=str(i+1); s5=str(j+1); s6=", "
                        st_t="".join((s2,s3,s5,s6))
                        #print(st(j)) 
                        #disp(j)
                        st.append(st_t)
                
                    elif j==n-1:
                        s2="b"; s3=str(i+1); s5=str(j+1);
                        st_t="".join((s2,s3,s5))
                        #print(st(j)) 
                        #disp(j)
                        st.append(st_t)                        
    
                st2_t1="".join((st2_t1,st[j]))
            
            if i!=n-1:
                st2_t2="".join((st2_t2,st2_t1,"; "))
            
            elif i==n-1:
                st2_t2="".join((st2_t2,st2_t1))
        
        st2=st2_t2.split("; ")        
                
        bij=np.zeros((n,n))
        
        for i in range(n):
            print("\n")
            sf="".join((st2[i]," (incluya el cero en la columna ",str(i+1),"): "))
            
            while True:
                try:
                    bij_tem=input(sf).split(", ");
                    bijtem2=[float(i) for i in bij_tem]          
                    break
                
                except:
                    print("".join(("\nEl vector debe tener",str(n)," valores, incluyendo al cero")))
            
            while len(bijtem2)!=n or bijtem2[i]!=0:
                while True:
                    try:
                        bij_tem=input(sf).split(", ");
                        bijtem2=[float(i) for i in bij_tem] 
                        break
                
                    except:
                        print("".join(("\nEl vector debe tener",str(n)," valores, incluyendo al cero")))            
                    
            bij[i,:]=bijtem2                                            
            #disp("Este es aij")
            #disp(aij)
         
        prop=[alf,bij]
        #disp(prop)
        #disp(opa)        
        del st2; del alf; del bij;
    
    return prop

#opa=1; n=2
#catg2=in_dat_cof(opa,n)
#print(catg2)