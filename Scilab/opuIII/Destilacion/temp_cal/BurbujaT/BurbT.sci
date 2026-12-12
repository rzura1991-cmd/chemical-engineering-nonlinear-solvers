
funcprot(0)

function funct=te2(tpr,cx,pt,cof,phicf,cat_mayor,n,pathDir) 

    //disp(cx); disp(cof); disp(phicf); disp(tpr); disp(pathDir)
    dir1=pathDir+"\tsat_cal\fpres_vap.sci"; exec(dir1,-1)
    
    sum1=zeros(1,n); presat=zeros(1,n)
    for i=1:n
        presat(1,i)=Psat(tpr,cat_mayor(i))
        sum1(1,i)=cx(1,i)*cof(1,i)*presat(1,i)/phicf(1,i)
    end    
    sum2=sum(sum1)    
    
    //disp(presat)
//    mte=zeros(1,2*n); ote=zeros(1,2*n+1); qte=zeros(1,n+2)   
//    mte=cat(2,cof,presat); printf("linea 13 te2"); disp(mte)
//    ote=cat(2,phicf,sum2,sum1); printf("linea 14 te2"); disp(ote)
////    printf("\n\n")
//    printf("x te2"); disp(x); disp(cof); disp(presat); disp(phicf); //printf("funct %f", sum2)
//    printf("\n\n")
//   
    funct=-pt+sum2
    
//    qte=cat(2,x,funct,pt); printf("linea 21"); disp(qte)
////    printf("\n\n")
//    printf("funct %f", funct)
//    printf("\n\n")
endfunction


function catalog=yBurbt(cx,p,cat_mayor,opa,prop,op_gid,pathDir,n,imp,varargin)
    
    //disp(cat_mayor)
    dir1=pathDir+"cons_no_id"; //printf(dir1)
    //printf("\n\nlinea 4, yBurbt, BurbT");
    chdir(dir1)    
    dir1_1=fullpath('coac.sci'); //disp(dir1_1)
    exec(dir1_1,-1)
    
    dir2=pathDir+"cons_no_id"; chdir(dir2)
    dir2_1=fullpath('phiCM.sce'); exec(dir2_1,-1)
    //disp(dir2_1)
    
    chdir(pathDir)
    dir3=fullpath("..\..\\Metodos numericos")
    //disp(dir3)
    dir3_1=dir3+"\\rootSecantePlus2Ap2.sci"; exec(dir3_1,-1)
    //disp(dir3_1)
        
    dir4=pathDir+"tsat_cal"; chdir(dir4)
    dir4_1=fullpath('fpres_vap.sci'); exec(dir4_1,-1)   
    dir4_2=fullpath('cpre_ing.sce'); exec(dir4_2,-1)   
    
    dir5=pathDir+"opcionesK"; chdir(dir5)
    dir5_1=fullpath('imp_op_tab.sce'); exec(dir5_1,-1)    
    dir5_2=dir5+"\imp_op_tabN.sci"; exec(dir5_2,-1)
    
    //disp(cat_mayor)
    for i=1:n
        tsat(i)=t_pv(p,cat_mayor(i)) 

        //disp("linea 16 BurbT, tsat") ; disp(tsat(i)) 
    end
    
//    disp("linea 30, tsat BurbT")
//    disp(tsat)
    t0=0    
    for i=1:n
       t0=t0+cx(i)*tsat(i)       
       //disp("linea 22 BurbT, t0 sumatoria") ;disp(t0)
    end    
    
    
    //condiciones iniciales en grados centigrados
    t0K=t0 //+273.15
    //printf("\nlinea 30 BurbT, t0K="); disp(t0K)
    
    cof=zeros(1,n); phicf=zeros(1,n); ps=zeros(1,n); y=zeros(1,n)
    
    for i=1:n
        cof(1,i)=1.0000001
        phicf(1,i)=1.0000001      
                
        ps(i)=Psat(t0K,cat_mayor(i)) 
        y(i)=1/n
    end
    
//    disp("linea 58 ps BurbT")
//    disp(ps)
    
    coetma1=zeros(1,n); coetma2=zeros(1,n)
    for i=1:2
        if i==1
            coetma1(1,i)=1
            coetma2(1,i)=1

        elseif i==2
            coetma1(1,i)=t0K 
            coetma2(1,i)=t0K
        end        
    end
    
    coetma1(1,3:2+n)=y; coetma2(1,3:2+n)=ps
    
    //tomando en cuenta el diagrama de van ness para dew T (aplicando el método de
    //Newton una vez en lugar de calcular una vez Pj)
    
    //IMPORTANTE: LA FUNCTION DE CALCULO DE COEFICIENTES DE FUGACIDAD UTILIZA BARES COMO UNIDADES DE PRESIÓN
    //phiM1=phicf(1,1); phiM2=phicf(1,2); phiM3=phicf(1,3); phiM4=phicf(1,4)
    
    
    if op_gid~=0
        cof=coac(opa,prop,t0K,cx,n,pathDir);         
    end
//    disp("linea 84, BurbT, cof")
//    disp(cof)
//    disp("linea 66 BurbT, cof, opa, prop, t0K, x, n, pathDir")
//    disp(cof); 
//    disp(opa); disp(prop); disp(t0K); disp(cx); disp(n); disp(pathDir)
//    
    coetma3=zeros(1,n); coetma4=zeros(1,n)

    for i=1:2
        if i==1
            coetma3(1,i)=1
            coetma4(1,i)=1

        elseif i==2
            coetma3(1,i)=t0K 
            coetma4(1,i)=t0K
        end        
    end
    //coet1=cof(1,1); coet2=cof(1,2); coet3=cof(1,3); coet4=cof(1,4) 
  
    coetma3(1,3:2+n)=cof; coetma4(1,3:2+n)=phicf
//    printf("linea 101: x,p,cof,phicf,n")
    //disp(cx);
    // disp(p);
    // disp(cof);
    // disp(phicf); disp(n); 
    //disp(cat_mayor);

    l=list(te2,cx,p,cof,phicf,cat_mayor,n,pathDir) 
    
  //  f1=te2(t0K,cx,p,cof,phicf,cat_mayor,n,pathDir); disp(f1)
    
//    printf("\nx,p,cof,phicf,cat_mayor,n")
//    disp(x); disp(p); disp(cof); disp(phicf); disp(cat_mayor); disp(n)
    
    //printf("yBurbt, linea 107, t0K es %9.8f",t0K)
    vri=rootSecantePlus2A(t0K,l,0.001,2,store=%T); vri2=vri(:,:)
    //disp(vri)
    s1=size(vri)
    f1=s1(1,1)
    tK1=vri(f1,2)
//    disp(vri)
    
//    disp("linea 118 BurbT, tK0, tK1"); disp(t0K); disp(tK1)
    //disp(phicf); disp(n); disp(pathDir); 
//    disp(cat_mayor)
       
    delt=3
    imaxt=35
    it=1
    //disp(tK1)    

    while(delt>0.0001)
                
        //LA FORMULA DE ANTOINE UTILIZA KPa
        //p1s=P(tK1,vc1); p2s=P(tK1,vc2); p3s=P(tK1,vc3); p4s=P(tK1,vc4); ps=[p1s,p2s,p3s,p4s];  
        
        for i=1:n
            ps(i)=Psat(tK1,cat_mayor(i)) 
        end
        
        coetg2(it,3:2+n)=ps
                
        imaxc=40
        
        yte=zeros(1,n);
        for i=1:n    
            yte(i)=cx(1,i)*cof(1,i)*Psat(tK1,cat_mayor(i))/(phicf(1,i)*p)
        end
        sumat=sum(yte)
        
        for i=1:n
            yte(i)=yte(i)/sumat
        end
        clear y; y=yte
        clear yte
        
        coetg1(it,3:2+n)=y;       
        
        //para el sistema de n-hecano(1)/etanol(2)/metilciclopentano(3)/benceno(4)
        p0phi=p/100 //la funcion de phi2CMA trabajo con bares para las unidades de presión 
        //p0phi=p*1.01325
        
        if op_gid~=0
            cof=coac(opa,prop,tK1,cx,n,pathDir);             
            
            if op_gid==2            
                B=varargin(1); opi=varargin(2); opB=varargin(3);
                phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);             
            end
        end
        
        coetg3(it,3:2+n)=cof
        coetg4(it,3:2+n)=phicf
     
        for i=1:2
            if i==1 then                
                coetg1(it,i)=it+1
                coetg2(it,i)=it+1
                coetg3(it,i)=it+1
                coetg4(it,i)=it+1

            elseif i==2 then
                coetg1(it,i)=tK1 
                coetg2(it,i)=tK1
                coetg3(it,i)=tK1 
                coetg4(it,i)=tK1
            end        
        end 
        
        l=list(te2,cx,p,cof,phicf,cat_mayor,n,pathDir); 
        vri=rootSecantePlus2A(tK1,l,0.001,2,store=%T); vri2=cat(1,vri2,vri)
        //disp(vri)
        s1=size(vri)
        f1=s1(1,1)
        tK1p=vri(f1,2); 
        delt=abs(tK1p-tK1); tK1=tK1p        
        
        it=it+1
        
        if it>imaxt
            break
        end
    end

    //disp(cof)
    p0phi=p/100
    if op_gid~=0
        cof=coac(opa,prop,tK1,cx,n,pathDir); 
        
        if op_gid==2
            B=varargin(1); opi=varargin(2); opB=varargin(3);
            phicf=phiCM(tK1,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);      
        end       
    end    
    sc2=size(coetg1);

    filsc2=sc2(1,1); colsc2=sc2(1,2);
    coetf1(1,1:colsc2)=coetma1; coetf2(1,1:colsc2)=coetma2; coetf3(1,1:colsc2)=coetma3; coetf4(1,1:colsc2)=coetma4;           
    coetf1(2:filsc2+1,1:colsc2)=coetg1; coetf2(2:filsc2+1,1:colsc2)=coetg2
    coetf3(2:filsc2+1,1:colsc2)=coetg3; coetf4(2:filsc2+1,1:colsc2)=coetg4
          
    sc4=size(coetf1); fil4=sc4(1,1); 
    //disp("linea 184, BurbT, cof"); disp(cof)
    coetf3(fil4,3:2+n)=cof; coetf4(fil4,3:2+n)=phicf; 
        
    t=coetf1(fil4,2); y1=coetf1(fil4,3)   
    
//    printf("linea 225, BurbT %f",t)

        
    coetf_gru=list(coetf1,coetf2,coetf3,coetf4)
    car1="T"; car2="y"; car3="Tem"; nfile="\\BurbujaT"; name="Burbuja T"
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)     
    imp_op_tabN(vri2,imp,name,nfile)

    catalog=list("burbuja",p,t,cx,y,cof,phicf)
endfunction

