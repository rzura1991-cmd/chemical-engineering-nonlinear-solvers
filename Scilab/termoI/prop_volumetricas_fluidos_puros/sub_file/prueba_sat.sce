

function [phi_v,phi_l]=calc_phi_lv_cubic(zcat,opn)
    zv=zcat(1); zl=zcat(2); bet=zcat(3); q=zcat(4); sig=zcat(5); epsi=zcat(6)
    
    if opn=="B" | opn=="C" | opn=="D"
        
        I_v=log((zv+sig*bet)/(zv+epsi*bet))/(sig-epsi);
        I_l=log((zl+sig*bet)/(zl+epsi*bet))/(sig-epsi);

    elseif opn=="A"

        I_v=bet/zv;
        I_l=bet/zl;
    end
    
    lnphi_v=zv-1-log(zv-bet)-q*I_v; phi_v=exp(lnphi_v)
    lnphi_l=zl-1-log(zl-bet)-q*I_l; phi_l=exp(lnphi_l)
    tab=[phi_v,phi_l]
    
endfunction


function pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,varargin)
    
    chdir(r_prin);
    dir1=r_prin+"sub_file\fv2.sci";  exec(dir1,-1)
     
    [phi_v,phi_l]=calc_phi_lv_cubic(zcat0,opn);
    
    pnew=pold*phi_l/phi_v   
    difp=abs(pnew-pold); pold=pnew
    
    if opn=="C" | opn=="D"
        fac=varargin(1)
    end
    
    itp=0; itmax=100
    
    while difp>0.0001
        
        if opn=="C" | opn=="D"
            zcat=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)
            
        elseif opn=="A" | opn=="B"
            zcat=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin)   
        end
       
        [phi_v,phi_l]=calc_phi_lv_cubic(zcat,opn);
        pnew=pold*phi_l/phi_v; //pag 43-46 de Properties of Gases and Liquids % 4th edition       
         
        difp=abs(pnew-pold); pold=pnew      
        
        itp=itp+1
        if itp>itmax
            break
        end
    end
    
            
endfunction


function pnew=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,varargin)
    
    chdir(r_prin);
    dir1=r_prin+"sub_file\fv2.sci";  exec(dir1,-1)    
    
    if zcat0~=0

        zv0=zcat0(1); zl0=zcat0(2)
        difz0=(abs(zv0-zl0))**2
    
        if difz0<=0.0001
            zeval=3
            while zeval~=1
                pnew=0.95*pold; pold=pnew
            
                if opn=="C" | opn=="D"
                    zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)

                elseif opn=="A" | opn=="B"
                    zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin)              
                end
                    
                if zcat0~=0
                    zv0=zcat0(1); zl0=zcat0(2)
                    difz0=(abs(zv0-zl0))**2
                
                    if difz0>=0.0001
                        zeval=1
                    end
                end //primer zcat~=0
                                
            end //while zeval~=1
            
            if opn=="C" | opn=="D"
              zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)
              pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,fac)
              
            elseif opn=="A" | opn=="B"
               zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin) 
               pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0)
            end
        else
            if opn=="C" | opn=="D"
              zcat0=fv2(t,tc,pold,pc,op,opn,op_extra,r_prin,fac)
              pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,fac)
              
            elseif opn=="A" | opn=="B"
               zcat0=fv2(t,tc,pold,pc,op,opn,op_extra,r_prin) 
               pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0)
            end
        end //difz0
        
    else
        zeval=3
        while zeval~=1
            pnew=0.95*pold; pold=pnew
            
            if opn=="C" | opn=="D"
                zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)

             elseif opn=="A" | opn=="B"
                zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin)              
             end
                    
             if zcat0~=0
                zv0=zcat0(1); zl0=zcat0(2)
                difz0=(abs(zv0-zl0))**2
                
                if difz0>=0.0001
                    zeval=1
                end
             end //primer zcat~=0
                                
        end //while zeval~=1
            
        if opn=="C" | opn=="D"
            zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin,fac)
            pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,fac)
              
        elseif opn=="A" | opn=="B"
            zcat0=fv2(t,tc,pnew,pc,op,opn,op_extra,r_prin) 
            pnew=calc_pres(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0)
        end        
    end //zcat0~=0

endfunction                


function desc_region(t,tc,p,pc,op,opn,consat,r_prin)
    
    //printf(r_prin)
    chdir(r_prin)
    dir1=r_prin+"sub_file\\fv2.sci"; exec(dir1,-1)
//    printf(dir1)    
    
    r=83.14

    if opn~="E"
        if consat==1
            if t<tc
                desc_region_cubic_first(t,tc,p,pc,op,opn,r_prin)     
                // para t<tc
            end
            
        elseif consat==2
            desc_region_cubic_second(t,tc,p,pc,op,opn,r_prin) 
        end
         //else de opn=="E"
    else
        printf("\n Para la ecuación de Kammerlingh-Onnes + correlaciones tipo Pitzer, se asume")
        printf("\nque la sustancia se encuentra en fase gaseosa. A condiciones de saturación, la presión de")
        printf("\nla sustancia es menor o igual a la presión de saturación, pero a temperaturas mayores que")
        printf("\nla crítica, el programa puede trabajar con diferentes valores de presión")        
        op_extra=3
        r=83.14
        
        printf("\n\nIngrese el factor acéntrico. ")   
        fac_st=input("?: ","string");
        fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
        cdc=(type(fac)~=1 | vs1~=1)
        
        while cdc
            printf("\nError en el dato de entrada. Ingrese el factor acéntrico. ")   
            fac_st=input("?: ","string");
            fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
            cdc=(type(fac)~=1 | vs1~=1)
        end
        clear vs1; clear s1;         
        
        zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)  
        vol_vap=zcat*r*t/p;
                
        printf("\n\n****** Los resultados son ******")
        printf("\nEl factor de compresibilidad del gas o vapor, en cm^3/mol, es: %6.5f",zcat)        
        printf("\nEl volumen del gas o vapor, en cm^3/mol, es: %6.3f\n\n\n",vol_vap)      
    end  
             // para opn ~=E
endfunction

 
function desc_region_cubic_first(t,tc,p,pc,op,opn,r_prin)
    r=83.14
    
    chdir(r_prin); 
    dir1=r_prin+"sub_file\fv2.sci"; exec(dir1,-1)
            
    op_extra=1    
    
    if opn=="C" | opn=="D"
        printf("\n")
        printf("\nIngrese el factor acéntrico. ")   
        fac_st=input("?: ","string");
        fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
        cdc=(type(fac)~=1 | vs1~=1)
        
        while cdc
            printf("\nError en el dato de entrada. Ingrese el factor acéntrico. ")   
            fac_st=input("?: ","string");
            fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
            cdc=(type(fac)~=1 | vs1~=1)
        end
        clear vs1; clear s1;          
                     
        zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac);
                
    elseif opn=="A" | opn=="B"
        zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin)    
    end             

//    disp(zcat0)
    if zcat0~=0
        zv=zcat0(1); zl=zcat0(2); difz=(abs(zv-zl))^2        
        
        if difz>0.0001
            printf("\nEs posible calcular el volumen de líquido a traves de ecuaciones")
            printf("\ncúbicas de estado.")
            printf("\n1 Si")
            printf("\n2 No")
    
            op_sat=input("?: "); s1=size(op_sat); vs1=s1(1,2)

            while type(op_sat)~=1 | vs1~=1 | op_sat~=[1,2]
                printff("\nDebe ingresar 1 o 2")
                printf("\n1 Si")
                printf("\n2 No")
                op_sat=input("?: "); s1=size(op_sat); vs1=s1(1,2)
            end
            clear vs1; clear s1
          
            if op_sat==1
                vol_vap=zv*r*t/p; vol_liq=zl*r*t/p
                    
                printf("\n\n****** Los resultados son ******")
                printf("\nEl factor de compresibilidad de vapor saturado es: %6.5f",zv)    
                printf("\nEl factor de compresibilidad de liquido saturado es: %6.5f",zl)    
                printf("\nEl volumen de vapor saturado en cm^3/mol es: %6.3f",vol_vap)    
                printf("\nEl volumen de líquido saturado en cm^3/mol es: %6.3f\n\n\n",vol_liq)        
            else
                vol_vap=zv*r*t/p;
                printf("\n\n****** Los resultados son ******")
                printf("\nEl factor de compresibilidad de vapor saturado en cm^3/mol es: %6.5f",zv)
                printf("\nEl volumen de vapor saturado en cm^3/mol es: %6.3f\n\n\n",vol_vap)
            end
        else
            printf("\n                       ****************")
            printf("\n\nLa sustancia se encuentra en la región de líquido comprimido\n\n")
        end     

    else
        printf("\n                       ****************")
        printf("\n\nLa sustancia se encuentra en la región de líquido comprimido\n\n")
    end    
     
endfunction
    
    
function desc_region_cubic_second(t,tc,p,pc,op,opn,r_prin)
    op_extra=1 
    r=83.14
    //printf("linea 23 zcat,type(zcat)")
    //printf(zcat); printf("\n\n")
    //printf(type(zcat))
    
    chdir(r_prin); 
    dir1=r_prin+"sub_file\fv2.sci"; exec(dir1,-1) 
//    printf(dir1)    
              
    if t<tc  then
    
        if op~=2
            if opn=="C" | opn=="D"
                printf("\n")
                printf("\nIngrese el factor acéntrico. ")   
                fac_st=input("?: ","string");
                fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
                cdc=(type(fac)~=1 | vs1~=1)
            
                while cdc
                    printf("\nError en el dato de entrada. Ingrese el factor acéntrico. ")   
                    fac_st=input("?: ","string");
                    fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
                    cdc=(type(fac)~=1 | vs1~=1)
                end
                clear vs1; clear s1;        
                          
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac);
                pold=p                 
                pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,fac) 
                
            elseif opn=="A" | opn=="B"
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin) 
                pold=p                 
                pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0)            
            end       
    //            printf(zcat0)
                                
            zv=zcat0(1); zl=zcat0(2)
                        
            [phi_v,phi_l]=calc_phi_lv_cubic(zcat0,opn);
            //printf("linea 112, desc_region")
            //printf(phi_v); printf(p); printf(pr)
                
            dif_fug=(abs(p*phi_v-pr*phi_v))**2; //printf(dif_fug)
            if dif_fug>0.001
                if p>pr
                    printf("\n***************       *************       ****************")
                    printf("\nPresión de vapor calculada: %7.6f", pr)
                    printf("\nPresión de la sustancia: %5.3f",p)
                    printf("\nLa sustancia se encuentra en la región de líquido comprimido") 
                elseif p<pr
                    printf("\n*****    *******       *************       *****    *******")
                    printf("\nPresión de vapor calculada: %7.6f", pr)
                    printf("\nPresión de la sustancia: %5.3f",p)
                    printf("\nLa sustancia se encuentra en la región de gas sobrecalentado")

                    vol_vap=zv*r*t/p;
                    
                    printf("\n\n****** Los resultados son ******")
                    printf("\nEl factor de compresibilidad en cm^3/mol es: %6.5f",zv)
                    printf("\nEl volumen en cm^3/mol es: %6.3f\n\n\n",vol_vap)     
                end        
            else
                //printf("\nhola2,linea 35 prueba_sat")
                //printf("linea 27 prueba_sat,zv,zl"); printf(zv); printf(zl)
        
                printf("\nEs posible calcular el volumen de líquido a traves de ecuaciones")
                printf("\ncúbicas de estado.")
                printf("\n1 Si")
                printf("\n2 No")
            
                op_sat=input("?: "); s1=size(op_sat); vs1=s1(1,2)

                while type(op_sat)~=1 | vs1~=1 | op_sat~=[1,2]
                    printf("\nDebe ingresar 1 o 2")
                    printf("\n1 Si")
                    printf("\n2 No")
                    op_sat=input("?: "); s1=size(op_sat); vs1=s1(1,2)
                end
                clear vs1; clear s1
                           
                if op_sat==1
                    vol_vap=zv*r*t/p; vol_liq=zl*r*t/p
                    
                    printf("\n\n****** Los resultados son ******")
                    printf("\nPresión de vapor calculada: %7.6f", pr)
                    printf("\nPresión de la sustancia: %5.3f",p)
                    printf("\nEl factor de compresibilidad de vapor saturado es: %6.5f",zv)    
                    printf("\nEl factor de compresibilidad de liquido saturado es: %6.5f",zl)    
                    printf("\nEl volumen de vapor saturado en cm^3/mol es: %6.3f",vol_vap)    
                    printf("\nEl volumen de líquido saturado en cm^3/mol es: %6.3f\n\n\n",vol_liq)        
                     
                else
                    vol_vap=zv*r*t/p;
                    
                    printf("\n\n****** Los resultados son ******")
                    printf("\nPresión de vapor calculada: %7.6f", pr)
                    printf("\nPresión de la sustancia: %5.3f",p)
                    printf("\nEl factor de compresibilidad de vapor saturado en cm^3/mol es: %6.5f",zv)
                    printf("\nEl volumen de vapor saturado en cm^3/mol es: %6.3f\n\n\n",vol_vap)        
                end
            end  
        
        elseif op==2
        
            if opn=="C" | opn=="D"
                printf("\n")
                printf("\nIngrese el factor acéntrico. ")   
                fac_st=input("?: ","string");
                fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
                cdc=(type(fac)~=1 | vs1~=1)
        
                while cdc
                    printf("\nError en el dato de entrada. Ingrese el factor acéntrico. ")   
                    fac_st=input("?: ","string");
                    fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
                    cdc=(type(fac)~=1 | vs1~=1)
                end
                clear vs1; clear s1;        
                          
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac);
              
            elseif opn=="A" | opn=="B"
                zcat0=fv2(t,tc,p,pc,op,opn,op_extra,r_prin)                           
            end            
               
            if zcat0~=0 
                pold=p
                if opn=="C" | opn=="D"                         
                    pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,fac) 
                
                elseif opn=="A" | opn=="B"    
                    pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0)   
                end            
                        
                zv=zcat0(1); zl=zcat0(2)
                tab=calc_phi_lv_cubic(zcat0); phi_v=tab(1);
                //printf(phi_v)
                
                dif_fug=(abs(p*phi_v-pr*phi_v))**2; //printf(dif_fug)
                //printf(pr); printf(p)
                        
                if dif_fug>0.001
                    if p>pr
                        printf("\n                  ***********************")
                        printf("\nPresión de vapor calculada: %7.6f", pr)
                        printf("\nPresión de la sustancia: %5.3f",p)
                        printf("\nLa sustancia se encuentra en la región de líquido comprimido")                         
                                            
                    elseif p<pr
                        printf("\n                ****************************")
                        printf("\nPresión de vapor calculada: %7.6f", pr)
                        printf("\nPresión de la sustancia: %5.3f",p)
                        printf("\nLa sustancia se encuentra en la región de gas sobrecalentado")
                        vol_vap=zv*r*t/p;
                
                        printf("\n\n****** Los resultados son ******")
                        printf("\nEl factor de compresibilidad en cm^3/mol es: %6.5f",zv)
                        printf("\nEl volumen en cm^3/mol es: %6.3f\n\n\n",vol_vap)                                             
                    end                     
                else
                
                    printf("\nEs posible calcular el volumen de líquido a traves de ecuaciones")
                    printf("cúbicas de estado.")
                    printf("\n1 Si")
                    printf("\n2 No")
            
                    op_sat=input("?: "); s1=size(op_sat); vs1=s1(1,2)

                    while type(op_sat)~=1 | vs1~=1 | op_sat~=[1,2]
                        printff("\nDebe ingresar 1 o 2")
                        printf("\n1 Si")
                        printf("\n2 No")
                        op_sat=input("?: "); s1=size(op_sat); vs1=s1(1,2)
                    end
                    clear vs1; clear s1
                    //printf("\nhola2,linea 35 prueba_sat")
                    //printf("linea 27 prueba_sat,zv,zl"); printf(zv); printf(zl)                    
                            
                    if op_sat==1
                        vol_vap=zv*r*t/p; vol_liq=zl*r*t/p
                        printf("\n\n****** Los resultados son ******")
                        printf("\nPresión de vapor calculada: %7.6f", pr)
                        printf("\nPresión de la sustancia: %5.3f",p)                
                        printf("\nEl factor de compresibilidad de vapor saturado es: %6.5f",zv)    
                        printf("\nEl factor de compresibilidad de liquido saturado es: %6.5f",zl)    
                        printf("\nEl volumen de vapor saturado en cm^3/mol es: %6.3f",vol_vap)    
                        printf("\nEl volumen de líquido saturado en cm^3/mol es: %6.3f\n\n\n",vol_liq)        
                    else
                        vol_vap=zv*r*t/p;
                        printf("\n\n****** Los resultados son ******")
                        printf("\nPresión de vapor calculada: %7.6f", pr)
                        printf("\nPresión de la sustancia: %5.3f",p)
                        printf("\nEl factor de compresibilidad de vapor saturado en cm^3/mol es: %6.5f",zv)
                        printf("\nEl volumen de vapor saturado en cm^3/mol es: %6.3f\n\n\n",vol_vap)        
                    end
                 end //para dif_fug      
            else //para zcat==0
                pold=p
                
                if opn=="C" | opn=="D"     
                    pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0,fac) 
              
                elseif opn=="A" | opn=="B"
                    pr=pres_sat_cubic(t,tc,pold,pc,op,opn,op_extra,r_prin,zcat0) 
                end                
                printf("\n\n*********                                        *********")
                printf("\nPresión de vapor calculada: %7.6f", pr)
                printf("\nPresión de la sustancia: %5.3f",p)
                printf("\nLas condiciones de presión y temperatura ubican a la sustancia \nen la región de líquido comprimido.")
                printf("\nPruebe distintas condiciones de temperatura y presión\n\n")
            end                    
              // para op~=2           
        end
    
    else
        op_extra=2
                
        if opn=="C" | opn=="D"   
            printf("\n")
            printf("\nIngrese el factor acéntrico. ")   
            fac_st=input("?: ","string"); //printf(fac_st)
            fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
            cdc=(type(fac)~=1 | vs1~=1)
        
            while cdc
                printf("\nError en el dato de entrada. Ingrese el factor acéntrico. ")   
                fac_st=input("?: ","string");
                fac=evstr(fac_st); s1=size(fac); vs1=s1(1,2)
                
                cdc=(type(fac)~=1 | vs1~=1)
            end
            clear vs1; clear s1;    
            
            zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,fac)
            zv=zcat;    
                    
        elseif opn=="A" | opn=="B"
            zcat=fv2(t,tc,p,pc,op,opn,op_extra,r_prin)
            zv=zcat;
        end
        printf("\n*****                   ******                      ******                   ******")
        printf("\nLa sustancia se encuentra en la región de gas sobrecalentado a una temperatura mayor")
        printf("\nque la temperatura crítica")
            
        vol_vap=zv*r*t/p;
        
        printf("\n\n****** Los resultados son ******")
        printf("\nEl factor de compresibilidad de vapor saturado en cm^3/mol es: %6.5f",zv)
        printf("\nEl volumen de vapor saturado en cm^3/mol es: %6.3f\n\n\n",vol_vap)       
    end

endfunction


