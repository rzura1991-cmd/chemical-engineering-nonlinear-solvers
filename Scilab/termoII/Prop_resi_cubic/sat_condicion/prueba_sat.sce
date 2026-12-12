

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


function pnew=calc_pres(t,tc,pold,pc,opn,r_prin,zcat0,varargin)
    
    dir1=r_prin+"sat_condicion\fv2.sci";  exec(dir1,-1)
    
    if t<tc then
        [phi_v,phi_l]=calc_phi_lv_cubic(zcat0,opn);
    
        pnew=pold*phi_l/phi_v   
        difp=abs(pnew-pold); pold=pnew
    
        if opn=="C" | opn=="D"
            fac=varargin(1)
        end
    
        itp=0; itmax=100
    
        while difp>0.0001
        
            if opn=="C" | opn=="D"
                zcat=fv2(t,tc,pnew,pc,opn,r_prin,fac)
            
            elseif opn=="A" | opn=="B"
                zcat=fv2(t,tc,pnew,pc,opn,r_prin)   
            end
       
            [phi_v,phi_l]=calc_phi_lv_cubic(zcat,opn);
            pnew=pold*phi_l/phi_v; //pag 43-46 de Properties of Gases and Liquids % 4th edition       
         
            difp=abs(pnew-pold); pold=pnew      
        
            itp=itp+1
            if itp>itmax
                break
            end    
        end
    else
        printf("\n La sustancia se encuentra en sobrecalentamiento")
    end  
       
endfunction


function pnew=pres_sat_cubic(t,tc,pold,pc,opn,r_prin,zcat0,varargin)
    
    chdir(r_prin);
    dir1=r_prin+"sat_condicion\fv2.sci";  exec(dir1,-1)    
    
    if zcat0~=0

        zv0=zcat0(1); zl0=zcat0(2)
        difz0=(abs(zv0-zl0))**2
    
        if difz0<=0.0001
            zeval=3
            while zeval~=1
                pnew=0.95*pold; pold=pnew
            
                if opn=="C" | opn=="D"
                    zcat0=fv2(t,tc,pnew,pc,opn,r_prin,fac)

                elseif opn=="A" | opn=="B"
                    zcat0=fv2(t,tc,pnew,pc,opn,r_prin)              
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
              zcat0=fv2(t,tc,pnew,pc,opn,r_prin,fac)
              pnew=calc_pres(t,tc,pold,pc,opn,r_prin,zcat0,fac)
              
            elseif opn=="A" | opn=="B"
               zcat0=fv2(t,tc,pnew,pc,opn,r_prin) 
               pnew=calc_pres(t,tc,pold,pc,opn,r_prin,zcat0)
            end
        else
            if opn=="C" | opn=="D"
              zcat0=fv2(t,tc,pold,pc,opn,r_prin,fac)
//              disp("zcat0"); disp(zcat0)
              pnew=calc_pres(t,tc,pold,pc,opn,r_prin,zcat0,fac)
              
            elseif opn=="A" | opn=="B"
               zcat0=fv2(t,tc,pold,pc,opn,r_prin) 
               pnew=calc_pres(t,tc,pold,pc,opn,r_prin,zcat0)
            end
        end //difz0
        
    else
        zeval=3
        while zeval~=1
            pnew=0.95*pold; pold=pnew
            
            if opn=="C" | opn=="D"
                zcat0=fv2(t,tc,pnew,pc,opn,r_prin,fac)

             elseif opn=="A" | opn=="B"
                zcat0=fv2(t,tc,pnew,pc,opn,r_prin)              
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
            zcat0=fv2(t,tc,pnew,pc,opn,r_prin,fac)
            pnew=calc_pres(t,tc,pold,pc,opn,r_prin,zcat0,fac)
              
        elseif opn=="A" | opn=="B"
            zcat0=fv2(t,tc,pnew,pc,opn,r_prin) 
            pnew=calc_pres(t,tc,pold,pc,opn,r_prin,zcat0)
        end        
    end //zcat0~=0

endfunction                

 
function lz=desc_region_cubic(t,tc,p,pc,opn,r_prin)
    
    chdir(r_prin)
    dir1=r_prin+"sat_condicion\\fv2.sci"; exec(dir1,-1)
//    printf(dir1)    
                          
    if t<tc then
        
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
                          
            zcat0=fv2(t,tc,p,pc,opn,r_prin,fac);
//            disp("linea 29")
//            disp(zcat0)
            pold=p
            pr=pres_sat_cubic(t,tc,pold,pc,opn,r_prin,zcat0,fac) 
//            disp("linea 34 desc_region pr")
//            disp(pr)
            
        elseif opn=="A" | opn=="B"
            zcat0=fv2(t,tc,p,pc,opn,r_prin) 
            pold=p                 
            pr=pres_sat_cubic(t,tc,pold,pc,opn,r_prin,zcat0)            
        end       
    //            printf(zcat0)
                                                 
        [phi_v,phi_l]=calc_phi_lv_cubic(zcat0,opn);
        //printf("linea 112, desc_region")
        //printf(phi_v); printf(p); printf(pr)
                
        dif_fug=(abs(p*phi_v-pr*phi_v)/p)**2; //printf(dif_fug)
        
        if dif_fug>0.001
            if p>pr
                 printf("\n***************       *************       ****************")
                 printf("\nPresión de vapor calculada: %7.6f", pr)
                 printf("\nPresión de la sustancia: %5.3f",p)
                 printf("\nLa sustancia se encuentra en la región de líquido comprimido") 
                 lz=0
            elseif p<pr
                 printf("\n*****    *******       *************       *****    *******")
                 printf("\nPresión de vapor calculada: %7.6f", pr)
                 printf("\nPresión de la sustancia: %5.3f",p)
                 printf("\nLa sustancia se encuentra en la región de gas sobrecalentado")  
                 
                 if opn=="A" | opn=="B"
                     lz=list(zcat0); 
                 elseif opn=="C" | opn=="D"
                     lz=list(zcat0,fac)
                 end
            end
            
        else
            if opn=="A" | opn=="B"
                lz=list(zcat0); 
                
            elseif opn=="C" | opn=="D"
                lz=list(zcat0,fac)
            end
        end
        
    else                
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
            
            zcat=fv2(t,tc,p,pc,opn,r_prin,fac)
            lz=list(zcat,fac);   
                    
        elseif opn=="A" | opn=="B"
            zcat=fv2(t,tc,p,pc,opn,r_prin)
            lz=list(zcat);
        end
                    
    end

endfunction


