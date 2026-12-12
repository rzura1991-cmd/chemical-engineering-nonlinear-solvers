
funcprot(0)

function K=cK(numc,T,T0,lf_cpH,lf_cpS,pathDir,itemRom,delH0,delG0)
    //disp(pathDir)
    chdir(pathDir)
    dir2=fullpath("..\..\Metodos numericos\RomberT.sci"); exec(dir2, -1)
    dir3=pathDir+"cal_HSK\CalcDH_DS.sci"; exec(dir3,-1)
    
    //disp(dir3)
    
    lf_cpH_evalf=list(Int_cpH_evalf,lf_cpH,pathDir); lf_cpS_evalf=list(Int_cpS_evalf,lf_cpS,pathDir); 
    tol=0.0001
    //disp(Int_cpH_evalf)
    IntH=Romberg(numc,T0,T,lf_cpH_evalf,itemRom,tol); 
    Rint=IntH(1); //disp(Rint)
    delH=IntH(2)/Rcons; //disp(delH)

    IntS=Romberg(numc,T0,T,lf_cpS_evalf,itemRom,tol); 
    Rint=IntS(1); //disp(Rint)
    delS=IntS(2)/Rcons; //disp(delS)
    
    K0=exp(-delG0/(Rcons*T0))
    K1=exp(delH0*(1-T0/T)/(Rcons*T0))
    K2=exp(-delH/T+delS)

    K=K0*K1*K2
endfunction


function fun=comEq(e,mol_ini,lv,K,P)
    
    n=length(lv)
       
    molv=[]
    for i=1:n
        molv(i)=mol_ini(i)+lv(i)*e
    end
    molT=sum(molv)
    
    compv=[]; fc=1
    for i=1:n
        compv(i)=molv(i)/molT
        
        if lv(i)~=0
            fc=(compv(i))^(lv(i))*fc
        end
        
    end
    //disp(lv)
    v=sum(lv); //disp("v"); disp(v); 
    fun=-K*(P^(-v))+fc
    
endfunction


function e_max=Rlimit(mol_ini,lv,K)
    n=length(mol_ini)

    cont=0; e_limit=[]; ek=list()
    
    for i=1:n
    
        if lv(i)<0
            if abs(lv(i))>0    
                cont=cont+1
                e_limit(cont)=(0-mol_ini(i))/(lv(i))  
                iv(cont)=i; //disp("i"); disp(iv(cont))    
            end
        end    
    end

    ek=list(e_limit,iv); //disp(ek)

    cont2=0; cont3=0
    lnr=length(e_limit); mol_rxn=zeros(lnr,n); minv=[]; iv2=[]; iv3=[]

    for i=1:n 
        if or(i==iv) then
            cont2=cont2+1
        
            for j=1:n            
                mol_rxn(cont2,j)=mol_ini(j)+lv(j)*e_limit(cont2)
            end
            
            if and(mol_rxn(cont2,:)>=0)    
                //disp(mol_rxn(cont2,:))
                cont3=cont3+1
                minv(cont3)=min(mol_rxn(cont2,:))
            
                iv2(cont3)=i; //disp("iv2(cont3)"); disp(iv2(cont3))
                iv3(cont3)=cont2; //disp("iv3(cont3)"); disp(iv3(cont3))
            end
        end
  
    end
    
    //disp("minv"); disp(minv); disp("iv2"); disp(iv2); disp("iv3"); disp(iv3)
    s=size(minv); //disp(s)

    if and(s==[1,1]) then    
//        disp(e_limit)
        e_max=e_limit(iv3); //disp(e_max)
        //e0=e_max/2;    
    else
        e_max=e_limit(iv(1)); e0=e_max; //disp(e0)
    end

endfunction

