function K=defK(datc,T,P,v,mol_ini,pathDir)
        
    n=length(v)        
    
    printf("\n¿Cuenta con el valor de la constante de equilibrio?")
    printf("\n1. Si")
    printf("\n2. No")
    op_vK=input("?: ","string"); 
    op_vK=evstr(op_vK); s1=size(op_vK); vs1=s1(1,2);

    while type(op_vK)~=1 | vs1~=1 | op_vK~=[1,2]
        printf("\nDebe ingresar 1 o 2")
        printf("\n1. Si")
        printf("\n2. No")
        op_vK=input("?: ","string"); 
        op_vK=evstr(op_vK); s1=size(op_vK); vs1=s1(1,2);
    end
    clear vs1; clear s1
    
    if op_vK==1 then
        printf("\nIngrese el valor de la constante de equilibrio")
        K=input("?: ","string"); 
        K=evstr(K); s1=size(K); vs1=s1(1,2);

        while type(K)~=1 | vs1~=1 | K<0
            printf("\nLa constante de equilibrio debe ser positiva")   
            K=input("?: ","string"); 
            K=evstr(K); s1=size(K); vs1=s1(1,2);

        end
        clear vs1; clear s1
        
    elseif op_vK==2
        
        printf("\n¿Puede suponerse que el cambio de entalpía ∆H° es independiente de T (K se calculara") 
        printf("\n con la ayuda de una K0 a una temperatura T0)?")
        printf("\n1. Si")
        printf("\n2. No")
        op_Kri=input("?: ","string"); 
        op_Kri=evstr(op_Kri); s1=size(op_Kri); vs1=s1(1,2);
        
        while type(op_Kri)~=1 | vs1~=1 | op_Kri~=[1,2]
            printf("\nDebe ingresar 1 o 2")
            printf("1. Si\n")
            printf("2. No\n")
            op_Kri=input("?: ","string"); 
            op_Kri=evstr(op_Kri); s1=size(op_Kri); vs1=s1(1,2);
        end
        clear vs1; clear s1
        
        
        if op_Kri==1 then   
                        
            printf("\nIngrese el valor de la constante de equilibrio K0")
            K0=input("?: ","string"); 
            K0=evstr(K0); s1=size(K0); vs1=s1(1,2);

            while type(K0)~=1 | vs1~=1 | K0<0
                printf("\nLa constante de equilibrio debe ser positiva")   
                K0=input("?: ","string"); 
                K0=evstr(K0); s1=size(K0); vs1=s1(1,2);

            end
            clear vs1; clear s1
            
            printf("\nIngrese el valor de la temperatura T0 en K")
            T0=input("?: ","string"); 
            T0=evstr(T0); s1=size(T0); vs1=s1(1,2);

            while type(T0)~=1 | vs1~=1 | T0<0
                printf("\nLa temperatura debe ser positiva")   
                T0=input("?: ","string"); 
                T0=evstr(T0); s1=size(T0); vs1=s1(1,2);
    
            end
            clear vs1; clear s1
                
            printf("\nIngrese el cambio de entalpía ∆H° en J/mol")
            delHrxn=input("?: ","string"); 
            delHrxn=evstr(delHrxn); s1=size(delHrxn); vs1=s1(1,2);

            while type(delHrxn)~=1 | vs1~=1
                printf("\nEl cambio de entalpía ∆H° es un número no un vector") 
                delHrxn=input("?: ","string"); 
                delHrxn=evstr(delHrxn); s1=size(delHrxn); vs1=s1(1,2);
    
            end
            clear vs1; clear s1
                
            Rcons=8.314
            K=K0*exp(-(delHrxn/Rcons)*(1/T-1/T0))
            
        elseif op_Kri==2
           ring=pathDir+"opcionesRxn\ccp_ing.sci"; exec(ring,-1)
           rcK=pathDir+"cal_HSK\CalcDH_DS.sci"; exec(rcK,-1)
            
           printf("\nIngrese el valor de la temperatura T0 en K (por lo general es de 298.15 K)")
           T0=input("?: ","string"); 
           T0=evstr(T0); s1=size(T0); vs1=s1(1,2);

            while type(T0)~=1 | vs1~=1 | T0<0
                printf("\nLa temperatura T0 debe ser positiva")   
                T0=input("?: ","string"); 
                T0=evstr(T0); s1=size(T0); vs1=s1(1,2);
    
           end
           clear vs1; clear s1
            
           printf("\nIngrese el cambio de entalpía ∆H°ref a la temperatura T0 = %4.2f K en J/mol",T0)
           delHrxn0=input("?: ","string"); 
           delHrxn0=evstr(delHrxn0); s1=size(delHrxn0); vs1=s1(1,2);

           while type(delHrxn0)~=1 | vs1~=1
               printf("\nEl cambio de entalpía ∆H°ref es un número no un vector") 
               delHrxn0=input("?: ","string"); 
               delHrxn0=evstr(delHrxn0); s1=size(delHrxn0); vs1=s1(1,2);
    
           end
           clear vs1; clear s1
                
           printf("\nIngrese el cambio de energía de Gibbs ∆G°ref a la temperatura T0 = %4.2f K en J/mol",T0)
           delGrxn0=input("?: ","string"); 
           delGrxn0=evstr(delGrxn0); s1=size(delGrxn0); vs1=s1(1,2);

           while type(delGrxn0)~=1 | vs1~=1
              printf("\nEl cambio de entalpía ∆G°ref es un número no un vector") 
              delGrxn0=input("?: ","string"); 
              delGrxn0=evstr(delGrxn0); s1=size(delGrxn0); vs1=s1(1,2);
    
           end
           clear vs1; clear s1
           
           Rcons=8.314; numR=datc(1); numP=datc(2); numI=datc(3)
           numP2=numR+numP; numI2=numP2+numI
           
           catalog=list()
           for i=1:n
               if i<=numR
                   st1="R"+string(i)
               elseif i>numR & i<=numP2
                   st1="P"+string(i-numR)
               end
               
               if numI~=0
                   if i>numP2
                      st1="I"+string(i-numP2)
                   end
               end
               printf("\nCONSTANTES PARA EL CÁLCULO DE LA PRESIÓN DE VAPOR DEL COMPUESTO %s\n",st1)   
               catalog(i)=ccp_ing(pathDir,st1,Rcons)
           end  
           
           lc=list(); lf=list(); 
           for i=1:n
               compt=catalog(i); valc=compt(1); valf=compt(2);
               
               if length(compt)==3
                   valc=list(valc,Rcons)
               end
               //disp(compt); disp(valc); disp(valf_H); disp(valf_S)
               lc(i)=valc; lf(i)=valf;
           end
           
           lf_cpH=list(lf,lc,v); lf_cpS=list(lf,lc,v); 
//           disp("linea 152 defK")
//           disp(lf_cpH); disp(lf_cpS)
           itemRom=10
           
           K=cK(n,T,T0,lf_cpH,lf_cpS,pathDir,itemRom,delHrxn0,delGrxn0);// disp(K)
        end //fin op_Kri

    end //fin op_vK
    
endfunction

datc=[2,2,0]
K=defK(datc,T,P,v,mol_ini,pathDir)
