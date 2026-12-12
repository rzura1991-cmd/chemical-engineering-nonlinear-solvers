

function [st3,st4]=cad_comp_imp(car,n)
    st1=[]; st2=[]; st3=""; st4=""
    
    for i=1:n
        if n==2
            if i==1
                st1(i)="\n\t"+car+string(i)+"=%6.5f y "
                st2_1=car+"("; st2_2=string(i); st2_3="), "  
                st2(i)=st2_1+st2_2+st2_3
            
            elseif i==2
                st1(i)=car+string(i)+"=%6.5f\n"
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3
            end
                
        elseif n~=2
            if i~=n
                if i~=n-1
                    if i==1
                        st1(i)="\n\t"+car+string(i)+"=%6.5f, "
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3
                    
                    elseif i~=1
                        st1(i)=car+string(i)+"=%6.5f, "
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3
                    end
                    
                elseif i==n-1
                    st1(i)=car+string(i)+"=%6.5f y "   
                    st2_1=car+"("; st2_2=string(i); st2_3="), "
                    st2(i)=st2_1+st2_2+st2_3
                end
                
            elseif i==n
                st1(i)=car+string(i)+"=%6.5f\n"
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3   
            end
       end
       st3=st3+st1(i)
       st4=st4+st2(i)
    end
        
endfunction


function K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dirK1)
    dt=getdate()

    if op_imp==2 then
        imp=list(op_imp,dt)
    else 
        imp=list(op_imp)
    end
    
    dirK11=dirK1+"calc_lpk_t.sce"; exec(dirK11,-1)
//    disp("function K_ul_impt, linea 12")
//    di    sp(dirK11)
//    
//    disp("function K_ul_impt, linea 14")
    cd(dirK1)
    dir2=fullpath("..\..\..\..\..\\Scilab\\")
    pathDir=dir2+"opuIII\\Destilacion\\"; //disp(pathDir)

    dir3=pathDir+"cal_K\\Vaporz_ins.sce"; //disp(dir3)
    exec(dir3,-1)


    if n==4 then   
//        disp("linea 23 K_ul_impt")
//        disp(dirK1); 
//        disp(pathDir)
        Psis=101.325; Tsis=61+273.15; z=[0.25,0.4,0.2,0.15]
        //disp(dirK11); disp(pathDir)
        lpKT=calc_lpk_t(n,op_gid,opi,opB,op_bk,op_imp,z,dirK1,pathDir)        
        
        //disp(lpKT)
        resultados=vi(op_gid,op_p,Psis,Tsis,z,lpKT,n,pathDir,imp,opi,opB)
    
        if type(resultados)==1  then
            tabT=list(0,0,0,0)
            printf("\npruebe condiciones distintas de temperatura y presión")
        else
            V=resultados(1); x=resultados(2); y=resultados(3); K=resultados(4)           
            
            printf("\n\n\t*****Estos son los resultados*****"); 
            printf("\n\tLas moles de vapor son: %f", V)
        
            car="x"; 
            [stxcar,stximp]=cad_comp_imp(car,n)    
            stxc="\n\tLos valores de x son:  "+stxcar
    
            car="y"; 
            [stycar,styimp]=cad_comp_imp(car,n)    
            styc="\n\tLos valores de y son:  "+stycar
    
            car="K";
            [stkcar,stkimp]=cad_comp_imp(car,n)  
            stkc="\n\tLos valores de K son:  "+stkcar
    
            printf(stxc, evstr(stximp))
            printf(styc, evstr(styimp))    
            printf(stkc, evstr(stkimp))  
                    
        end
    
    else
    //    printf("hola")
        if n==2
            Psis=101.33; z=[0.3,0.7]
            lpKT=calc_lpk_t(n,op_gid,opi,opB,op_bk,op_imp,z,dirK1,pathDir)           
        
        elseif n==3
            Psis=101.33; Tsis=65+273.15; z=[0.3,0.2,0.5]    
            lpKT=calc_lpk_t(n,op_gid,opi,opB,op_bk,op_imp,z,dirK1,pathDir)
        end
    
        if op_gid==0
            vt=lpKT(1); tbur=vt(1); tro=vt(2); Tsis=(tbur+tro)/2
            
            resultados=vi(op_gid,op_p,Psis,Tsis,z,lpKT,n,pathDir)
    
            if type(resultados)==1  then
                printf("\npruebe condiciones distintas de temperatura y presión")
            else
                //disp(resultados)
                V=resultados(1); x=resultados(2); y=resultados(3); K=resultados(4)           
            
                printf("\n\n\t*****Estos son los resultados*****"); 
                printf("\n\tLas moles de vapor son: %f", V)
        
                car="x"; 
                [stxcar,stximp]=cad_comp_imp(car,n)    
                stxc="\n\tLos valores de x son:  "+stxcar
    
                car="y"; 
                [stycar,styimp]=cad_comp_imp(car,n)    
                styc="\n\tLos valores de y son:  "+stycar
    
                car="K";
                [stkcar,stkimp]=cad_comp_imp(car,n)  
                stkc="\n\tLos valores de K son:  "+stkcar
    
                printf(stxc, evstr(stximp))
                printf(styc, evstr(styimp))    
                printf(stkc, evstr(stkimp))
                 
            end
    
        else
            if op_gid==1
                
                for i=1:2
                    lpK=lpKT(i); //disp(lpK)
                    vt=lpK(1); //disp(vt)
                    tbur=vt(1); tro=vt(2); Tsis=(tbur+tro)/2
                    
                    resultados=vi(op_gid,op_p,Psis,Tsis,z,lpKT(i),n,pathDir)
                
                    if type(resultados)==1  then
                        printf("\npruebe condiciones distintas de temperatura y presión")
                    else
                        V=resultados(1); x=resultados(2); y=resultados(3); K=resultados(4)
                                    
                        printf("\n\n\t*****Estos son los resultados*****"); 
                        printf("\n\tLas moles de vapor son: %f", V)
        
                        car="x"; 
                        [stxcar,stximp]=cad_comp_imp(car,n)    
                        stxc="\n\tLos valores de x son:  "+stxcar
    
                        car="y"; 
                        [stycar,styimp]=cad_comp_imp(car,n)    
                        styc="\n\tLos valores de y son:  "+stycar
    
                        car="K";
                        [stkcar,stkimp]=cad_comp_imp(car,n)  
                        stkc="\n\tLos valores de K son:  "+stkcar
    
                        printf(stxc, evstr(stximp))
                        printf(styc, evstr(styimp))    
                        printf(stkc, evstr(stkimp))
            
                    end
                
                end
                
            elseif op_gid==2

                for i=1:2
                    lpK=lpKT(i); vt=lpK(1)
                    tbur=vt(1); tro=vt(2); Tsis=(tbur+tro)/2
                    
                    //disp(lpKT(i))
                    
                    resultados=vi(op_gid,op_p,Psis,Tsis,z,lpKT(i),n,pathDir,imp,opi,opB)                       
                    
                    if type(resultados)==1  then     
                        printf("\npruebe condiciones distintas de temperatura y presión")
                    else
                        V=resultados(1); x=resultados(2); y=resultados(3); K=resultados(4)
                        
                        printf("\n\n\t*****Estos son los resultados*****"); 
                        printf("\n\tLas moles de vapor son: %f", V)
        
                        car="x"; 
                        [stxcar,stximp]=cad_comp_imp(car,n)    
                        stxc="\n\tLos valores de x son:  "+stxcar
    
                        car="y"; 
                        [stycar,styimp]=cad_comp_imp(car,n)    
                        styc="\n\tLos valores de y son:  "+stycar
    
                        car="K";
                        [stkcar,stkimp]=cad_comp_imp(car,n)  
                        stkc="\n\tLos valores de K son:  "+stkcar
    
                        printf(stxc, evstr(stximp))
                        printf(styc, evstr(styimp))    
                        printf(stkc, evstr(stkimp))
                    end
                                            
                end
            end
        end
    end

endfunction


n=4; op_gid=2; opi=2; opB=2; op_bk=2; op_imp=3; op_p=2

dirK11=get_absolute_file_path("K_ul_impt.sci"); cd(dirK11)

K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dirK11)
////
