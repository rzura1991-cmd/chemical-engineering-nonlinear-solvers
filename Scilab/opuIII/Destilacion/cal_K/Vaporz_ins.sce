//Programa para valores K

function psat=vpsat(t,cat_mayor)
    s1=size(cat_mayor)
    
    //disp("linea 4 de psat para cat_mayor")  
    //disp(cat_mayor)  
    i=1
    
    //disp("Inicia el while")
    while i<=s1
        //disp(cat_mayor(i))  
        psat(1,i)=Psat(t,cat_mayor(i))
        i=i+1
    end
endfunction


function valorx=cx(z,K,v)
    s1=size(z); col=s1(1,2)    
    i=1
    
    //disp(v); disp(K)
    denx=1+v.*(K-1)
    valorx=z./denx 
    
    sum_x=sum(valorx)
    
    for i=1:col
        valorx(1,i)=valorx(1,i)/sum_x
    end
    //printf("linea 13, valorx"); disp(valorx)
endfunction


function est_ini=valini(op_gid,prsis,prburb,prroc,varargin)
    
//    disp("prsis"); disp(prsis)
//    disp("prburb"); disp(prburb)
//    disp("prroc"); disp(prroc)
     
    frac=(prsis-prburb)/(prroc-prburb); v=frac
//    disp("est_ini: calc de v"); disp(v)
    
    if op_gid==0 then
        est_ini=list(v)
    
    elseif op_gid==1
        coets=varargin(1)
        coet_burb=coets(1,:); coet_roc=coets(2,:); 
        
        s1=size(coet_burb); col1=s1(1,2); //disp(s1);
        i=1
        
        coini=frac*(coet_roc-coet_burb)+coet_burb        
    
        est_ini=list(v,coini)
   
    elseif op_gid==2
        //disp("linea 22 valini")
        //disp(varargin)
        coets=varargin(1);
        phis=varargin(2)
//        disp("linea 26 valini")
//        disp("coets"); disp(coets); disp("phis"); disp(phis)
        
        coet_burb=coets(1,:); coet_roc=coets(2,:); phi_burb=phis(1,:); phi_roc=phis(2,:)
//        disp("linea 29 valiini, coet_burb, coet_roc, phi_burb, phi_roc"); 
//        disp(coet_burb); disp(coet_roc); disp(phi_burb); disp(phi_roc); 
        
        s1=size(coet_burb); col1=s1(1,2); //disp(s1);
                                 
        coini=frac*(coet_roc-coet_burb)+coet_burb            
        phini=frac*(phi_roc-phi_burb)+phi_burb        
//        printf("linea 41, coini, phin"); disp(coini); disp(phini)

        est_ini=list(v,coini,phini)
    end              
endfunction


function K=obtK(op_gid,psis,tsis,psat,n,pathDir,lpar_act,varargin)
    
    //disp("linea 3 obtK, hola")
    s1=size(psat); col=s1(1,2)
    
    dir1=pathDir+"cons_no_id"; chdir(dir1)
    dir1_1=fullpath('coac.sci'); exec(dir1_1,-1)
    
    if op_gid==1
        opa=lpar_act(1); prop=lpar_act(2); valorx=lpar_act(3)
        //disp("linea 9 K, opa, prop, valorx")
        //disp(opa); disp(prop); disp(valorx)        
        cof=coac(opa,prop,tsis,valorx,n,pathDir)   
        
        K=cof.*psat/psis; //disp("linea 15 obtK"); 
        //disp(psat); disp(psis); disp(K)
        
    elseif op_gid==2
        dir2=pathDir+"cons_no_id"; chdir(dir2)
        dir2_1=fullpath('phiCM.sce'); exec(dir2_1,-1)
         
        opa=lpar_act(1); prop=lpar_act(2); valorx=lpar_act(3)
//        printf("linea 20 obtK, opa, prop, valorx")
//        disp(opa); disp(prop); disp(valorx)
//        disp("Estos son parametros para calculos de los cof de actividad y")
//        disp(v_act); disp(aij); disp(valorx)
//        disp("Aqui termina")
        
        lpar_phi=varargin(1); cat_mayor=lpar_phi(1); B=lpar_phi(2); opi=lpar_phi(3); opB=lpar_phi(4); y=lpar_phi(5)
//        printf("linea 27 obtK, cof, phi,psat")
//        disp("linea 30 obtK")
//        disp(opa), disp(prop); disp(tsis); disp(n); disp(valorx); disp(pathDir)
        cof=coac(opa,prop,tsis,valorx,n,pathDir);     
        p0phi=psis/100; phi=phiCM(tsis,p0phi,cat_mayor,B,opi,opB,n,pathDir,y)    
        
        K=cof.*psat./(phi*psis)
//        disp(cof); disp(phi); disp(psat); printf("\n\n\n")
    end
endfunction


function funK=fK(v,op_gid,K,z) 
    funcprot(0)
    s1=size(z); col=s1(1,2);
        
    i=1    
    while i<=col
       if i==1 then
            den=1+v*(K(i)-1)
            num=z(i)*(K(i)-1)
            funK=num/den
       else
           den=1+v*(K(i)-1)
           num=z(i)*(K(i)-1)
           funK=funK+num/den
       end
       i=i+1;       
    end        
endfunction


function res=vi(op_gid,op_p,psis,tsis,z,lpk,n,pathDir,imp,varargin)        
    
    tsisK=tsis //+273.15
    //printf("linea 12 %f", tsisK)

    vprop=lpk(1)
    //disp("vprop")
    //disp(vprop)
    vprbur=vprop(1); vprroc=vprop(2)
//    disp("linea 18 vprbur"); disp(vprbur);
//    disp("linea 19 vprroc"); disp(vprroc)
    cat_mayor=lpk(2); 
    
    if op_gid==0 then
        
        if op_p==1
            pbur=vprbur; proc=vprroc     
            
            if psis<pbur
                if psis>proc                                        
                    est_ini=valini(op_gid,psis,pbur,proc)
                    i=1 //contador del ciclo externo
                    
                    res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp)
                                        
                else
                    printf("\n\tEl sistema existe como vapor sobrecalentado.")
                    printf("\n\tLa presión del sistema es %f",psis)
                    printf("\n\tLa presión de burbuja a t=%f K es %f",tsisK,pbur)
                    printf("\n\tLa presión de rocío a t=%f K es %f",tsisK,proc)                    
                    res=0
                end
            else
                printf("\nEl sistema existe como liquido subenfriado.")                
                printf("\n\tLa presión del sistema es %f",psis)
                printf("\n\tLa presión de burbuja a t=%f K es %f",tsisK,pbur)
                printf("\n\tLa presión de rocío a t=%f K es %f",tsisK,proc)
                res=0
            end
            
         elseif op_p==2
             tbur=vprbur; troc=vprroc
             
             if tsisK>tbur
                  if tsisK<troc
                     est_ini=valini(op_gid,tsisK,tbur,troc)
                     i=1 //contador del ciclo externo
                     
                     res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp)
                     
                  else
                    printf("\n\tEl sistema existe como vapor sobrecalentado.")
                    printf("\n\tLa temperatura del sistema es %f",tsisK)
                    printf("\n\tLa temperatura de burbuja a p=%f Kpa es %f",psis,tbur)
                    printf("\n\tLa temperatura de rocío a p=%f Kpa es %f",psis,troc)                    
                    res=0
                  end
             else                 
                printf("\nEl sistema existe como liquido subenfriado.")                
                printf("\n\tLa temperatura del sistema %f",tsisK)
                printf("\n\tLa temperatura de burbuja a p=%f Kpa es %f",psis,tbur)
                printf("\n\tLa temperatura de rocío a p=%f Kpa es %f",psis,troc)
                res=0
             end
         end    
    
    elseif op_gid==1
        //disp("op_p")
        //disp(op_p)
        
        lpar_act=lpk(3);        
        vcof=lpk(4);        
            
        if op_p==1            
            pbur=vprbur; 
            //disp("linea 81 vi, pbur")
            //disp(pbur)
            
            proc=vprroc; 
            //disp("linea 85 vi, proc")
            //disp(proc)
            
            //disp("linea 88 vi, psis")
            //disp(psis)
            
            if psis<pbur
                if psis>proc                    
                                        
                    est_ini=valini(op_gid,psis,pbur,proc,vcof)
                    i=1 //contador del ciclo externo
                    
                    res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,lpar_act)            
                else
                    printf("\n\tEl sistema existe como vapor sobrecalentado.")
                    printf("\n\tLa presión del sistema es %f",psis)
                    printf("\n\tLa presión de burbuja a t=%f K es %f",tsisK,pbur)
                    printf("\n\tLa presión de rocío a t=%f K es %f",tsisK,proc)                       
                    res=0
                end
            else
                printf("\nEl sistema existe como liquido subenfriado.")                
                printf("\n\tLa presión del sistema es %f",psis)
                printf("\n\tLa presión de burbuja a t=%f K es %f",tsisK,pbur)
                printf("\n\tLa presión de rocío a t=%f K es %f",tsisK,proc)                
                res=0
            end
            
         elseif op_p==2
            tbur=vprbur; troc=vprroc   
             
             if tsisK>tbur
                  if tsisK<troc
                     est_ini=valini(op_gid,tsisK,tbur,troc,vcof)
                     i=1 //contador del ciclo externo
                     
                     res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,lpar_act)
                                          
                  else       
                    printf("\n\tEl sistema existe como vapor sobrecalentado.")
                    printf("\n\tLa temperatura del sistema es %f",tsisK)
                    printf("\n\tLa temperatura de burbuja a p=%f Kpa es %f",psis,tbur)
                    printf("\n\tLa temperatura de rocío a p=%f Kpa es %f",psis,troc)                      
                    res=0
                  end
             else
                 printf("\nEl sistema existe como liquido subenfriado.")                
                 printf("\n\tLa temperatura del sistema %f",tsisK)
                 printf("\n\tLa temperatura de burbuja a p=%f Kpa es %f",psis,tbur)
                 printf("\n\tLa temperatura de rocío a p=%f Kpa es %f",psis,troc) 
                 res=0
             end
         end    
         
    elseif op_gid==2           
        lpar_act=lpk(3); vcof=lpk(4);
        //disp(varargin)
        opi=varargin(1); 
        opB=varargin(2)   
        lpar_phi=lpk(5); // disp(lpar_phi)       
        lpar_phi2=list(lpar_phi,opi,opB)       
        vphi=lpk(6);        
                            
        if op_p==1            
            pbur=vprbur; proc=vprroc
            
            if psis<pbur
                if psis>proc                    
                    est_ini=valini(op_gid,psis,pbur,proc,vcof,vphi)
                    i=1 //contador del ciclo externo
                    
                    res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,lpar_act,lpar_phi2)
                                        
                else
                    printf("\n\tEl sistema existe como vapor sobrecalentado.")
                    printf("\n\tLa presión del sistema es %f",psis)
                    printf("\n\tLa presión de burbuja a t=%f K es %f",tsisK,tbur)
                    printf("\n\tLa presión de rocío a t=%f K es %f",tsisK,troc) 
                    res=0
                end
            else
                printf("\nEl sistema existe como liquido subenfriado.")                
                printf("\n\tLa presión del sistema %f",psis)
                printf("\n\tLa presión de burbuja a t=%f K es %f",tsisK,pbur)
                printf("\n\tLa presión de rocío a t=%f K es %f",tsisK,proc) 
                res=0
            end
            
         elseif op_p==2
             tbur=vprbur; troc=vprroc
//             disp("linea 186 vi")
//             disp(tbur); disp(troc); disp(tsisK)
             if tsisK>tbur
                  
                  if tsisK<troc
                     
                     est_ini=valini(op_gid,tsisK,tbur,troc,vcof,vphi)
//                     disp("Estos son los valores estimados iniciales, linea 189 vi")
//                     disp(est_ini)
                     i=1 //contador del ciclo externo
                     
                     res=calc_int(op_gid,psis,tsisK,z,cat_mayor,est_ini,n,pathDir,imp,lpar_act,lpar_phi2)      
                     
                  else
                     printf("\n\tEl sistema existe como vapor sobrecalentado.")
                     printf("\n\tLa temperatura del sistema es %f",tsis)
                     printf("\n\tLa temperatura de burbuja a p=%f Kpa es %f",psis,tbur)
                     printf("\n\tLa temperatura de rocío a t=%f Kpa es %f",psis,troc)                          
                     res=0
                  end
             else
                 printf("\nEl sistema existe como liquido subenfriado.")                 
                 printf("\n\tLa temperatura del sistema es %f",tsis)
                 printf("\n\tLa temperatura de burbuja a p=%f Kpa es %f",psis,tbur)
                 printf("\n\tLa temperatura de rocío a p=%f Kpa es %f",psis,troc)       
                 res=0
             end
         end      
    end    
endfunction


function results=calc_int(op_gid,psis,tsisK,z,cat_mayor,estini,n,pathDir,imp,varargin)    
    
    chdir(pathDir)
    dir1=pathDir+"tsat_cal\fpres_vap.sci"; exec(dir1,-1)
    
    dir2=fullpath("..\..\Metodos numericos")
    //disp(dir3)
    dir2_1=dir2+"\rootSecantePlus2Ap2.sci"; exec(dir2_1,-1)   
    
    chdir(pathDir)
    dir3=pathDir+"opcionesK\imp_op_tab_Kcal.sce"; exec(dir3,-1)
    
    s1=size(z); col=s1(1,2)       
    delx=ones(1,col); dely=ones(1,col); delv=1
    delxg=norm(delx); delyg=ones(1,col);
    
    if op_gid==0 then                        
        psat=vpsat(tsisK,cat_mayor); //disp(tsisK); disp(tsisK-273.15); disp(Psat)
        i=1              
        tabx=zeros(1,n+2); taby=zeros(1,n+2); tabk=zeros(1,n+2)
            
        while delxg>0.0001 & delyg>0.0001 & delv>0.0001
           if i==1 then               
               K=psat./psis //tsisK está en K, se debe convertir a centigrados para los psat
               v=estini(1); delv=1;
               xnuevo=cx(z,K,v); delxg=1; ynuevo=K.*xnuevo; delyg=1
               xant=xnuevo(1,:); yant=ynuevo(1,:)
               tabx(i,:)=cat(2,i,v,xnuevo); taby(i,:)=cat(2,i,v,ynuevo); tabk(i,:)=cat(2,i,v,K)
                
           else
               K=psat/psis; //disp("Estos son los valores K"); 
               //disp(K)
               
               l1=list(fK,op_gid,K,z); tol=0.0001; imax=30;
               vri1=rootSecantePlus2A(v,l1,tol,imax,store=%T);
               s1=size(vri1)
               f1=s1(1,1)
               v1=vri1(f1,2);
               delv=abs(v1-v); v=v1;
               
               xnuevo=cx(z,K,v); //disp(xnuevo); disp(xant)
               delx=xnuevo-xant; 
               ynuevo=K.*xnuevo; //disp(ynuevo); disp(yant)
               dely=ynuevo-yant;
               delxg=norm(delx); delyg=norm(dely);
               xant=xnuevo(1,:); yant=ynuevo(1,:)
               tabx(i,:)=cat(2,i,v,xnuevo); taby(i,:)=cat(2,i,v,ynuevo); tabk(i,:)=cat(2,i,v,K)
           end           

           i=i+1 
           if i>50
               break
           end
        end        
        
        tab_gru=[tabx,taby,tabk]; op_imp=2; 
        car1="V"; car2_1="x"; car2_2="y"; car2_3="K"; car3="V"; nfile="\VapInst"; name="Vap Inst"

        imp_op_tab_Kcal(tab_gru,n,car1,car2_1,car2_2,car2_3,car3,pathDir,imp,nfile,name)   
        printf("\n") 
        
        results=list(v,xnuevo,ynuevo,K)
        
    elseif op_gid==1
        psat=vpsat(tsisK,cat_mayor); //disp(tsisK); disp(tsisK-273.15); disp(Psat)
        lpar_cat=varargin(1); opa=lpar_cat(1); prop=lpar_cat(2)// no debe eliminarse v o aij 
        //disp(opa); disp(prop)                
        i=1                     
        tabx=zeros(1,n+2); taby=zeros(1,n+2); tabk=zeros(1,n+2)  
        while delxg>0.0001 & delyg>0.0001 & delv>0.0001
           if i==1 then                              
               v=estini(1); delv=1; 
               coet=estini(2);
               //disp("Estas son las presiones de sat"); disp(Psat);
               //disp("Estos los coeficientes de actividad"); disp(coet)
               K=psat.*coet/psis //tsisK está en K, se debe convertir a centigrados para los psat
               //disp("linea 63, calc_int, Vaporz_ins.sce, K"); disp(K)
               xnuevo=cx(z,K,v); delxg=1; ynuevo=K.*xnuevo; delyg=1
               xant=xnuevo(1,:); yant=ynuevo(1,:)
               tabx(i,:)=cat(2,i,v,xnuevo); taby(i,:)=cat(2,i,v,ynuevo); tabk(i,:)=cat(2,i,v,K)
           else
               lpar_cat2=list(opa,prop,xant)
               //disp("linea 68 calc_int")
               //disp(psat)
               K=obtK(1,psis,tsisK,psat,n,pathDir,lpar_cat2)               
               //disp("linea 71, Vapaorz_ins.sce, K")
               //disp(K)
               l1=list(fK,op_gid,K,z); tol=0.0001; imax=30;
               vri1=rootSecantePlus2A(v,l1,tol,imax,store=%T);
               s1=size(vri1)
               f1=s1(1,1)
               v1=vri1(f1,2);
               delv=abs(v1-v); v=v1;
               
               xnuevo=cx(z,K,v); delx=xnuevo-xant; ynuevo=K.*xnuevo; dely=ynuevo-yant;
               delxg=norm(delx); delyg=norm(dely);
               xant=xnuevo(1,:); yant=ynuevo(1,:)
               tabx(i,:)=cat(2,i,v,xnuevo); taby(i,:)=cat(2,i,v,ynuevo); tabk(i,:)=cat(2,i,v,K)
           end           

           i=i+1 
           if i>50
               break
           end
        end
        
        tab_gru=[tabx,taby,tabk]; op_imp=2; 
        car1="V"; car2_1="x"; car2_2="y"; car2_3="K"; car3="V"; nfile="\VapInst"; name="Vap Inst"

        imp_op_tab_Kcal(tab_gru,n,car1,car2_1,car2_2,car2_3,car3,pathDir,imp,nfile,name)   
        printf("\n") 
        
        results=list(v,xnuevo,ynuevo,K)
                
    elseif op_gid==2
        psat=vpsat(tsisK,cat_mayor); //disp(tsisK); disp(tsisK-273.15); disp(Psat)
        //disp("varargin, linea 99 calc_int")
        //disp(varargin)
        lpar_cat=varargin(1); opa=lpar_cat(1); prop=lpar_cat(2)
        lpar_phi=varargin(2); B=lpar_phi(1); opi=lpar_phi(2); opB=lpar_phi(3)        
        
        tabx=zeros(1,n+2); taby=zeros(1,n+2); tabk=zeros(1,n+2) 
        i=1                        
        while delxg>0.0001 & delyg>0.0001 & delv>0.0001
           if i==1 then                              
               v=estini(1); delv=1; 
               coet=estini(2); phi=estini(3)
//               printf("linea 104")
//               printf("v"); disp(v); 
               //printf("coet"); disp(coet); printf("phi"); disp(phi)
               
               K=psat.*coet./(phi*psis) //tsisK está en K, se debe convertir a centigrados para los psat
               
               xnuevo=cx(z,K,v);
               //printf("linea 110, xnuevo"); disp(xnuevo)
               
               delxg=1;
               
               ynuevo=K.*xnuevo; delyg=1
               //printf("ynuevo"); disp(ynuevo)
               
               xant=xnuevo(1,:); yant=ynuevo(1,:)
               //printf("linea 23, K, calc_int")
               //disp(K)  
               
               tabx(i,:)=cat(2,i,v,xnuevo); taby(i,:)=cat(2,i,v,ynuevo); tabk(i,:)=cat(2,i,v,K)
//               disp("linea 146 calc_int")
//               disp(tabx); disp(taby); disp(tabk)
           else
//               printf("linea 149 calc_int")
//               disp(xant); disp(xnuevo); disp(yant); disp(ynuevo)
               //printf("iteracion %d, linea 122 calc_int",i)
               lpar_cat2=list(opa,prop,xant)
               lpar_phi2=list(cat_mayor,B,opi,opB,yant)
               //disp(psis); disp(tsisK); disp(Psat); disp(lpar_cat2); disp(lpar_phi2)
               
               K=obtK(2,psis,tsisK,psat,n,pathDir,lpar_cat2,lpar_phi2)
               //printf("linea 128, K, z, op_gid, v")
               //disp(K); disp(z); disp(op_gid); disp(v)
               
               l1=list(fK,op_gid,K,z); tol=0.0001; imax=30;
               vri1=rootSecantePlus2A(v,l1,tol,imax,store=%T);
               s1=size(vri1)
               f1=s1(1,1)
               v1=vri1(f1,2);
               delv=abs(v1-v); v=v1;
               
               xnuevo=cx(z,K,v); delx=xnuevo-xant; ynuevo=K.*xnuevo; dely=ynuevo-yant;
               delxg=norm(delx); delyg=norm(dely);
               xant=xnuevo(1,:); yant=ynuevo(1,:)
               tabx(i,:)=cat(2,i,v,xnuevo); taby(i,:)=cat(2,i,v,ynuevo); tabk(i,:)=cat(2,i,v,K)
//               disp("linea 146 calc_int")
//               disp(tabx); disp(taby); disp(tabk)               
           end           

           i=i+1 
           if i>50
               break
           end
           
        end
//        printf("linea 181")
//        disp(tabx); disp(taby); disp(tabk)               

        tab_gru=list(tabx,taby,tabk); op_imp=3; 
        car1="V"; car2_1="x"; car2_2="y"; car2_3="K"; car3="V"; nfile="\VapInst"; name="Vap Inst"
        
        imp_op_tab_Kcal(tab_gru,n,car1,car2_1,car2_2,car2_3,car3,pathDir,imp,nfile,name)  
        printf("\n") 
        
        results=list(v,xnuevo,ynuevo,K)
    end
endfunction
