funcprot(0)

function [st3,st4]=cad_comp_imp(car,n)    
    st3=""
    st4=""
    for i=1:n
        if n==2
            if i==1
                st1(i)="\n\t"+car+string(i)+"=%f y "
                st2_1=car+"("; st2_2=string(i); st2_3="), "
                st2(i)=st2_1+st2_2+st2_3           
            
             elseif i==2
                st1(i)=car+string(i)+"=%f\n"
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3 
             end
         
        elseif n~=2
            if i~=n
                if i~=n-1
                    if i==1
                        st1(i)="\n\t"+car+string(i)+"=%f, "
                        //printf(st(j))
                        //disp(j)
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3   
                    elseif i~=1    
                        st1(i)=car+string(i)+"=%f, "
                        //printf(st(j))
                        //disp(j)
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3
                    end
    
                elseif i==n-1
                    st1(i)=car+string(i)+"=%f y "
                    st2_1=car+"("; st2_2=string(i); st2_3="), "
                    st2(i)=st2_1+st2_2+st2_3
                end
     
            elseif i==n                
                st1(i)=car+string(i)+"=%f\n"
                //disp(j)
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3
                //disp(st2_2)
                //disp(st2(i))
            end         
        end
        st3=st3+st1(i)    
        st4=st4+st2(i)
        //disp(st3)
    end
endfunction

function prop=propB_ing(n,car,sf_aux1,sf_aux2)

    st2=""
    for i=1:n      
         
        if i~=n
            s2=car; s3=string(i); s6=", "
            st(i)=s2+s3+s6

        elseif i==n
            s2=car; s3=string(i); s6=": "; 
            st(i)=s2+s3+s6
        end  
        //disp(st(i))
        st2=st2+st(i)               
    end          
    
    prop_st=input(st2,"string");
    proptem=evstr(strsplit(prop_st,", ")); proptem2=proptem'; s1=size(proptem2); vs1=s1(1,2)
    //disp(aijtem)
                
    cdc=(type(proptem2)~=1 | vs1~=n)
     
    while cdc               
       printf(sf_aux1);
       printf(sf_aux2);
      
       prop_st=input(st2,"string");
       proptem=evstr(strsplit(prop_st,", ")); proptem2=proptem'; s1=size(proptem2); vs1=s1(1,2)
       
       cdc=(type(proptem2)~=1 | vs1~=n) 
    end
    clear vs1; clear s1; clear st2, clear sf_aux
           
    prop=zeros(1,n)
    prop(:)=proptem2(:); clear xtem2
    //disp(prop)  
endfunction


function B=B_tab(n,opi,opB)
    
    if opB==1 then 
        printf("\n\nEl cálculo de los coeficientes de fugacidad requiere introducir las siguientes propiedades:")
        printf("\nfactor acéntrico ω, temperatura crítica tc, volumen crítico vc, factor de compresibilidad zc,")
        printf("\npresión crítica pc: ")   
      
        cadA="\nIntroduzca el vector con "
        cadC=" de los compuestos en el orden indicado"
         
        cadB_1(1)="los factores acéntricos ω"
        cadB_1(2)="las temperaturas críticas tc"
        cadB_1(3)="los volúmenes críticos vc"
        cadB_1(4)="los factores de compresibilidad críticos zc"
        cadB_1(5)="las presiones críticas pc"
        
        cadB_2=["los ω","los tc","los vc","los zc","las pc"]
        car=["w","tc","vc","zc","pc"]                
            
        sf_aux2="\nEl vector debe tener "+string(n)+" columnas.\n"  
            
        for i=1:5
            sf_aux1(i)=cadA+cadB_1(i)+cadC   
            sf_aux3(i)=cadA+cadB_2(i)+cadC
            //disp("linea 36, func B_tab sf_aux1, sf_aux3")
            
            printf("\n")
            printf(sf_aux1(i))
            prB(i,:)=propB_ing(n,car(i),sf_aux2,sf_aux3(i));
        end
        B=prB(:,:)
        //disp(B) 
        
    elseif opB==2
        if opi==1
            st2=""
        
            for i=1:n  
                if i~=n
                    s2="B"; s3=string(i); s6=", "
                    st(i)=s2+s3+s3+s6

                elseif i==n
                    s2="B"; s3=string(i); s6=": "; 
                    st(i)=s2+s3+s3+s6
                end  
                //disp(st(i))
                st2=st2+st(i)  
            end
           
            printf("\nIngrese el vector de los coeficientes del virial  en el orden indicado.")
            
            B_st=input(st2,"string");
            Btem=evstr(strsplit(B_st,", ")); Btem2=Btem'; s1=size(Btem2); vs1=s1(1,2)
            
            //disp(Btem); disp(Btem2); disp(s1); disp(s1)
            
            cdc=(type(Btem2)~=1 | vs1~=n)  
            
            while cdc
                sf_aux="\nEl vector debe tener "+string(n)+" columnas.\n"
                printf(sf_aux);
                printf("\nIngrese el vector de los coeficientes del virial en el orden indicado")
                 
                B_st=input(st2,"string");
                Btem=evstr(strsplit(B_st,", ")); Btem2=Btem'; s1=size(Btem2); vs1=s1(1,2)
         
                cdc=(type(Btem2)~=1 | vs1~=n) 
            end
            clear vs1; clear s1; clear st2, clear sf_aux
           
           B=zeros(1,n)
           B(:)=Btem2(:); clear xtem2
           //disp(B)  
                 
        elseif opi==2
            printf("\nIngrese los coeficientes del virial ") 
            printf("\nEl coeficiente del virial es el mismo para un juego de 2 componentes\n")
            printf("\nAsí que por ejemplo B(1,2) es igual a B(2,1)\n")
            B=zeros(n,n)
                
            for i=1:n
                for j=i:n
                    if j>=i
                        printf("\nIngrese B(%d,%d): ",i,j)
                        B_st=input("?: ","string");
                        Btem=evstr(B_st); s1=size(Btem); vs1=s1(1,2)
                
                        cdc=(type(Btem)~=1 | vs1~=1)
        
                        while cdc
                            printf("\nIngrese una vez el coeficiente del virial\n") 
                            printf("\nB(%d,%d): ",i,j)  
                            B_st=input("?: ","string");
                            Btem=evstr(B_st); s1=size(Btem); vs1=s1(1,2)
                
                            cdc=(type(Btem)~=1 | vs1~=1)
                        end
                        clear vs1; clear s1; 
                        B(i,j)=Btem; 
                        B(j,i)=B(i,j)
                     end
                 end   
             end
             //disp(B)    
         end 
    end
endfunction

function c=com_ing(n,car,sf_aux1,sf_aux2,sf_aux3)
    st2=""
    //disp(n)
    for i=1:n   
        if i~=n
            s2=car; s3=string(i); s6=", "
            st(i)=s2+s3+s6

        elseif i==n
            s2=car; s3=string(i); s6=": "; 
            st(i)=s2+s3+s6
        end  
        //disp(st(i))
        st2=st2+st(i)               
    end    
    
    printf(sf_aux1)
    
    c_st=input(st2,"string");
    ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
    //disp(aijtem)
    cdc=(type(ctem2)~=1 | vs1~=n | sum(ctem2)~=1)
                      
    while cdc
        printf(sf_aux2)
        printf(sf_aux3);
        printf(sf_aux1)
        
        c_st=input(st2,"string");
        ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
                 
        cdc=(type(ctem2)~=1 | vs1~=n | sum(ctem2)~=1)
    end
    clear vs1; clear s1; clear st2, clear sf_aux
       
    c=zeros(1,n)
    c(:)=ctem2(:);
endfunction


function catalog2=opcK(op_gid,op_p,n,pathDir,p,t,z,imp,varargin)
        
    //disp(pathDir)
    l1=pathDir+"cons_no_id\coac.sci"; exec(l1,-1)
    //disp(l1); 
    
    dir2=pathDir+"tsat_cal"; chdir(dir2)
    dir2_1=fullpath('cpre_ing.sce'); exec(dir2_1,-1)    
       
    catalog=list()    
    for i=1:n
        printf("\nCONSTANTES PARA EL CÁLCULO DE LA PRESIÓN DE VAPOR DEL COMPUESTO %d\n",i)
        st1=string(i)
        catalog(i)=cpre_ing(pathDir,p,t,st1)
    end  
    //disp("linea 22 opcK, catalog")
    //disp(catalog)
    
    if op_gid~=0 then
        printf("\nElija un método para el cálculo de los coeficientes de actividad\n")
        printf("1. Ecuación de Wilson\n")
        printf("2. Ecuación NRTL\n")
        printf("3. Ecuación UNIFAC\n")
        opa=input("?: "); s1=size(opa); vs1=s1(1,2)

        while type(opa)~=1 | vs1~=1 | opa~=[1,2,3]
            printf("\nDebe ingresar 1, 2 o 3\n")
            printf("Elija un método para el cálculo de los coeficientes de actividad\n")
            printf("1. Ecuación de Wilson\n")
            printf("2. Ecuación NRTL\n")
            printf("3. Ecuación UNIFAC\n")
            opa=input("?: "); s1=size(opa); vs1=s1(1,2)
        end
        clear vs1; clear s1
           
        if opa~=3
            prop=in_dat_cof(opa,n);
            
        elseif opa==3
            if n==2
                printf("\nSolo se tiene disponible al sistema 1-propanol(1)/agua(2) para la ecuación UNIFAC")
                printf("(Introducción a la termodinámica en Ingeniería Química, problema 12.16-12.19)")  
                
            elseif n==3
                printf("\nSolo se tiene disponible al sistema acetona(1)/metanol(2)/agua(3) para la ecuación UNIFAC")
                printf("(Introducción a la termodinámica en Ingeniería Química, pág 12.20-12.23)")    
                
            elseif n==4
                printf("\nSolo se tiene disponible al sistema hexano(1)/etanol(2)/MCP(3)/benceno(4) para la ecuación UNIFAC")
                printf("(Introducción a la termodinámica en Ingeniería Química, pág 554)")      
            
            end
            prop=0
        end    
                   
    else
        opa=0; prop=0           
    end
    
    
    tK1=t //+273.15    
    
    if op_p==1 then
        if op_gid==0
            l1=pathDir+"pres_cal\BurbujaP"; chdir(l1);
            //disp(l1)
            dir1_1=fullpath('BurbP.sci'); exec(dir1_1,-1) 
            x=z;
            opa=0; prop=0
            
            //disp("linea 64 opck, x, t, catalog, opa, prop, op_gid, pathDir, n")
            //disp(x); disp(t); disp(catalog); disp(opa); disp(prop); disp(op_gid);
            //disp(pathDir); disp(n)
            
            cat1=yBurbp(x,t,catalog,opa,prop,op_gid,pathDir,n,imp) 
             
            l2=pathDir+"pres_cal\RocioP"; chdir(l2);
            //disp(l1)
            dir2_1=fullpath('RoP.sci'); exec(dir2_1,-1)
            y=z;   
            opa=0; prop=0
            cat2=xRop(y,t,catalog,opa,prop,op_gid,pathDir,n,imp) 
            
            catalog2=list(cat1,cat2,catalog); clear lp                          
            
        elseif op_gid==1
            l1=pathDir+"pres_cal\BurbujaP"; chdir(l1);
            //disp(l1)
            dir1_1=fullpath('BurbP.sci'); exec(dir1_1,-1) 
            x=z;
            //disp("opa"); disp(opa); disp("prop"); disp(prop)
            cat1=yBurbp(x,t,catalog,opa,prop,op_gid,pathDir,n,imp)             
            
            
            l2=pathDir+"pres_cal\RocioP"; chdir(l2);
            //disp(l1)
            dir2_1=fullpath('RoP.sci'); exec(dir2_1,-1)
            y=z;   
            cat2=xRop(y,t,catalog,opa,prop,op_gid,pathDir,n,imp)
 
            catalog2=list(cat1,cat2,catalog,opa,prop); clear lp   
                       
        elseif op_gid==2
            opi=varargin(1); opB=varargin(2)
            B=B_tab(n,opi,opB)  
                
            l1=pathDir+"pres_cal\BurbujaP"; chdir(l1);
            //disp(l1)
            dir1_1=fullpath('BurbP.sci'); exec(dir1_1,-1)      
            x=z;
            cat1=yBurbp(x,t,catalog,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)             
            
            
            l2=pathDir+"pres_cal\RocioP"; chdir(l2);
            //disp(l1)
            dir2_1=fullpath('RoP.sci'); exec(dir2_1,-1)
            y=z;   
            cat2=xRop(y,t,catalog,opa,prop,op_gid,pathDir,n,imp,B,opi,opB) 
            
            catalog2=list(cat1,cat2,catalog,opa,prop); clear lp     
         end         

    elseif op_p==2   
        if op_gid==0
            l1=pathDir+"temp_cal\BurbujaT"; chdir(l1);
            //disp(l1)
            dir1_1=fullpath('BurbT.sci'); exec(dir1_1,-1) 
            x=z;
            opa=0; prop=0
            cat1=yBurbt(x,p,catalog,opa,prop,op_gid,pathDir,n,imp) 
            
            
            l2=pathDir+"temp_cal\RocioT"; chdir(l2);
            //disp(l1)
            dir2_1=fullpath('RoT.sci'); exec(dir2_1,-1)
            y=z; 
            opa=0; prop=0
            cat2=xRot(y,p,catalog,opa,prop,op_gid,pathDir,n,imp)                
                        
            catalog2=list(cat1,cat2,catalog,opa,prop); clear lp   
            
        elseif op_gid==1
            l1=pathDir+"temp_cal\BurbujaT"; chdir(l1);
            //disp(l1)
            dir1_1=fullpath('BurbT.sci'); exec(dir1_1,-1) 
            x=z;
            cat1=yBurbt(x,p,catalog,opa,prop,op_gid,pathDir,n,imp)            
            
            
            l2=pathDir+"temp_cal\RocioT"; chdir(l2);
            //disp(l1)
            dir2_1=fullpath('RoT.sci'); exec(dir2_1,-1)
            y=z;   
            cat2=xRot(y,p,catalog,opa,prop,op_gid,pathDir,n,imp) 
            
            catalog2=list(cat1,cat2,catalog,opa,prop); clear lp        
            
        elseif op_gid==2
            opi=varargin(1); opB=varargin(2)
            B=B_tab(n,opi,opB)  
                
            l1=pathDir+"temp_cal\BurbujaT"; chdir(l1);
            //disp(l1)
            dir1_1=fullpath('BurbT.sci'); exec(dir1_1,-1)   
            x=z;
            cat1=yBurbt(x,p,catalog,opa,prop,op_gid,pathDir,n,imp,B,opi,opB) 
            
            
            l2=pathDir+"temp_cal\RocioT"; chdir(l2);
            //disp(l1)
            dir2_1=fullpath('RoT.sci'); exec(dir2_1,-1)
            y=z;   
            cat2=xRot(y,p,catalog,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)              
        
            catalog2=list(cat1,cat2,catalog,opa,prop,B); clear lp   
         end                
    end
     
endfunction
