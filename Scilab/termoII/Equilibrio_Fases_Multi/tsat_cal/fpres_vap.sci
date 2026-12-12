//funcion fp, calculara la temperatura en funcion de las ecuaciones de 
//presion de vapor

//funciones búsqueda de presiones

function fun=ant_van_ness_p(t,cpre)   
    vpa=cpre(1,1); vpb=cpre(1,2); vpc=cpre(1,3)
    
    fun=exp(vpa-vpb/(t-273.15+vpc))
    
endfunction


function fun=ant_prausnitz_p_4ed(t,cpre)   
    vpa=cpre(1,1); vpb=cpre(1,2); vpc=cpre(1,3)
    
    fun=exp(vpa-vpb/(t+vpc))
        
endfunction


function fun=ant_prausnitz_p_5ed(t,cpre)   
    vpa=cpre(1,1); vpb=cpre(1,2); vpc=cpre(1,3)
    
    fun=10^(vpa-vpb/(t-273.15+vpc))    
        
endfunction


function fun=wag_p(xp,pc,cpre)
    //disp(cpre)  

    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4)
    
    fun=exp(((1-xp)^-1)*(vpa*xp+vpb*xp^1.5+vpc*xp^3+vpd*xp^6))*pc    
    
endfunction


function fun=antmod_p(t,cpre)
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpe=cpre(4); vpn=cpre(5); vpf=cpre(6);
    vpt0=cpre(7); vptc=cpre(8);
    
    x=(t-vpt0-273.15)/vptc
    
    log_10_pv=vpa-vpb/(t+vpc-273.15)+0.43429*x^vpn+vpe*x^8+vpf*x^12    
    fun=10^log_10_pv
       
endfunction


function fun=wag_mod_p(t,cpre)
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4); tc=cpre(5); pc_kpa=cpre(6);
    pc=pc_kpa/100
    
    fun=pc*exp((tc/t).*(vpa*(1-t/tc)+vpb*(1-t/tc).^1.5+vpc*(1-t/tc).^2.5+vpd*(1-t/tc).^5))
            
endfunction


function fun=riedel_p(t,cpre)
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4); vpe=cpre(5);
    
    fun=exp(vpa+vpb/t+vpc*log(t)+vpd*(t)^vpe)       
    
endfunction


//funciones búsqueda de temperaturas

function fun=ant_prausnitz_t_4ed(p,cpre)
    vpa=cpre(1,1); vpb=cpre(1,2); vpc=cpre(1,3)
    
    fun=vpb/(vpa-log(p_bar))-vpc
endfunction


function fun=ant_prausnitz_t_5ed(p,cpre)
    vpa=cpre(1,1); vpb=cpre(1,2); vpc=cpre(1,3)
    
    fun=vpb/(vpa-log10(p))-vpc+273.15
endfunction


function fun=ant_van_ness_t(p,cpre)
    vpa=cpre(1,1); vpb=cpre(1,2); vpc=cpre(1,3)
    
    fun=vpb/(vpa-log(p))-vpc
endfunction


function fun=wag_t(xp,p,pc,cpre)    
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4)
    
    fun=log(p/pc)-((1-xp).^-1)*(vpa*xp+vpb*xp.^1.5+vpc*xp.^3+vpd*xp.^6)
endfunction


function fun=antmod_t(t,p,cpre)
    
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpe=cpre(4); vpn=cpre(5); vpf=cpre(6);
    vpt0=cpre(7); vptc=cpre(8);
    
    fun=log10(p)-vpa+vpb ./(t+vpc-273.15)-0.43429*((t-vpt0-273.15)/vptc)^vpn-vpe*((t-vpt0-273.15)/vptc)^8-vpf*((t-vpt0-273.15)/vptc)^12

endfunction


function fun=wag_mod_t(t,p,cpre)
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4); tc=cpre(5); pc_kpa=cpre(6);
    pc=pc_kpa/100
    
    fun=-log(p/pc)+(tc/t).*(vpa*(1-t/tc)+vpb*(1-t/tc).^1.5+vpc*(1-t/tc).^2.5+vpd*(1-t/tc).^5)
endfunction


function fun=riedel_t(t,p,cpre)
    //disp(cpre)
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4); vpe=cpre(5);
    
    fun=log(p)-vpa-vpb/t-vpc*log(t)-vpd*(t)^vpe
endfunction


//busqueda de temperaturas o presiones

function fun=fkt_p(p,t,cpre)
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4)
    
    fun=log(p)-vpa+vpb/t-vpc*log(t)-vpd*p /(t^2)
endfunction


function fun=fkt_t(t,p,cpre)
    vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4)
    
    fun=log(p)-vpa+vpb/t-vpc*log(t)-vpd*p /(t^2)
endfunction


function t=t_pv(p,catg1) 
    ///disp(catg1)
    bec=catg1(3); cpre=catg1(4); pathDir=catg1(5)    
    t0=catg1(2)
    //disp(bec)
    
    if type(bec)==15 & size(bec)==2 then
        bk=bec(1); eco=bec(2)
    elseif type(bec)==15 & size(bec)==1 then
        bk=bec(1)
    end
     
    chdir(pathDir)
    dir1=fullpath("..\..\Metodos numericos")
    //disp(dir3)
    dir1_1=dir1+"\rootSecantePlus2Ap2.sci"; exec(dir1_1,-1)   
    
    tol=0.00001
    imax=100;
    
    if bk==1 then //trata de la cuarta edición
        if eco=="A" //se trata de la ecuacion de Harlacher           
           
           p_bar=p/100
           
           l=list(fkt_t,p_bar,cpre)
           vm=rootSecantePlus2A(t0,l,tol,imax,store=%T)
           //disp(vm)
           //disp("Este es Secante")
           s=size(vm)
           //disp(vm)
           r=s(1,1)
           t=vm(r,2)
                      
        elseif eco=="B" //se trata de la ecuacion de Wagner
           cpre2=cpre(1); tc=cpre(2); pc=cpre(3);          
           
           p_bar=p/100; pc_bar=pc/100
           
           l=list(wag_t,p_bar,pc_bar,cpre2) 
           
           x0=1-t0/tc
           vm=rootSecantePlus2A(x0,l,tol,imax,store=%T)
           //disp(vm)
           s=size(vm)
           r=s(1,1)
           //disp("Este es Secante")
           x=vm(r,2)               
           t=(1-x)*tc 
           
        elseif eco=="C"
           p_bar=p/100 
           
           t=ant_prausnitz_t_4ed(p_bar,cpre)
            
        end  
        
    elseif bk==2 //trata de la quinta edición
        if eco=="A"
           p_bar=p/100 
           
           t=ant_prausnitz_t_5ed(p_bar,cpre)
            
        elseif eco=="B" //ecuación de Antoine modificada            
           p_bar=p/100
           
           l=list(antmod_t,p_bar,cpre)
           
           vm=rootSecantePlus2A(t0,l,tol,imax,store=%T)
           //disp(vm)
           //disp("Este es Secante")
           s=size(vm)
           r=s(1,1)
           t=vm(r,2)
           
        elseif eco=="C" //se trata de la ecuacion de Wagner modificada              
           p_bar=p/100
           
           //printf("linea 79, t_pv")
//           disp(p_bar)
//           disp(cpre)
//           disp(t0)
           l=list(wag_mod_t,p_bar,cpre) 
                      
           vm=rootSecantePlus2A(t0,l,tol,imax,store=%T)
           //disp(vm)
           s=size(vm)
           r=s(1,1)
           //disp("Este es Secante")
           //x=vm(r,2)                    
           //t=(1-x)*tc
           t=vm(r,2)
        end     
       
    elseif bk==3
        p_pa=p*1000
        
        l=list(riedel_t,p_pa,cpre)   
        vm=rootSecantePlus2A(t0,l,tol,imax,store=%T)
        //disp(vm)
        s=size(vm)
        r=s(1,1)
        //disp("Este es Secante")
        t=vm(r,2)        
                   
    elseif bk==4
        tC=ant_van_ness_t(p,cpre) 
        t=tC+273.15   
                       
    end//termina if de las ediciones
endfunction


function pv=Psat(t,catg1) 
    //disp("linea 2 Psat catg1")
    //disp(catg1)
    bec=catg1(3);
    cpre=catg1(4); 
    
    if type(bec)==15 & size(bec)==2 then
        bk=bec(1); eco=bec(2)
        //disp("linea 7 Psat, bk, eco")
        //disp(bk); disp(eco)
    elseif type(bec)==15 & size(bec)==1 then
        bk=bec(1)
        //disp("linea 10 Psat, bk")
        //disp(bk); 
    end
       
    if bk==1 then //trata de la cuarta edición
        if eco=="A" //se trata de la ecuacion de Harlacher
           
           p0=catg1(1); pathDir=catg1(5)
           p0_bar=p0/100;
           
           chdir(pathDir)
           dir1=fullpath("..\..\Metodos numericos")
           //disp(dir3)
           dir1_1=dir1+"\rootSecantePlus2Ap2.sci"; exec(dir1_1,-1)   
    
           tol=0.00001
           imax=100;          
           
           l=list(fkt_p,t,cpre)
           
           vm=rootSecantePlus2A(p0_bar,l,tol,imax,store=%T)
           //disp(vm)
           //disp("Este es Secante")
           s=size(vm)
           r=s(1,1)
           pv_bar=vm(r,2)
           pv=pv_bar*100           
                      
        elseif eco=="B" //se trata de la ecuacion de Wagner
           cpre2=cpre(1); tc=cpre(2); pc=cpre(3);          
           //disp("linea 39 Psat, cpre, tc, pc")
           //disp(cpre); disp(tc); disp(pc)
           
           pc_bar=pc/100
           x0=1-t/tc           
           p_bar=wag_p(x0,pc_bar,cpre2)
           pv=p_bar*100           
           
        elseif eco=="C"
           p_bar=ant_prausnitz_p_4ed(t,cpre)  
           pv=p_bar*100
        end  
        
    elseif bk==2 //trata de la quinta edición
        if eco=="A"
           p_bar=ant_prausnitz_p_5ed(t,cpre)
           pv=p_bar*100
            
        elseif eco=="B" //ecuación de Antoine modificada            
           
           p_bar=antmod_p(t,cpre)
           pv=p_bar*100
            
        elseif eco=="C" //se trata de la ecuacion de Wagner modificada              
           
           p_bar=wag_mod_p(t,cpre)
           pv=p_bar*100 
        end
       
    elseif bk==3
        
        p_pa=riedel_p(t,cpre)
        pv=p_pa/1000    
                   
    elseif bk==4
        pv=ant_van_ness_p(t,cpre)      
                       
    end//termina if de las ediciones
endfunction


//catg1=list(4,[14.3145,2756.22,228.06])

//p1=Psat(353.13,catg1)
//disp("Presión respuesta: ")
//disp(p1)

//dioxido de azufre
//p=18.66
//ed=1
//eco="A"
//op=1
//cpre=[48.882,4552.2,-5.666,990]
//tpr=235
//t=fpv(p,ed,eco,op,cpre,tpr)

//cloro
//p=18.21
//ed=1
//eco="B"
//op=1
//tc=416.9
//pc=79.8
//tpr=206
//cpre=[-6.34074,1.15037,-1.40416,-2.2322]
//t=fpv(p)
//disp("La temperatura es")
//disp(t)

//Wagner
//
//TsisK0=345.76968; p=101.33; bec=list(1,"B")
//pathDir="C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Scilab\\termoII\\Equilibrio_Fases_Multi\\"
//
//cpre1=list(-7.45514,1.202,-2.43926,-3.3559); 
//tc1=508.1; pc1=4700; cpre1wag=list(cpre1,tc1,pc1)
//cat1=list(p,TsisK0,bec,cpre1wag,pathDir); 
//t1=t_pv(p,cat1); printf("\nLa temperatura es de %f", t1)
//
//cpre2=list(-8.54796,0.76982,-3.1085,1.54481)
//tc2=512.6; pc2=8090; cpre2wag=list(cpre2,tc2,pc2)
//cat2=list(p,TsisK0,bec,cpre2wag,pathDir); 
//t2=t_pv(p,cat2); printf("\nLa temperatura es de %f", t2)
//
//cpre3=list(-7.76451,1.45838,-2.7758,-1.23303); 
//tc3=647.3; pc3=22120; cpre3wag=list(cpre3,tc3,pc3)
//cat3=list(p,TsisK0,bec,cpre3wag,pathDir); 
//t3=t_pv(p,cat3); printf("\nLa temperatura es de %f", t3)
//
//propano
//p=13.71
//ed=2
//eco="B"
//op=3
//cpre=[-6.76368,1.55481,-1.5872,-2.024,369.85,42.47]
//vpa=cpre(1,1)
//vpb=cpre(1,2)
//vpc=cpre(1,3)
//vpd=cpre(1,4)
//tc=cpre(1,5)
//pc=cpre(1,6)
//t0=325
//t=fpv(p,ed,eco,op,cpre,t0)
//disp("Este es la temperatura")
//disp(t)
//fres=wag_mod(t0,tc,p,pc,vpa,vpb,vpc,vpd)
//disp(fres)
