
function funct=te2(tpr,y,pt,cof,phicf,cat_mayor,n,pathDir)
    
    dir3=pathDir+"tsat_cal"; chdir(dir3)  
    dir3_1=dir3+"fpres_vap.sci"
    
    sumte=zeros(1,n); presat=zeros(1,n)   
    for i=1:n
        presat(1,i)=Psat(tpr,cat_mayor(i))
        
        sumte(1,i)=y(1,i)*phicf(1,i)/(cof(1,i)*presat(1,i))
    end   
    sum2=sum(sumte) 
    
//    m1=cat(1,y,phicf,cof)
//    m2=cat(1,sum2)
//    disp(m1)
//    disp(m2)    
    
    funct=-pt+1/sum2
         
endfunction


function catalog=xRot(y,p,cat_mayor,opa,prop,op_gid,pathDir,n,imp,varargin)

    dir1=pathDir+"\cons_no_id"; chdir(dir1);
    dir1_1=dir1+"\coac.sci"; exec(dir1_1,-1)
    dir1_2=dir1+"\phiCM.sce"; exec(dir1_2,-1)
    
    dir2=pathDir+"\tsat_cal"; chdir(dir2)
    dir2_1=dir2+"\fpres_vap.sci"; exec(dir2_1,-1)
    
    chdir(pathDir)
    dir3=fullpath("..\..\Metodos numericos"); chdir(dir3)  
    dir3_1=dir3+"\rootSecantePlus2Ap2.sci"; exec(dir3_1,-1)
     
    dir4=pathDir+"\opcionesK"; chdir(dir4)  
    dir4_1=dir4+"\imp_op_tab.sce"; exec(dir4_1,-1)
    dir4_2=dir4+"\imp_op_tabN.sci"; exec(dir4_2,-1)
    
    tsat=zeros(1,n)
//    printf("Primer uso del método de la secante, t_pv en Rot2")
    for i=1:n
        tsat(1,i)=t_pv(p,cat_mayor(i)) 
    end
                   
    t0=0    
    for i=1:n
       t0=t0+y(1,i)*tsat(1,i)
    end
    
    t0K=t0 //273.15    
//    disp("linea 30, baterias_pruebas_vap_Rt")
//    disp(t0K)
    cof=zeros(1,n); phicf=zeros(1,n); ps=zeros(1,n); cx=zeros(1,n); 
    
    d1=1/n; d2=d1*(10^7); d3=int(d2); d4=d3/(10^7) 
                        
    cof(1,:)=1.0000001
    phicf(1,:)=1.0000001 
    cx(1,:)=d4
    //disp(x)
    
    for i=1:n
        ps(1,i)=Psat(t0K,cat_mayor(i))         
    end
//    printf("linea 44 Rot version 12")
//    disp(ps)
    
    coetma1=zeros(3,n+2); coetma2=zeros(3,n+2); 
    coetma3=zeros(3,n+2); coetma4=zeros(3,n+2)
    
    for j=1:n
        if j==1
            coetma1(1,j)=1; coetma2(1,j)=1; coetma3(1,j)=1; coetma4(1,j)=1

        elseif j==2
            coetma1(1,j)=t0K; coetma2(1,j)=t0K; coetma3(1,j)=t0K; coetma4(1,j)=t0K    
        end
    end
            
    coetma1(1,3:n+2)=cx(1,:); coetma2(1,3:n+2)=ps(1,:); coetma3(1,3:n+2)=cof(1,:); coetma4(1,3:n+2)=phicf(1,:)                    
//    printf("\nSegundo uso del método de la secante, Rot2, te2")
    l=list(te2,y,p,cof,phicf,cat_mayor,n,pathDir)
    vri=rootSecantePlus2A(t0K,l,0.001,2,store=%T); vri2=vri(:,:)
    s1=size(vri)
    f1=s1(1,1)
    tK1=vri(f1,2);     
    
//    printf("linea 59 t"); disp(tK1)
//    
    ps=zeros(1,n)
    for i=1:n  
        ps(1,i)=Psat(tK1,cat_mayor(i))      
    end
    
//    printf("linea 74 Rot version 12")
//    disp(ps)       
     
    p0phi=p/100
    if op_gid==2 
        B=varargin(1); opi=varargin(2); opB=varargin(3);
        phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);                     
    end
    
    xte=zeros(1,n);    
    for i=1:n
        xte(1,i)=y(1,i)*phicf(1,i)*p/(cof(1,i)*ps(1,i)) 
    end

    sumat=sum(xte)    
    for i=1:n
        xte(1,i)=xte(1,i)/sumat    
    end
    clear cx; cx(1,:)=xte(1,:); //printf("linea 78, Rot2"); disp(x)
    
    for j=1:2
        if j==1                
            coetma1(2,j)=2; coetma2(2,j)=2; coetma3(2,j)=2; coetma4(2,j)=2
    
        elseif j==2
            coetma1(2,j)=tK1; coetma2(2,j)=tK1; coetma3(2,j)=tK1; coetma4(2,j)=tK1    
        end
    end
            
    coetma1(2,3:n+2)=cx(1,:); coetma2(2,3:n+2)=ps(1,:); 
    coetma3(2,3:n+2)=cof(1,:); coetma4(2,3:n+2)=phicf(1,:) 
            
    if op_gid~=0
        cofp=coac(opa,prop,tK1,cx,n,pathDir); 
    else
        cofp=cof(1,:)
    end
//    printf("linea 98, cofp, ps"); disp(cofp); disp(ps); disp(phicf)
//    disp(cat_mayor); disp(tK1)
    
//    printf("Tercer uso del método de la secante, Rot2, te2")
    l=list(te2,y,p,cofp,phicf,cat_mayor,n,pathDir) 
    vri=rootSecantePlus2A(tK1,l,0.001,2,store=%T); vri2=cat(1,vri2,vri)
    s1=size(vri)
    f1=s1(1,1)
    tK1p=vri(f1,2); 
//    printf("linea 115 tK1p")
//    disp(tK1p)
    delt=abs(tK1p-tK1); tK1=tK1p 
        
    delcoet=zeros(1,n)
    
    for i=1:n
        delcoet(1,i)=abs(cof(1,i)-cofp(1,i))    
    end
    
    for j=1:2
        if j==1                
            coetma1(3,j)=3; coetma2(3,j)=3; coetma3(3,j)=3; coetma4(3,j)=3

        elseif j==2
            coetma1(3,j)=tK1; coetma2(3,j)=tK1; coetma3(3,j)=tK1; coetma4(3,j)=tK1    
        end
    end
        
    coetma1(3,3:n+2)=cx(1,:); coetma2(3,3:n+2)=ps(1,:); 
    coetma3(3,3:n+2)=cofp(1,:); coetma4(3,3:n+2)=phicf(1,:) 
        
    delc=norm(delcoet)    
    cof=cofp(1,:)    
    
    it=1
    imaxt=60
    
    coetm1=zeros(1,n+2); coetm2=zeros(1,n+2); coetm3=zeros(1,n+2); coetm4=zeros(1,n+2)

    while(delt>1E-6)
        
        p0phi=p/100 
        
        if op_gid==2 
            B=varargin(1); opi=varargin(2); opB=varargin(3);
            phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);                     
        end
        
        for i=1:n
            ps(1,i)=Psat(tK1,cat_mayor(i)) 
        end
        
        imaxc=20
        it2=1
        delc=1
        
        coetg1=zeros(1,n+2); coetg2=zeros(1,n+2); coetg3=zeros(1,n+2); coetg4=zeros(1,n+2) 

        while delc>0.001
            
            xte=zeros(1,n); 
        
            for i=1:n
                xte(1,i)=y(1,i)*phicf(1,i)*p/(cof(1,i)*ps(1,i))
            end
            
            sumat=sum(xte)    
            
            for i=1:n
                xte(1,i)=xte(1,i)/sumat
            end
            clear cx; cx(1,:)=xte(1,:)
            
            if op_gid~=0
                cofp=coac(opa,prop,tK1,cx,n,pathDir);      
            else
                cofp=cof
            end
                                        
            for i=1:n
                delcoet(i)=abs(cof(1,i)-cofp(1,i))
            end
               
            delc=norm(delcoet); 
       
            cof=cofp(1,:)
            
            coetg1t=zeros(1,n+2); coetg2t=zeros(1,n+2); coetg3t=zeros(n+2); coetg4t=zeros(n+2)
            
            for i=1:n+2
                if it2==1
                    if i==1
                        coetg1(1,i)=it2+1; coetg2(1,i)=it2+1; coetg3(1,i)=it2+1; coetg4(1,i)=it2+1
                        
                    elseif i==2
                        coetg1(1,i)=tK1; coetg2(1,i)=tK1; coetg3(1,i)=tK1; coetg4(1,i)=tK1  
                    end
                elseif it2>1
                    if i==1
                        coetg1t(1,i)=it2+1; coetg2t(1,i)=it2+1; coetg3t(1,i)=it2+1; coetg4t(1,i)=it2+1

                    elseif i==2
                        coetg1t(1,i)=tK1; coetg2t(1,i)=tK1; coetg3t(1,i)=tK1; coetg4t(1,i)=tK1 
                    end
                end
            end
            
            if it2==1
                coetg1(1,3:2+n)=cx(1,:); coetg2(1,3:2+n)=ps(1,:); coetg3(1,3:2+n)=cof(1,:); coetg4(1,3:2+n)=phicf(1,:)   
            
            elseif it2>1                                           
                coetg1t(1,3:2+n)=cx(1,:); coetg2t(1,3:2+n)=ps(1,:); coetg3t(1,3:2+n)=cof(1,:); coetg4t(1,3:2+n)=phicf(1,:)                                    
                coetg1=cat(1,coetg1,coetg1t); coetg2=cat(1,coetg2,coetg2t)
                coetg3=cat(1,coetg3,coetg3t); coetg4=cat(1,coetg4,coetg4t)
            end
                    
            it2=it2+1
            if(it2>imaxc)
               break                        
            end
        end
        
        sc1=size(coetg1); fsc1=sc1(1,1)        
        
        if fsc1==1            
            coetm1t=zeros(1,n+2); coetm2t=zeros(1,n+2); coetm3t=zeros(1,n+2); coetm4t=zeros(1,n+2);
            
            for i=1:n+2
                if it==1
                    if i==1
                        coetm1(1,i)=it+4; coetm2(1,i)=it+4; coetm3(1,i)=it+4; coetm4(1,i)=it+4
                        
                    elseif i==2
                        coetm1(1,i)=tK1; coetm2(1,i)=tK1; coetm3(1,i)=tK1; coetm4(1,i)=tK1
                    end
              
                elseif it>1
                    if i==1
                        coetm1t(1,i)=it+4; coetm2t(1,i)=it+4; coetm3t(1,i)=it+4; coetm4t(1,i)=it+4

                    elseif i==2
                        coetm1t(1,i)=tK1; coetm2t(1,i)=tK1; coetm3t(1,i)=tK1; coetm4t(1,i)=tK1      
                    end
                end
            end
           
            coetg1=coetg1(1,3:n+2); coetg2=coetg2(1,3:n+2)
            coetg3=coetg3(1,3:n+2); coetg4=coetg4(1,3:n+2)
                        
        elseif fsc1>=2                           
            coetm1t=zeros(1,n+2); coetm2t=zeros(1,n+2); coetm3t=zeros(1,n+2); coetm4t=zeros(1,n+2);
            
            for i=1:n+2
                if it==1    
                    if i==1
                        coetm1(1,i)=it+4; coetm2(1,i)=it+4; coetm3(1,i)=it+4; coetm4(1,i)=it+4

                    elseif i==2
                        coetm1(1,i)=tK1; coetm2(1,i)=tK1; coetm3(1,i)=tK1; coetm4(1,i)=tK1
                    end
                                                                                        
                elseif it>0
                    if i==1
                        coetm1t(1,i)=it+4; coetm2t(1,i)=it+4; coetm3t(1,i)=it+4; coetm4t(1,i)=it+4

                    elseif i==2
                        coetm1t(1,i)=tK1; coetm2t(1,i)=tK1; coetm3t(1,i)=tK1; coetm4t(1,i)=tK1             
                    end
                end
            end
            
            coetg1=coetg1(fsc1,3:n+2); coetg2=coetg2(fsc1,3:n+2)
            coetg3=coetg3(fsc1,3:n+2); coetg4=coetg4(fsc1,3:n+2)
        end
                    
        if it==1
            coetm1(1,3:2+n)=coetg1(1,:); coetm2(1,3:2+n)=coetg2(1,:); 
            coetm3(1,3:2+n)=coetg3(1,:); coetm4(1,3:2+n)=coetg4(1,:); 
                      
        elseif it>=2
            coetm1t(1,3:2+n)=coetg1(1,:); 
            coetm2t(1,3:2+n)=coetg2(1,:); coetm3t(1,3:2+n)=coetg3(1,:); coetm4t(1,3:2+n)=coetg4(1,:);   
            coetm1=cat(1,coetm1,coetm1t); coetm2=cat(1,coetm2,coetm2t)
            coetm3=cat(1,coetm3,coetm3t); coetm4=cat(1,coetm4,coetm4t)
        end
        
        //printf("Cuarto uso del método de la secante, Rot2, te2")
        l=list(te2,y,p,cof,phicf,cat_mayor,n,pathDir) 
        vri=rootSecantePlus2A(tK1,l,0.001,2,store=%T); vri2=cat(1,vri2,vri)
        s1=size(vri)
        f1=s1(1,1)
        tK1p=vri(f1,2); 
        delt=abs(tK1p-tK1); tK1=tK1p         
        
        it=it+1
        if(it>imaxt)
            break
        end        
    end
                
    p0phi=p/100
    
    if op_gid~=1
        cof=coac(opa,prop,tK1,cx,n,pathDir);
            
        if op_gid==2
            phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);    
        end
    end
    
    sc3=size(coetm1); fsc3=sc3(1,1)        
    
    if fsc3==1
        coetf1=zeros(4,n+2); coetf2=zeros(4,n+2); 
        coetf3=zeros(4,n+2); coetf4=zeros(4,n+2);
        
        coetf1(1:3,1:n+2)=coetma1(:,:); coetf2(1:3,1:n+2)=coetma2(:,:)
        coetf3(1:3,1:n+2)=coetma3(:,:); coetf4(1:3,1:n+2)=coetma4(:,:)

        coetf1(4,1:n+2)=coetm1(:,:); coetf2(4,1:n+2)=coetm2(:,:);
        coetf3(4,1:n+2)=coetm3(:,:); coetf4(4,1:n+2)=coetm4(:,:);
                                
        //disp(coetf1(4,2))
        if coetf1(4,2)==0    
            t=coetf1(3,2); //disp(t)
            coetf3(3,3:2+n)=cof(1,:); coetf4(3,3:2+n)=phicf(1,:); 
        else
            t=coetf1(4,2); //disp(t)
            coetf3(4,3:2+n)=cof(1,:); coetf4(4,3:2+n)=phicf(1,:); 
        end           
        
    elseif fsc3>=2        
        coetf1=zeros(fsc3+3,n+2); coetf2=zeros(fsc3+3,n+2); 
        coetf3=zeros(fsc3+3,n+2); coetf4=zeros(fsc3+3,n+2);     
    
        coetf1(1:3,1:n+2)=coetma1(:,:); coetf1(4:fsc3+3,1:n+2)=coetm1(:,:); 
        coetf2(1:3,1:n+2)=coetma2(:,:); coetf2(4:fsc3+3,1:n+2)=coetm2(:,:);    
        coetf3(1:3,1:n+2)=coetma3(:,:); coetf3(4:fsc3+3,1:n+2)=coetm3(:,:); 
        coetf4(1:3,1:n+2)=coetma4(:,:); coetf4(4:fsc3+3,1:n+2)=coetm4(:,:);    
    
        sc4=size(coetf1); fsc4=sc4(1,1)
        
        coetf4(fsc4,3:2+n)=phicf(1,:);     
        
        
        //disp(coetf1(fsc4,2))
        if coetf1(fsc4,2)==0    
            t=coetf1(fsc4-1,2); //disp(t)
            coetf3(fsc4-1,3:2+n)=cof(1,:); coetf4(fsc4-1,3:2+n)=phicf(1,:); 
        else
            t=coetf1(fsc4,2); //disp(t)
            coetf3(fsc4,3:2+n)=cof(1,:); coetf4(fsc4,3:2+n)=phicf(1,:); 
        end 
                
    end 
    //disp(coetf1)
    coetf_gru=list(coetf1,coetf2,coetf3,coetf4)

    car1="T"; car2="x"; car3="Tem"; nfile="\\RocioT"; name="Rocio T"
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)    
    imp_op_tabN(vri2,imp,name,nfile)
    catalog=list("rocio",p,t,cx,y,cof,phicf)

endfunction

