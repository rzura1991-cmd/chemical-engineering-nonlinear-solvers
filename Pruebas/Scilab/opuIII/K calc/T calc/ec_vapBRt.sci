//op_gid=1 //raoult modificada
//op_gid=2 //formulación gamma-phi
//n=2 //sistema 1-propanol(1) / agua(2)
//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//n=4 //sistema n-hexano(1) / etanol(2) / metilciclopentano(3) / benceno(4)

/////////

function lec_vap=ec_vapBRt(n,op_gid,opi,opB,op_bk,pathDir)

    ///////
    //para n=2, se ocupó Antoine (4) para ambos (Van Ness) y Antoine y Wagner modificada (2,"C") (Prausnitz, 5 ed)
    //para n=3, se ocupó Antoine (4) para todo el grupo (Van Ness) y Wagner (1,"B") para todo el grupo (Prausnitz, 4 ed)
    //para n=4, se ocupó Antoine (4) para todo el grupo (Van Ness), Riedel (3) para todo el grupo (Perry) y
    // Wagner modificada para el componente 1, 2 y 4 y Antoine modificada para el componente 3

    if n==2 then
        if op_bk==1
            bk1=2; eco1="C"; //Componente 1
            bk2=2; eco2="A" //Componente 2
            bkl=list(bk1,bk2); ecol=list(eco1,eco2)
    
        elseif op_bk==2
            bk1=4; bk2=4; bkl=list(bk1,bk2);
        end
    
    elseif n==3
        if op_bk==1
            bk1=1; eco1="B"; //Componente 1
            bk2=1; eco2="B" //Componente 2
            bk3=1; eco3="B" //Componente 3
            bkl=list(bk1,bk2,bk3); ecol=list(eco1,eco2,eco3)    
    
        elseif op_bk==2
            bk1=4; //Componente 1
            bk2=4; //Componente 2
            bk3=4; //Componente 3
            bkl=list(bk1,bk2,bk3);
        end     
    
    elseif n==4
        if op_bk==1  
            bk1=3; bk2=3; bk3=3; bk4=3; bkl=list(bk1,bk2,bk3,bk4);
        
        elseif op_bk==2
            bk1=4; bk2=4; bk3=4; bk4=4; bkl=list(bk1,bk2,bk3,bk4);
        end     
    end

    becl=list()
    for i=1:n
        if bkl(i)==1 | bkl(i)==2 then
            becl(i)=list(bkl(i),ecol(i))
        else        
            becl(i)=list(bkl(i))
        end   
    end

    //printf("linea 260, bat_termoII")
    //disp(becl)
    
    if n==2 then
        Psis=101.33; TsisK0=60+273.15  
                    
        if bkl(1)==2
            cpre1=[-8.53706,1.96214,-7.6918, 2.945,536.78,5168]; //Tmin = -, Tmax = 536.78 //Wagner mod
        elseif bkl(1)==4
            cpre1=[16.1154,3483.67,205.807]; //Tmin = 20, Tmax = 116
        end
        
        if bkl(2)==2
            cpre2=[5.11564,1687.537,230.17]; //Tmin = 273.2, Tmax = 473.2 //Antoine
        elseif bkl(2)==4        
            cpre2=[16.3872,3885.7,230.17]; //Tmin = 0, Tmax = 200
        end
        
        cat1=list(Psis,TsisK0,becl(1),cpre1,pathDir); 
        cat2=list(Psis,TsisK0,becl(2),cpre2,pathDir);
        cat_mayor=list(cat1,cat2);   
     
    elseif n==3
        Psis=101.33; TsisK0=65+273.15  
        
        if bkl(1)==1
            cpre1te=[-7.45514,1.202,-2.43926,-3.3559]; //acetona (1) tmin = 259, tmax=Tc
            tc1=508.1; pc1=4700;
            cpre1=list(cpre1te,tc1,pc1); 

        elseif bkl(1)==4
            cpre1=[14.3145,2756.22,228.06]; 
        end
                    
        if bkl(2)==1
            cpre2te=[-8.54796,0.76982,-3.1085,1.54481]; //metanol (2) tmin = 288, tmax=Tc
            tc2=512.6; pc2=8090;
            cpre2=list(cpre2te,tc2,pc2); 
            
        elseif bkl(2)==4
            cpre2=[16.5785,3638.27,239.5];
        end        
            
        if bkl(3)==1
            cpre3te=[-7.76451,1.45838,-2.7758,-1.23303]; //agua (3) tmin = 275, tmax=Tc
            tc3=647.3; pc3=22120
            cpre3=list(cpre3te,tc3,pc3);

        elseif bkl(3)==4
            cpre3=[16.3872,3885.7,230.17]     
        end
                     
        cat1=list(Psis,TsisK0,becl(1),cpre1,pathDir); 
        cat2=list(Psis,TsisK0,becl(2),cpre2,pathDir);
        cat3=list(Psis,TsisK0,becl(3),cpre3,pathDir);
        cat_mayor=list(cat1,cat2,cat3);          
     
    elseif n==4
        Psis=101.325; TsisK0=61+273.15  
         
        if bkl(1)==3
            cpre1=[104.65,-6995.5,-12.702,1.2381E-5,2]; //Tmin=177.83 Tmax=507.6   
    
        elseif bkl(1)==4
            cpre1=[13.821633,2697.55,224.37];
        
        end
    

        if bkl(2)==3
            cpre2=[73.304,-7122.3,-7.1424,2.8853E-6,2]; //Tmin=159.05 Tmax=514
        
        elseif bkl(2)==4
            cpre2=[16.896933,3803.98,231.47]; 
        end
        
        
        if bkl(3)==3
            cpre3=[55.368,-5149.8,-5.0136,3.222E-6,2];  //Tmin=130.73 Tmax=532.7    

        elseif bkl(3)==4
            cpre3=[13.787333,2731,226.04]; 
        end
    
        
        if bkl(4)==3
            cpre4=[83.107,-6486.2,-9.2194,6.9844E-6,2] //Tmin=278.68 Tmax=562.05
            
        elseif bkl(4)==4
            cpre4=[13.885833,2788.51,220.79]
        end        
        
        cat1=list(Psis,TsisK0,becl(1),cpre1,pathDir); 
        cat2=list(Psis,TsisK0,becl(2),cpre2,pathDir);
        cat3=list(Psis,TsisK0,becl(3),cpre3,pathDir);
        cat4=list(Psis,TsisK0,becl(4),cpre4,pathDir);
        cat_mayor=list(cat1,cat2,cat3,cat4);        
        
    end      
    
    //disp(cat_mayor)
    
    if op_gid==0 | op_gid==1 then
        gid=list(op_gid)
        
    elseif op_gid==2
        gid=list(op_gid,opi,opB)
    end
    
    lec_vap=list(gid,cat_mayor)
endfunction

//op_gid=1; opi=1; opB=1; op_bk=2
//
//lec_vap=ec_vapBRt(n,op_gid,opi,opB,op_bk,pathDir)
//disp("gid")
//disp(lec_vap(1))
//
//disp("cat_mayor")
//cat_mayor=lec_vap(2)
//
//disp("compuesto 1")
//disp(cat_mayor(1))
//
//disp("compuesto 2")
//disp(cat_mayor(2))
//
//disp("compuesto 3")
//disp(cat_mayor(3))
//
//disp("compuesto 4")
//disp(cat_mayor(4))
//
