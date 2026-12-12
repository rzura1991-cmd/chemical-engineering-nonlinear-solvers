
function pt=pres(x,tpr,cof,phicf,cat_mayor,n)    

    p_par=zeros(1,n);
    for i=1:n        
        p_par(i)=x(1,i)*cof(1,i)*Psat(tpr,cat_mayor(i))/phicf(1,i)
    end    
    pt=sum(p_par)
           
endfunction

function catalog=yBurbp(x,t,cat_mayor,opa,prop,op_gid,pathDir,n,imp,varargin)
    
//    disp("linea 3 yBurbp x, t, opa, prop, op_gid, n, imp");
//    disp(x); disp(t); disp(opa); disp(prop); disp(op_gid)
//    disp(n); disp("Este es imp"); disp(imp)
    
    dir1=pathDir+"cons_no_id"; chdir(dir1)
    dir1_1=fullpath('coac.sci'); exec(dir1_1,-1)
            
    dir2=pathDir+"cons_no_id"; chdir(dir2)
    dir2_1=fullpath('phiCM.sce'); exec(dir2_1,-1)
       
    dir3=pathDir+"tsat_cal"; chdir(dir3)
    dir3_1=fullpath('fpres_vap.sci'); exec(dir3_1,-1)  
    dir3_2=fullpath('cpre_ing.sce'); exec(dir3_2,-1)   
    
    dir4=pathDir+"opcionesK"; chdir(dir4)
    dir4_1=fullpath('imp_op_tab.sce'); exec(dir4_1,-1)  
    
    //disp("linea 12 BurP, cat_mayor")
    //disp(cat_mayor)
    
    tK=t //+273.15
    
    //disp("linea 11, opa, prop, tK, x, n, pathDir")
    //disp(opa); disp(prop); disp(tK); disp(x); disp(pathDir)
        
    for i=1:n   
        cof(1,i)=1.0000001
        phicf(1,i)=1.0000001    
        ps(1,i)=Psat(tK,cat_mayor(i))         
        y(1,i)=1/n
        
    end    
    
    if op_gid~=0
        cof=coac(opa,prop,tK,x,n,pathDir);                 
    end            
    
    //disp("linea 21 BurbP, x, tK, cof, phicf, vant, n")
    //disp(x); disp(tK); disp(cof); disp(phicf); disp(vant); disp(n)
    p0=pres(x,tK,cof,phicf,cat_mayor,n)
    
    coetma1=zeros(1,n); coetma2=zeros(1,n); coetma3=zeros(1,n); coetma4=zeros(1,n)
    for i=1:2
        if i==1
            coetma1(1,i)=1
            coetma2(1,i)=1
            coetma3(1,i)=1
            coetma4(1,i)=1

        elseif i==2
            coetma1(1,i)=p0 
            coetma2(1,i)=p0
            coetma3(1,i)=p0 
            coetma4(1,i)=p0
        end        
    end    
    coetma1(1,3:2+n)=y; coetma2(1,3:2+n)=ps; coetma3(1,3:2+n)=cof; coetma4(1,3:2+n)=phicf    
    
    delp=3
    
    imaxp=40
    
    ip=1
    while delp>0.000001
        
        yte=zeros(1,n);
        for i=1:n
            yte(1,i)=x(1,i)*cof(1,i)*ps(1,i)/(phicf(1,i)*p0)
        end
        sumat=sum(yte)
        
        for i=1:n
            yte(1,i)=yte(1,i)/sumat
        end
        clear y; y=yte
        clear yte
        
        p0phi=p0/100
        
        if op_gid==2
            B=varargin(1); opi=varargin(2); opB=varargin(3);
            phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);             
        end
        
        p0p=pres(x,tK,cof,phicf,cat_mayor,n)       
           
        delp=abs(p0p-p0); p0=p0p
        
        for i=1:2
            if i==1
                coetg1(ip,i)=ip+1
                coetg2(ip,i)=ip+1
                coetg3(ip,i)=ip+1
                coetg4(ip,i)=ip+1

            elseif i==2
                coetg1(ip,i)=p0 
                coetg2(ip,i)=p0
                coetg3(ip,i)=p0 
                coetg4(ip,i)=p0
            end        
        end        
        coetg1(ip,3:2+n)=y; coetg2(ip,3:2+n)=ps; coetg3(ip,3:2+n)=cof; coetg4(ip,3:2+n)=phicf    
         
        ip=ip+1
        
        if ip>imaxp
            break
        end        
    end 
    
    p0phi=p0/100
    if op_gid==2
        B=varargin(1); opi=varargin(2); opB=varargin(3);
        phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);             
    end    
          
    sc1=size(coetg1); filsc1=sc1(1,1); colsc1=sc1(1,2)
    coetf1(1,1:colsc1)=coetma1; coetf1(2:filsc1+1,1:colsc1)=coetg1; 
    coetf2(1,1:colsc1)=coetma2; coetf2(2:filsc1+1,1:colsc1)=coetg2    
    coetf3(1,1:colsc1)=coetma3; coetf3(2:filsc1+1,1:colsc1)=coetg3; 
    coetf4(1,1:colsc1)=coetma4; coetf4(2:filsc1+1,1:colsc1)=coetg4    
    
    sc4=size(coetf1); fil4=sc4(1,1); 
    coetf4(fil4,3:2+n)=phicf; 
    
    
    coetf_gru=list(coetf1,coetf2,coetf3,coetf4)
    car1="P"; car2="y"; car3="Pre"; nfile="\\BurbujaP"; name="Burbuja P"
    
//    disp("Linea 133 Este es imp"); disp(imp)
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)     
    
    catalog=list("burbuja",p0,tK,x,y,cof,phicf)
endfunction
