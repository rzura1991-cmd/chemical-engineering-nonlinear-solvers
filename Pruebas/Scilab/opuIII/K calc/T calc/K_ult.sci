
n=2; op_gid=1; opi=1; opB=1; op_bk=2; op_imp=3; op_p=2

function K_ulT(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1)
    dt=getdate()

    if op_imp==2 then
        imp=list(op_imp,dt)
    else 
        imp=list(op_imp)
    end
    
    dir1_1=dir1+"calc_lpk_t.sce"; exec(dir1_1,-1)

    dir2=fullpath("..\..\..\..\..\\Scilab\\")
    pathDir=dir2+"opuIII\\Destilacion\\"; //disp(pathDir)

    dir3=pathDir+"cal_K\\Vaporz_ins.sce"; //disp(dir3)
    exec(dir3,-1)


    if n==4 then   

        Psis=101.325; Tsis=61+273.15; z=[0.25,0.4,0.2,0.15]
        //disp(dir1); disp(pathDir)
        lpKT=calc_lpk_t(n,op_gid,opi,opB,op_bk,op_imp,z,dir1,pathDir)        
        
        //disp(lpKT)
        resultados=vi(op_gid,op_p,Psis,Tsis,z,lpKT,n,pathDir,imp,opi,opB)
    
        if type(resultados)==1  then
            printf("\npruebe condiciones distintas de temperatura y presión")
        else
            V=resultados(1); compx=resultados(2); compy=resultados(3); K=resultados(4)
            printf("\nV es %f",V);
            printf("\nLas composiciones x son: "); disp(compx)
            printf("\nLas composiciones y son: "); disp(compy)
            printf("\nLos valores K son: "); disp(K)
        end
    
    else
    //    printf("hola")
        if n==2
            Psis=101.33; z=[0.3,0.7]
            lpKT=calc_lpk_t(n,op_gid,opi,opB,op_bk,op_imp,z,dir1,pathDir)           
        
        elseif n==3
            Psis=101.33; Tsis=65+273.15; z=[0.3,0.2,0.5]    
            lpKT=calc_lpk_t(n,op_gid,opi,opB,op_bk,op_imp,z,dir1,pathDir)
        end
    
        if op_gid==0
            vt=lpKT(1); tbur=lpKt(1); tro=lpKt(2); Tsis=(tbur+tro)/2
            
            resultados=vi(op_gid,op_p,Psis,Tsis,z,lpKT,n,pathDir)
    
            if type(resultados)==1  then
                printf("\npruebe condiciones distintas de temperatura y presión")
            else
                V=resultados(1); compx=resultados(2); compy=resultados(3); K=resultados(4)
                printf("\nV es %f",V);
                printf("\nLas composiciones x son: "); disp(compx)
                printf("\nLas composiciones y son: "); disp(compy)
                printf("\nLos valores K son: "); disp(K)
            end
    
        else
            if op_gid==1
            
                for i=1:2
                    lpK=lpKT(i); //disp(lpK)
                    vt=lpK(1)
                    tbur=vt(1); tro=vt(2); Tsis=(tbur+tro)/2
                    
                    resultados=vi(op_gid,op_p,Psis,Tsis,z,lpKT(i),n,pathDir)
                
                    if type(resultados)==1  then
                        printf("\npruebe condiciones distintas de temperatura y presión")
                    else
                        V=resultados(1); compx=resultados(2); compy=resultados(3); K=resultados(4)
                        printf("\nV es %f",V);
                        printf("\nLas composiciones x son: "); disp(compx)
                        printf("\nLas composiciones y son: "); disp(compy)
                        printf("\nLos valores K son: "); disp(K)
                    end
                
                end
                
            elseif op_gid==2
        
                for i=1:2
                    lpK=lpKT(i); vt=lpK(1)
                    tbur=lpK(1); tro=lpKt(2); Tsis=(tbur+tro)/2
                    
                    resultados1=vi(op_gid,op_p,Psis,Tsis,z,lpKT(i),n,pathDir,imp,opi,opB)                       
    
                    if type(resultados)==1  then
                        printf("\npruebe condiciones distintas de temperatura y presión")
                    else
                        V=resultados(1); compx=resultados(2); compy=resultados(3); K=resultados(4)
                        printf("\nV es %f",V);
                        printf("\nLas composiciones x son: "); disp(compx)
                        printf("\nLas composiciones y son: "); disp(compy)
                        printf("\nLos valores K son: "); disp(K)
                    end
                
                    printf("\n")
                end
            end
        end
    end

endfunction

dir1=get_absolute_file_path("K_ult.sci"); cd(dir1)

K_ulT(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1)
