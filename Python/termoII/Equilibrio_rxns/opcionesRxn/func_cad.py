# -*- coding: utf-8 -*-
"""
Created on Sat Mar 25 10:39:28 2017

@author: RAZZ
"""
import numpy as np

def cad_comp_imp(car,n):
    
    st1=[]; st2=[]; st3=""; st4=""
    
    for i in range(n):
        if n==2:
            if i==0:
                st1t="".join(("\n\t",car,str(i+1),"=%6.5f y "))
                st1.append(st1t)
                
                st2_1=car; st2_12="["; st2_2=str(i); st2_3="], "  
                st2t="".join((st2_1,st2_12,st2_2,st2_3))
                st2.append(st2t)                
                
            elif i==1:
                st1t="".join((car,str(i+1),"=%6.5f\n"))
                st1.append(st1t)                
                
                st2_1=car; st2_12="["; st2_2=str(i); st2_3="]"
                st2t="".join((st2_1,st2_12,st2_2,st2_3))
                st2.append(st2t)
                
        elif n!=2:
            if i!=n-1:
                if i!=n-2:
                    if i==0:
                        st1t="".join(("\n\t",car,str(i+1),"=%6.5f, "))
                        st1.append(st1t)
                        
                        st2_1=car; st2_12="["; st2_2=str(i); st2_3="], "
                        st2t="".join((st2_1,st2_12,st2_2,st2_3))
                        st2.append(st2t)
                    
                    elif i!=0:
                        st1t="".join((car,str(i+1),"=%6.5f, "))
                        st1.append(st1t)
                        
                        st2_1=car; st2_12="["; st2_2=str(i); st2_3="], "
                        st2t="".join((st2_1,st2_12,st2_2,st2_3))
                        st2.append(st2t)
                                        
                elif i==n-2:
                    st1t="".join((car,str(i+1),"=%6.5f y "))
                    st1.append(st1t)
                    
                    st2_1=car; st2_12="["; st2_2=str(i); st2_3="], "
                    st2t="".join((st2_1,st2_12,st2_2,st2_3))
                    st2.append(st2t)
                
                
            elif i==n-1:
                st1t="".join((car,str(i+1),"=%6.5f\n"))
                st1.append(st1t)
                    
                st2_1=car; st2_12="["; st2_2=str(i); st2_3="]"
                st2t="".join((st2_1,st2_12,st2_2,st2_3))
                st2.append(st2t)
       
        st3="".join((st3,st1[i]))
        st4="".join((st4+st2[i]))
    
        
    return [st3,st4]


def com_ing(n,car,sf_aux1,sf_aux2,sf_aux3):
    st2=""
    #disp(n)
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
        #disp(st(i))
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
             
        while len(ctem)!=n or np.all(np.array(ctem)<0):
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
    

def com_ingR(n,car,sf_aux1,sf_aux2,sf_aux3):
    st2=""
    #disp(n)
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
          
        #disp(st(i))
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
                                  
        while len(ctem)!=n or np.all(np.array(ctem)>0):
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
        

def func_def(car,n):
    
    st4=""; st2=[] 
    
    for i in range(n):        
        st2_1=car; st2_2=str(i+1); st2_3="=lf["; st2_4=str(i); st2_5="]; ";
        st2_t="".join((st2_1,st2_2,st2_3,st2_4,st2_5))
        st2.append(st2_t)
                             
        st4="".join((st4,st2[i]))
        
    return st4


def func_cad_impH(car,lv,n):
    st4=""; st2=[]
    #print(n-1)    
    #print(lv)    
    
    for i in range(n):
        #disp(i)
        if i!=n-1:
#            print("para !n-1 %d" % i)
            st2_0=str(lv[i])+"*"; #disp(st2_0)
            st2_1=car; st2_2=str(i+1); st2_3="("; st2_4="t,"; st2_5="".join(("lc[",str(i),"]"));
            st2_6=")+";
            st2_t="".join((st2_0,st2_1,st2_2,st2_3,st2_4,st2_5,st2_6)); #disp(st2(i))
            st2.append(st2_t)                        
            
        elif i==n-1:
 #           print("para n-1 %d" % i); #print(lv[i])
            st2_0=str(lv[i])+"*";
            st2_1=car; st2_2=str(i+1); st2_3="("; st2_4="t,"; st2_5="".join(("lc[",str(i),"]"));
            st2_6=")";           
            #disp(st2_4)
            st2_t="".join((st2_0,st2_1,st2_2,st2_3,st2_4,st2_5,st2_6)); #disp(st2(i))
            st2.append(st2_t)            
            
        st4="".join((st4,st2[i]))
    
    return st4
    

def func_cad_impS(car,lv,n):
    st4=""; st2=[]
    
    for i in range(n):
        #disp(
        if i!=n-1:
            st2_0=str(lv[i])+"*"
            st2_1=car; st2_2=str(i+1); st2_3="("; st2_4="t,"; st2_5="".join(("lc[",str(i),"]"));
            st2_6=")/t+";
            st2t="".join((st2_0,st2_1,st2_2,st2_3,st2_4,st2_5,st2_6)); #disp(st2(i))
            st2.append(st2t)            
            
        elif i==n-1:
            st2_0=str(lv[i])+"*"
            st2_1=car; st2_2=str(i+1); st2_3="("; st2_4="t,"; st2_5="".join(("lc[",str(i),"]"));
            st2_6=")/t";
            #disp(st2_4)
            st2_t="".join((st2_0,st2_1,st2_2,st2_3,st2_4,st2_5,st2_6)); #disp(st2(i))
            st2.append(st2_t)
        
        st4="".join((st4,st2[i]))
        
    return st4

#
#car="R"; numR=2
#(cad1,cad2)=cad_comp_imp(car,numR)
#print(cad1); print(cad2)
#R=[0.5, 0.5]; 
#cR=[1,1];
#
#e_eq=7.34
#print("\n\n\t*****Estos son los resultados*****"); 
#print("\nEl grado de avance de la reacción es %5.3f " % e_eq)
#print("\nCANTIDADES MOLARES")
#
#car="R"; 
#catR_car=cad_comp_imp(car,numR)
#stRcar=catR_car[0]; stRimp="".join(("(",catR_car[1],")"))
#
#stRc="".join(("\n\tLas cantidades molares de equilibrio de los reactivos R son:  ",stRcar))
#print(stRc % eval(stRimp))

