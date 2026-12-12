
function coeti=UNIFAC3(Tsis,x)

    n=3

    dfil=4; dcol=3+n

    tabRk_Qk=zeros(dfil,dcol)
    tabRk_Qk(1,:)=[1,0.9011,0.848,1,1,0]; 
    tabRk_Qk(2,:)=[15,1.000,1.200,0,1,0]; 
    tabRk_Qk(3,:)=[17,0.920,1.400,0,0,1]
    tabRk_Qk(4,:)=[19,1.6724,1.488,1,0,0]; 
    

    Rk=zeros(dfil,1); Qk=zeros(dfil,1); vki=zeros(dfil,n);
    Rk=tabRk_Qk(:,2); Qk=tabRk_Qk(:,3); 
    vki=tabRk_Qk(:,4:dcol); 
    
//    disp("vk"); disp(vki)    
    
    vk2=tabRk_Qk(:,4:dcol); //disp(vk2) 
//    disp(vk2)
//    disp("Rk"); disp(Rk); 
//    disp("Qk"); disp(Qk)
//
    nk=dfil; ni=n

    ri=[]; 
    for i=1:ni
        fit=[]    
        for k=1:nk
            fit(k)=vki(k,i)*Rk(k);
        end
        ri(i)=sum(fit);
    end

    qi=[]; 
    for i=1:ni
        fit=[]    
        for k=1:nk
            fit(k)=vki(k,i)*Qk(k); 
        end    
        qi(i)=sum(fit); 
    end
    
//    disp(qi)
    
    eki=zeros(nk,ni)

    for k=1:nk
        for i=1:ni
            eki(k,i)=vki(k,i)*Qk(k)/qi(i)
        end
    end
//    disp("eki")
//    disp(eki)

    amk=zeros(nk,nk)
    amk(1,1)=0; amk(1,2)=986.5; amk(1,3)=1318; amk(1,4)=476.4; 
    amk(2,1)=156.4; amk(2,2)=0; amk(2,3)=353.5; amk(2,4)=84;  
    amk(3,1)=300; amk(3,2)=-229.1; amk(3,3)=0; amk(3,4)=-195.4;
    amk(4,1)=26.76; amk(4,2)=164.5; amk(4,3)=472.5; amk(4,4)=0; 
    //disp(amk)    
    
    tau_mk=zeros(nk,nk)
    for m=1:nk
        for k=1:nk
            tau_mk(m,k)=exp(-amk(m,k)/Tsis)
        end
    end
    

    bik=zeros(ni,nk)
    for i=1:ni
        for k=1:nk
            fit=[]
            for m=1:nk
                fit(m)=eki(m,i)*tau_mk(m,k); 
            end
            bik(i,k)=sum(fit)     
        end
    end
//    disp(bik)

    tek=[]
    for k=1:nk
        sn=[]    
        for i=1:ni
            sn(i)=x(i)*qi(i)*eki(k,i); 
        end
        num=sum(sn)

        sd=[]    
        for i=1:ni
            sd(i)=x(i)*qi(i); 
        end
        den=sum(sd); tek(k)=num/den;
    end

    sk=[]
    for k=1:nk
        fit=[]    
        for m=1:nk
            fit(m)=tek(m)*tau_mk(m,k); 
        end
        sk(k)=sum(fit)
    end
  //  disp(sk)
    
    Ji=zeros(ni)
    for i=1:ni
        sd=[]
        for j=1:ni
            sd(j)=ri(j)*x(j);
        end
        den=sum(sd); Ji(i)=ri(i)/den
    end        
    
    Li=zeros(ni)
    for i=1:ni
        sd=[]
        for j=1:ni
            sd(j)=qi(j)*x(j);
        end
        den=sum(sd);// disp("den1, Li"); disp(den)
    
        Li(i)=qi(i)/den
    end    
    
//    disp("Li, Ji"); disp(Li); disp(Ji)

    ln_coetiC=[]
    for i=1:ni    
        ln_coetiC(i)=1-Ji(i)+log(Ji(i))-5*qi(i)*(1-Ji(i)/Li(i)+log(Ji(i)/Li(i)))   
    end
    
  //  disp(ln_coetiC)
    
    fc=[]; ln_coetiR=[]
    for i=1:ni
        fit=[]    
        for k=1:nk
            fit(k)=tek(k)*bik(i,k)/sk(k)-eki(k,i)*log(bik(i,k)/sk(k))
        end
    
        fc(i)=sum(fit)
    
        ln_coetiR(i)=qi(i)*(1-fc(i)); 
    end

    ln_coeti=ln_coetiC+ln_coetiR
    coeti=exp(ln_coeti); 
       
endfunction

//Tsis=338.15; x=[0.3,0.4,0.3]
//cof=UNIFAC3(Tsis,x)
//disp(cof)
//
