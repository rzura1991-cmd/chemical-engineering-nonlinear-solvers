function fun=P(t,vc)
    vpa=vc(1,1);vpb=vc(1,2);vpc=vc(1,3)
    fun=exp(vpa-vpb/(t+vpc))
endfunction

function pt=pres(x,tpr,cof,phicf,cat_mayor,n)    

    p_par=zeros(1,n);
    for i=1:n        
        p_par(i)=x(1,i)*cof(1,i)*Psat(tpr,cat_mayor(i))/phicf(1,i)
    end    
    pt=sum(p_par)
           
endfunction

function catalog=xRop(y,t,cat_mayor,opa,prop,op_gid,pathDir,n,imp,varargin)
    
    dir1=pathDir+"cons_no_id"; chdir(dir1)
    dir1_1=fullpath('coac.sci'); exec(dir1_1,-1)
    
    dir2=pathDir+"cons_no_id"; chdir(dir2)
    dir2_1=fullpath('phiCM.sce'); exec(dir2_1,-1)
    
    dir3=pathDir+"tsat_cal"; chdir(dir3)
    dir3_1=fullpath('fpres_vap.sci'); exec(dir3_1,-1)   
    
    dir4=pathDir+"opcionesK"; chdir(dir4)
    dir4_1=fullpath('imp_op_tab.sce'); exec(dir4_1,-1)     
            
    
    tK=t //+273.15
      
    for i=1:n               
        cof(1,i)=1.0000001
        phicf(1,i)=1.0000001    
        ps(1,i)=Psat(tK,cat_mayor(i))         
        x(1,i)=1/n;         
    end      
              
    p0=pres(x,tK,cof,phicf,cat_mayor,n)  
    
    coetma1=zeros(1,n+2); coetma2=zeros(1,n+2); coetma3=zeros(1,n+2); coetma4=zeros(1,n+2)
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
    //disp(coetma1)
    coetma1(1,3:2+n)=x(1,:); coetma2(1,3:2+n)=ps(1,:); coetma3(1,3:2+n)=cof(1,:); coetma4(1,3:2+n)=phicf(1,:)  
    
    xte=zeros(1,n);
    for i=1:n  
        xte(i)=y(1,i)*phicf(1,i)*p0/(cof(1,i)*ps(1,i))
    end
    sumat=sum(xte)
    
    for i=1:n
        xte(1,i)=xte(i)/sumat
    end
    clear x; x=xte
    clear xte    
    
    if op_gid~=0
        cofp=coac(opa,prop,tK,x,n,pathDir);  
    
    else
        cofp=cof
    end    
        
    p0p=pres(x,tK,cof,phicf,cat_mayor,n)  
    
    delp=abs(p0p-p0); p0=p0p

    for i=1:n
        delcoet(i)=abs(cof(i)-cofp(i))
    end
            
    delc=norm(delcoet); 
    
    for i=1:n
        cof(i)=cofp(i)
    end
    
    for i=1:2
        if i==1 then    
            coetma1(2,i)=2
            coetma2(2,i)=2
            coetma3(2,i)=2
            coetma4(2,i)=2

        elseif i==2 then
            coetma1(2,i)=p0 
            coetma2(2,i)=p0
            coetma3(2,i)=p0 
            coetma4(2,i)=p0
        end        
    end         
    coetma1(2,3:2+n)=x; coetma2(2,3:2+n)=ps; coetma3(2,3:2+n)=cof; coetma4(2,3:2+n)=phicf  
    //disp("linea 87 RoP, coetma1")
    //disp(coetma1)
         
    ip=1
    imaxp=50

    while(delp>0.0001)
        p0phi=p0/100
        
        if op_gid==2
            B=varargin(1); opi=varargin(2); opB=varargin(3);
            phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y);             
        end        
         
        imaxc=40
        i=1
    
        delc=1
        while delc>0.001   
            
            xte=zeros(1,n);
            for i=1:n
                xte(i)=y(1,i)*phicf(1,i)*p0/(cof(1,i)*ps(1,i))
            end
            sumat=sum(xte)
    
            for i=1:n
                xte(1,i)=xte(i)/sumat
            end
            clear x; x=xte
            clear xte              
            
            if op_gid~=0
                cofp=coac(opa,prop,tK,x,n,pathDir); 
    
            else
                cofp=cof
            end 
                 
            for i=1:n
                delcoet(i)=abs(cof(i)-cofp(i))
            end
            
            delc=norm(delcoet); 
       
            for i=1:n
                cof(i)=cofp(i)
            end
             
            coetg1(i,2:1+n)=x; coetg2(i,2:1+n)=ps; coetg3(i,2:1+n)=cof; coetg4(i,2:1+n)=phicf
            coetg1(i,1)=i; coetg2(i,1)=i; coetg3(i,1)=i; coetg4(i,1)=i;
            
            i=i+1
            if(i>imaxc) then
               break
            end
        end
        
        sc1=size(coetg1);
        filsc1=sc1(1,1);colsc1=sc1(1,2); 
        
        for i=1:2
            if i==1 then                
                coetm1(ip,i)=ip+2
                coetm2(ip,i)=ip+2
                coetm3(ip,i)=ip+2
                coetm4(ip,i)=ip+2

            elseif i==2 then
                coetm1(ip,i)=p0 
                coetm2(ip,i)=p0
                coetm3(ip,i)=p0 
                coetm4(ip,i)=p0
            end        
        end         
        
        //disp(coetg1)
        coetm1(ip,3:colsc1+1)=coetg1(filsc1,2:colsc1); 
        coetm2(ip,3:colsc1+1)=coetg2(filsc1,2:colsc1);
        coetm3(ip,3:colsc1+1)=coetg3(filsc1,2:colsc1);
        coetm4(ip,3:colsc1+1)=coetg4(filsc1,2:colsc1);
          
        p0p=pres(x,tK,cof,phicf,cat_mayor,n)  
        
        delp=abs(p0p-p0); p0=p0p                
        
        coetg1=[]; coetg2=[]; coetg3=[]; coetg4=[];
        
        ip=ip+1
        if(ip>imaxp) then
            break
        end
    end
    
    p0phi=p0/100
    if op_gid~=0
        cof=coac(opa,prop,tK,x,n,pathDir); 
            
        if op_gid==2            
            B=varargin(1); opi=varargin(2); opB=varargin(3);
            phicf=phiCM(tK,p0phi,cat_mayor,B,opi,opB,n,pathDir,y); 
        end
    end        
     
    sc3=size(coetm1); 
    filsc3=sc3(1,1); colsc3=sc3(1,2); 
    coetf1(1:2,1:colsc3)=coetma1; coetf2(1:2,1:colsc3)=coetma2    
    coetf3(1:2,1:colsc3)=coetma3; coetf4(1:2,1:colsc3)=coetma4    
    
    coetf1(3:filsc3+2,1:colsc3)=coetm1; coetf2(3:filsc3+2,1:colsc3)=coetm2;
    coetf3(3:filsc3+2,1:colsc3)=coetm3; coetf4(3:filsc3+2,1:colsc3)=coetm4;
            
    sc5=size(coetf1); fil5=sc5(1,1)
    coetf3(fil5,3:2+n)=cof; coetf4(fil5,3:2+n)=phicf; 
    p0=coetf1(fil5,2); x=coetf1(fil5,3:2+n);    
    
    
    coetf_gru=list(coetf1,coetf2,coetf3,coetf4)
    car1="P"; car2="x";  car3="Pre"; nfile="\\RocioP"; name="Rocio P"
    imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name)         
    
    catalog=list("rocio",p0,tK,x,y,cof,phicf)
endfunction
