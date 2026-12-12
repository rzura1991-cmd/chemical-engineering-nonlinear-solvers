# -*- coding: utf-8 -*-
"""
Created on Sun Feb 26 17:56:07 2017

@author: RAZZ
"""
import numpy as np

def propB_ing(n,car,sf_aux1,sf_aux2):

    st=[]; st2="";
    for i in range(n) :           
        if i!=n-1:
            s2=car; s3=str(i+1); s6=", ";
            st_t="".join((s2,s3,s6))
            st.append(st_t)

        elif i==n-1:
            s2=car; s3=str(i+1); s6=": "; 
            st_t="".join((s2,s3,s6))
            st.append(st_t)            
            
        #print(st(i))
        st2="".join((st2,st[i]))
                  
    #print(aijtem)
                              
    while True:
        try:
            prop_st=input(st2).split(", ");
            proptem=[float(i) for i in prop_st]
            break
        except ValueError:
            print(sf_aux1);
            print(sf_aux2);
              
    while len(proptem)!=n:
        print(sf_aux1);
        print(sf_aux2);        
                 
        while True:
            try: 
                prop_st=input(st2).split(", ");
                proptem=[float(i) for i in prop_st]
                break
            except ValueError:
                print(sf_aux1);
                print(sf_aux2);
    
    proptem=np.array(proptem)
    return proptem

def B_tab(n,opi,opB):
    
    if opB==1:
        print("\n\nEl cálculo de los coeficientes de fugacidad requiere introducir las siguientes propiedades:")
        print("\nfactor acéntrico ω, temperatura crítica tc, volumen crítico vc, factor de compresibilidad zc,")
        print("\npresión crítica pc: ")   
      
        cadA="\nIntroduzca el vector con "
        cadC=" de los compuestos en el orden indicado"
        
        cadB_1=[]
        cadB_11="los factores acéntricos ω"; cadB_1.append(cadB_11)
        cadB_12="las temperaturas críticas tc en K"; cadB_1.append(cadB_12)
        cadB_13="los volúmenes críticos vc en cm^3/mol"; cadB_1.append(cadB_13)
        cadB_14="los factores de compresibilidad críticos zc"; cadB_1.append(cadB_14)
        cadB_15="las presiones críticas pc en Kpa"; cadB_1.append(cadB_15)
        
        cadB_2=["los ω","las tc en K","los vc en cm^3/mol","los zc","las pc en Kpa"]
        car=["w","tc","vc","zc","pc"]                
            
        sf_aux2="".join(("\nEl vector debe tener ",str(n)," columnas.\n"))
            
        sf_aux1=[]; sf_aux3=[]; prB=[0]*n
        for i in range(5):
            sf_aux_1t="".join((cadA,cadB_1[i],cadC))
            sf_aux1.append(sf_aux_1t)
            
            sf_aux_3t="".join((cadA,cadB_2[i],cadC))
            sf_aux3.append(sf_aux_3t)
            #print("linea 36, func B_tab sf_aux1, sf_aux3")
            
            print("\n")
            print(sf_aux1[i])
            
            if i==0:
                prB=propB_ing(n,car[i],sf_aux2,sf_aux3[i]);
            elif i>0:
                prBt=propB_ing(n,car[i],sf_aux2,sf_aux3[i]);
                prB=np.vstack((prB,prBt))
        B=prB[:]
        #print(B) 
        
    elif opB==2:
        if opi==1:
            st2=""
            
            st=[]
            for i in range(n):
                if i!=n-1:
                    s2="B"; s3=str(i); s6=", "
                    st_t="".join((s2,s3,s3,s6))
                    st.append(st_t)

                elif i==n-1:
                    s2="B"; s3=str(i); s6=": "; 
                    st_t="".join((s2,s3,s3,s6))
                    st.append(st_t)
                  
                #print(st(i))
                st2="".join((st2,st[i]))  
            
           
            print("\nIngrese el vector de los coeficientes del virial  en el orden indicado.")            
                                
            while True:
                try:
                    B_st=input(st2).split(", ");
                    Btem=[float(i) for i in B_st]
                    break
                except ValueError:
                    print("".join(("\nEl vector debe tener ",str(n)," columnas.\n")))
                    print("\nIngrese el vector de los coeficientes del virial en el orden indicado")
              
            while len(Btem)!=n:
                print("".join(("\nEl vector debe tener ",str(n)," columnas.\n"))) 
                print("\nIngrese el vector de los coeficientes del virial en el orden indicado")
                 
                while True:
                    try: 
                        B_st=input(st2).split(", ");
                        Btem=[float(i) for i in B_st]
                        break
                    except ValueError:
                        print("".join(("\nEl vector debe tener ",str(n)," columnas.\n")))
                        print("\nIngrese el vector de los coeficientes del virial en el orden indicado")
                               
            B=Btem[:]; del Btem
            #print(B)  
                 
        elif opi==2:
            print("\nIngrese los coeficientes del virial ") 
            print("\nEl coeficiente del virial es el mismo para un juego de 2 componentes\n")
            print("\nAsí que por ejemplo B(1,2) es igual a B(2,1)\n")
            B=np.zeros((n,n))
                
            for i in range(n):
                for j in range(n):
                    if j>=i:
                        print("\nIngrese B(%d,%d): " % (i+1,j+1))
                        
                        while True:                     
                            try:
                                Btem=float(input("?: "));
                                break
                            except ValueError:
                                print("\nIngrese una vez el coeficiente del virial\n")                                 
                                                                                                
                        B[i][j]=Btem; 
                        B[j][i]=B[i][j]
            del Btem
            
    return B

                    
def com_ing(n,car,sf_aux1,sf_aux2,sf_aux3):
    st2=""
    #print(n)
    st=[]
    for i in range(n):
        if i!=n-1:
            s2=car; s3=str(i+1); s6=", "
            st_t="".join((s2,s3,s6))
            st.append(st_t)
            
        elif i==n-1:
            s2=car; s3=str(i+1); s6=": "; 
            st_t="".join((s2,s3,s6))
            st.append(st_t)
          
        #print(st(i))
        st2="".join((st2,st[i]))
            
    print(sf_aux1)
    
    while True:
        try:
            c_st=input(st2).split(", ");
            ctem=[float(i) for i in c_st]
            break
        except ValueError:
            print(sf_aux2)
            print(sf_aux3);
            print(sf_aux1)
             
        while len(ctem)!=n or sum(ctem)!=1:
            print(sf_aux2)
            print(sf_aux3);
            print(sf_aux1)
                 
            while True:
                try: 
                    c_st=input(st2).split(", ");
                    ctem=[float(i) for i in c_st]
                    break
                except ValueError:
                    print(sf_aux2)
                    print(sf_aux3);
                    print(sf_aux1)
          
    c=ctem[:];    
    return c


import os

def opcK(op_gid,op_p,n,pathDir,p,t,z,imp,param_sr):
    dir1=os.path.join(pathDir,r"cons_no_id"); os.chdir(dir1)          
    from coac import in_dat_cof    
    
    dir2=os.path.join(pathDir,r"tsat_cal"); os.chdir(dir2)  
    from cpre_ing import cpre_ing            

    catalog=[];
    for i in range(n):
        print("\n")
        print("\nCONSTANTES PARA EL CÁLCULO DE LA PRESIÓN DE VAPOR DEL COMPUESTO %d\n" % (i+1))
        st1=str(i+1)
        catalog.append(cpre_ing(pathDir,p,t,st1))
    
    #print(catalog)
    #print("linea 22 opcK, catalog")
    #print(catalog)
    
    print("\n")
    if op_gid!=0:
        while True:
            try:
                print("\nElija un método para el cálculo de los coeficientes de actividad\n")
                print("1. Ecuación de Wilson\n")
                print("2. Ecuación NRTL\n")
                print("3. Ecuación UNIFAC\n")
                opa=int(input("? "))
                break
            except:
                print("\nDebe ingresar 1, 2 o 3 \n")
                
        while (np.all(opa!=np.array([1,2,3]))):
            print("\nElija un método para el cálculo de los coeficientes de actividad\n")
            print("1. Ecuación de Wilson\n")
            print("2. Ecuación NRTL\n")     
            print("3. Ecuación UNIFAC\n")
           
            while True:   
                try:        
                    opa=int(input("?: ")); 
                    break
                except ValueError:
                    print("\nDebe ingresar 1, 2 o 3")          
        
        if opa!=3:
            prop=in_dat_cof(opa,n);
        elif opa==3:
            if n==2:
                print("\nSolo se tiene disponible al sistema 1-propanol(1)/agua(2) para la ecuación UNIFAC")
                print("(Introducción a la termodinámica en Ingeniería Química, problema 12.16-12.19)")                
                
            elif n==3:
                print("\nSolo se tiene disponible al sistema acetona(1)/metanol(2)/agua(3) para la ecuación UNIFAC")
                print("(Introducción a la termodinámica en Ingeniería Química, pág 12.20-12.23)")    
                
            elif n==4:
                print("\nSolo se tiene disponible al sistema hexano(1)/etanol(2)/MCP(3)/benceno(4) para la ecuación UNIFAC")
                print("(Introducción a la termodinámica en Ingeniería Química, pág 554)")      
            
            prop=0
            
    else:
        opa=0; prop=0                   
          
    
    x=z[:]; y=z[:];
    if op_p==1:
        dir1p=os.path.join(pathDir,r"pres_cal\BurbujaP"); os.chdir(dir1p)          
        from BurbP import yBurbp
            
        dir2p=os.path.join(pathDir,r"pres_cal\RocioP"); os.chdir(dir2p)    
        from RoP import xRop        
                       
        if op_gid==0:                                    
            opa=0; prop=0
            
            #print("linea 64 opck, x, t, catalog, opa, prop, op_gid, pathDir, n")
            #print(x); print(t); print(catalog); print(opa); print(prop); print(op_gid);
            #print(pathDir); print(n)
            param=None
            cat1=yBurbp(x,t,catalog,opa,prop,op_gid,pathDir,n,imp,param)  
            cat2=xRop(y,t,catalog,opa,prop,op_gid,pathDir,n,imp,param)      

            catalog2=[cat1,cat2,catalog,opa,prop];
            
        elif op_gid==1:
            param=None
            #print("opa"); print(opa); print("prop"); print(prop)
            cat1=yBurbp(x,t,catalog,opa,prop,op_gid,pathDir,n,imp,param)  
            cat2=xRop(y,t,catalog,opa,prop,op_gid,pathDir,n,imp,param) 
            
            catalog2=[cat1,cat2,catalog,opa,prop];
                       
        elif op_gid==2:
            opi=param_sr[0]; opB=param_sr[1]
            B=B_tab(n,opi,opB); param=[B,opi,opB]

            cat1=yBurbp(x,t,catalog,opa,prop,op_gid,pathDir,n,imp,param)             
            cat2=xRop(y,t,catalog,opa,prop,op_gid,pathDir,n,imp,param) 
            
            catalog2=[cat1,cat2,catalog,opa,prop] 
                  
    elif op_p==2:
        dir1t=os.path.join(pathDir,r"temp_cal\BurbujaT"); os.chdir(dir1t)   
        from BurbT import yBurbt
            
        dir2t=os.path.join(pathDir,r"temp_cal\RocioT"); os.chdir(dir2t)    
        from RoT import xRot       
        
        x=z[:]; y=z[:];

        if op_gid==0:
            opa=0; prop=0
            param=None
            cat1=yBurbt(x,p,catalog,opa,prop,op_gid,pathDir,n,imp,param) 
            cat2=xRot(y,p,catalog,opa,prop,op_gid,pathDir,n,imp,param)      
                        
            catalog2=[cat1,cat2,catalog,opa,prop]
                
        elif op_gid==1:
            param=None            
            cat1=yBurbt(x,p,catalog,opa,prop,op_gid,pathDir,n,imp,param)   
            cat2=xRot(y,p,catalog,opa,prop,op_gid,pathDir,n,imp,param) 
            
            catalog2=[cat1,cat2,catalog,opa,prop];            
            
        elif op_gid==2:            
            opi=param_sr[0]; opB=param_sr[1]
            B=B_tab(n,opi,opB); param=[B,opi,opB]            
                
            cat1=yBurbt(x,p,catalog,opa,prop,op_gid,pathDir,n,imp,param)             
            cat2=xRot(y,p,catalog,opa,prop,op_gid,pathDir,n,imp,param)              
                
            catalog2=[cat1,cat2,catalog,opa,prop,B]
    
#    print("\n\n Linea 334 opcK")
#    print(catalog2)
#    print("\n\n")
#                         
    return catalog2

#n=3 #sistema acetona(1) / metanol(2) / agua(3)
#r_prin1 = os.path.abspath("..\..\DestilacionInstantanea_valoresK") #el directorio de trabajo debe ser opuIII
#print(r_prin1)

#op_gid=1 #ley de reoult modificada
#op_gid=2 #solucion ideal o real en la fase gaseosa

#op_p=1
#
#p=93.1145; t=65; z=[0.3, 0.4, 0.3]
#param=None
#cat=opcK(op_gid,op_p,n,r_prin1,p,t,z,param)
#print("\n")
#print(cat)