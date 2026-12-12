
function y = l_alf_evalf(lf_alf, tr)

    f_alf=lf_alf(1)
        
    instr = "y = f_alf(tr,lf_alf(2:$))";
    execstr(instr)
    
endfunction


function fun=fp(tr,fun_alf)        
    
    h=0.001
    trv=[tr-2*h,tr-h,tr+h,tr+2*h]
        
    i=1
    while i<=4
       fxv(1,i)=l_alf_evalf(fun_alf,trv(1,i))
       i=i+1
    end
    fun=(-fxv(1,4)+8*fxv(1,3)-8*fxv(1,2)+fxv(1,1))/(12*h);
    //se calcula la derivada de la funcion f7 a traves de la formula de
    //cuatro puntos para diferencias dividas finitas centradas 
endfunction


function lf=ln_alf(tr,opn,varargin)

    //constantes adimensionales
    select opn
    case "A" then
        alf=1
        
    case "B" then
        alf=tr^-0.5
        
    case "C" then
        fac=varargin(1)
        facf=0.48+1.574*fac-0.176*fac^2
        alf=(1+facf*(1-tr^0.5))^2
        
    case "D" then
        fac=varargin(1)
        facf=0.37464+1.5422*fac-0.26992*fac^2
        alf=(1+facf*(1-tr^0.5))^2
        
    end 
    
    lf=log(alf)
    
endfunction


function fI=calcI(opn,zv,bet,sig,epsi)
//    disp("calcI")
//    disp(zv); disp(bet); disp(sig); disp(epsi)
//    disp("\n")
    
    if opn=="B" | opn=="C" | opn=="D"        
        fI=log((zv+sig*bet)/(zv+epsi*bet))/(sig-epsi);

    elseif opn=="A"
        fI=bet/zv;
    end
    
endfunction


function Hr=calcHr(zv,dlalf,t,tc,q,I,Rcons)
    tr=t/tc
    
    //res1=tr*dlalf; disp("res1"); disp(res1)
    //res2=res1-1
    
    Hr=(zv-1+(tr*dlalf-1)*q*I)*Rcons*t
    
endfunction


function Sr=calcSr(zv,dlalf,t,tc,bet,q,I,Rcons)
    tr=t/tc
    
    Sr=(log(zv-bet)+tr*dlalf*q*I)*Rcons
    
endfunction


function res=Hr_Sr_imp(lz,t,tc,p,pc,opn)
    
    if lz~=0 then
        if opn=="C" | opn=="D" then
            fac=lz(2)
            l1=list(ln_alf,opn,fac)
        else
            l1=list(ln_alf,opn)
        end
    
        //disp("lz"); disp(lz)    
    
        zcat=lz(1)
        if length(zcat)==5 then
            zv=zcat(1); bet=zcat(2); q=zcat(3); sig=zcat(4); epsi=zcat(5)
        elseif length(zcat)==6
           zv=zcat(1); bet=zcat(3); q=zcat(4); sig=zcat(5); epsi=zcat(6)
        end
    
        tr=t/tc; //disp("tr"); disp(tr)

        I=calcI(opn,zv,bet,sig,epsi)
//    disp("I"); disp(I)
    
        dlalf=fp(tr,l1); //disp("dlalf"); disp(dlalf)     

        Rcons=8.314
        Hr=calcHr(zv,dlalf,t,tc,q,I,Rcons)    

        Sr=calcSr(zv,dlalf,t,tc,bet,q,I,Rcons)
        
        res=[Hr,Sr]
     else
         res=0
     end
    
endfunction


//dir1="C:\Users\RAZZ\Desktop\tesis\version12\Scilab\termoII\Prop_resi_cubic\"
//dir2=dir1+"sat_condicion\prueba_sat.sce"; exec(dir2, -1)
//
//t=350; tc=425.1; p=25; pc=37.96; opn="D"; fac=0.2
//
//lz=desc_region_cubic(t,tc,p,pc,opn,dir1)    
////disp("lz"); disp(lz); disp("\n")
////disp(lz(1))
//
////[Hr,Sr]=Hr_Sr_imp(lz,t,tc,p,pc,opn)
//res=Hr_Sr_imp(lz,t,tc,p,pc,opn) //para SRK y PR
//
//if res~=0 then
//    Hr=res(1); Sr=res(2)
//    disp("Hr"); disp(Hr)
//    disp("Sr"); disp(Sr)
//
//else
//    disp("Pruebe distintas condiciones de temperatura y presión")
//end

//
