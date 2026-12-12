
function bat_opuIII_ELV_Rt(n,gid,cat_mayor,imp,pathDir)
    dir1=pathDir+"temp_cal\\RocioT\\RoT.sci"; exec(dir1,-1)
    
    if length(imp)==1 then
        op_imp=imp(1)
        
    elseif length(imp)==2
        op_imp=imp(1); dt=imp(2)
    end
    
    if n==2 then
        y=[0.3,0.7]; Tsis=60+273.15
        
        if length(gid)==1
            op_gid=gid(1)
            
            if op_gid==0
                opa=0; prop=0
                catag1=xRot(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nLa temperatura en K del punto de rocio es: %f", t)
                
            elseif op_gid==1
                
                //evaluación con Wilson
                opa=1
                v=[75.14,18.07]; aij=[0,775.48;1351.9,0]; prop=list(v,aij)
                
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                //disp(catag1)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nUtilizando las ecuaciones de Wilson, la temperatura en K del punto de rocio es: %f", t)
                
                //evaluación con NRTL     
                opa=2
                alf=[0,0.5081;0.5081,0]; bij=[0,500.4;1636.57,0]; prop=list(alf,bij)              
                
                //printf("linea 31, bat_termoII")
                //disp(x); disp(Psis); disp(opa); disp(prop); disp(op_gid); disp(n); disp(imp)
                
                //printf("cat_mayor = Psis, Tsis, bec, cpre, pathdir")
                //disp(cat_mayor)
                
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                //disp(catag1)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nUtilizando las ecuaciones NRTL, la temperatura en K del punto de rocio es: %f", t) 
                                
                opa=3
                prop=0;
                         
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
            
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes", n)
                printf("\nUtilizando las ecuaciones UNIFAC, la temperatura en K del punto de rocio es: %f", t)
                
            end
            
        elseif length(gid)==3
            op_gid=gid(1); opi=gid(2); opB=gid(3)
            
            if opB==1
                w=[0.622,0.345]; tc=[536.8,647.1]; vc=[219,55.9]; zc=[0.254,0.229]; pc=[5175,22055]; 
                B(1,:)=w; B(2,:)=tc; B(3,:)=vc; B(4,:)=zc; B(5,:)=pc;            
            end            
            
            //evaluacion con Wilson
            opa=1
            v=[75.14,18.07];
            aij=[0,775.48;1351.9,0]; prop=list(v,aij)
            
//            disp(y); disp(Tsis); disp(opa); disp(prop); disp(op_gid); disp(n); disp(imp); disp(B); disp(opi)
//            disp(opB)
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
       
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes",n)
            printf("\nUtilizando las ecuaciones de Wilson, la temperatura en K del punto de rocio es: %f", t)
            
            //evaluación con NRTL              
            opa=2
            alf=[0,0.5081,;0.5081,0];
            bij=[0,500.4;1636.57,0]
            prop=list(alf,bij)        
            
            //disp("linea 61 bat_termoII")
            //disp(opB)            
                
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes",n)
            printf("\nUtilizando las ecuaciones NRTL, la temperatura en K del punto de rocio es: %f", t)
            
            opa=3
            prop=0;
                         
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes", n)
            printf("\nUtilizando las ecuaciones UNIFAC, la temperatura en K del punto de rocio es: %f", t)
            
        end
        
    elseif n==3  
        y=[0.3,0.4,0.3]; Tsis=65+273.15
                
        if length(gid)==1
            op_gid=gid(1) 
            
            if op_gid==0  
                opa=0; prop=0
                catag1=xRot(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nLa temperatura en K del punto de rocio es: %f", t)
                    
            elseif op_gid==1

                //evaluación con Wilson
                opa=1
                v=[74.05,40.73,18.07];
                aij=[0,-161.88,291.27;583.11,0,107.38;1448.01,469.55,0]
                prop=list(v,aij)
                
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nUtilizando las ecuaciones de Wilson, la temperatura en K del punto de rocio es: %f", t)
                
                //evaluación con NRTL
                opa=2
                alf=[0,0.3084,0.5343;0.3084,0,0.2994;0.5343,0.2994,0];
                bij=[0,184.7,631.05;222.64,0,-253.88;1197.41,845.21,0]
                prop=list(alf,bij)                
                            
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nUtilizando las ecuaciones NRTL, la temperatura en K del punto de rocio es: %f", t)
                
                opa=3
                prop=0;
                         
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
            
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes", n)
                printf("\nUtilizando las ecuaciones UNIFAC, la temperatura en K del punto de rocio es: %f", t)
            end       
            
        elseif length(gid)==3
            op_gid=gid(1); opi=gid(2); opB=gid(3)    
            
            if opB==1
                w=[0.307,0.564,0.345]; tc=[508.2,512.6,647.1]; vc=[209,118,55.9]; zc=[0.233,0.224,0.229];
                pc=[4701,8097,22055]; 
                B(1,:)=w; B(2,:)=tc; B(3,:)=vc; B(4,:)=zc; B(5,:)=pc;    
            end
            
            //evaluación con Wilson
            opa=1
            v=[74.05,40.73,18.07];
            aij=[0,-161.88,291.27;583.11,0,107.38;1448.01,469.55,0]
            prop=list(v,aij)
            
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes",n)
            printf("\nUtilizando las ecuaciones de Wilson, la temperatura en K del punto de rocio es: %f", t)
            
            //evaluación con NRTL
            opa=2
            alf=[0,0.3084,0.5343;0.3084,0,0.2994;0.5343,0.2994,0];
            bij=[0,184.7,631.05;222.64,0,-253.88;1197.41,845.21,0]
            prop=list(alf,bij)                            
            
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes",n)
            printf("\nUtilizando las ecuaciones NRTL, la temperatura en K del punto de rocio es: %f", t)
            
            opa=3
            prop=0;
                         
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes", n)
            printf("\nUtilizando las ecuaciones UNIFAC, la temperatura en K del punto de rocio es: %f", t)
        end
        
    elseif n==4
//        y=[0.162,0.068,0.656,0.114]; Psis=101.325
        y=[0.25,0.4,0.2,0.15]; Psis=101.325
        
        if length(gid)==1
            op_gid=gid(1)    
            
            if op_gid==0
                opa=0; prop=0
                catag1=xRot(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nLa temperatura en K del punto de rocio es: %f", t)
                
            elseif op_gid==1
                //evaluacion con Wilson
                opa=1
                v=[127.301,58.68,109.67,89.41]
                a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9];
                a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
                aij(1,1:4)=a1j; aij(2,1:4)=a2j; aij(3,1:4)=a3j; aij(4,1:4)=a4j

                prop=list(v,aij)
                                
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes",n)
                printf("\nUtilizando las ecuaciones de Wilson, la temperatura en K del punto de rocio es: %f", t)
                
                opa=3
                prop=0;
                         
                catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                
                t=catag1(3)
                printf("\n")
                printf("\nMezcla de %d componentes", n)
                printf("\nUtilizando las ecuaciones UNIFAC, la temperatura en K del punto de rocio es: %f", t)
            end     
            
        elseif length(gid)==3
            op_gid=gid(1); opi=gid(2); opB=gid(3)  
            
            if opB==1
                whex=0.301; wet=0.645; wmcp=0.23; wben=0.21; wsus=[whex,wet,wmcp,wben]; B(1,:)=wsus
                tchex=507.6; tcet=513.9; tcmcp=532.8; tcben=562.2; tcsus=[tchex,tcet,tcmcp,tcben]; B(2,:)=tcsus
                vchex=371; vcet=167; vcmcp=319; vcben=259; vcsus=[vchex,vcet,vcmcp,vcben]; B(3,:)=vcsus
                zchex=0.266; zcet=0.24; zcmcp=0.272; zcben=0.271; zcsus=[zchex,zcet,zcmcp,zcben]; B(4,:)=zcsus
                pchex=3025; pcet=6148; pcmcp=3785; pcben=4898; pcsus=[pchex,pcet,pcmcp,pcben]; B(5,:)=pcsus
            
            elseif opB==2
                if opi==1        
                    B11=-1360.1; B22=-1174.7; B33=-1191.9; B44=-1086.9 //solucion ideal
                    B=[B11,B22,B33,B44]
                
                elseif opi==2
                    B11=-1360.1; B12=-657; B13=-1274.2; B14=-1218.8; B(1,:)=[B11,B12,B13,B14]
                    B21=B12; B22=-1174.7; B23=-621.8; B24=-589.7; B(2,:)=[B21,B22,B23,B24]
                    B31=B13; B32=B23; B33=-1191.9; B34=-1137.9; B(3,:)=[B31,B32,B33,B34]
                    B41=B14; B42=B24; B43=B34; B44=-1086.9; B(4,:)=[B41,B42,B43,B44] //solucion real
                end
            end                      
            
            //evaluacion con Wilson
            opa=1
            v=[127.301,58.68,109.67,89.41]
            a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9];
            a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
            aij(1,1:4)=a1j; aij(2,1:4)=a2j; aij(3,1:4)=a3j; aij(4,1:4)=a4j

            prop=list(v,aij)
                  
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes",n)
            printf("\nUtilizando las ecuaciones de Wilson, la temperatura en K del punto de rocio es: %f", t)
            
            opa=3
            prop=0;
                         
            catag1=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            
            t=catag1(3)
            printf("\n")
            printf("\nMezcla de %d componentes", n)
            printf("\nUtilizando las ecuaciones UNIFAC, la temperatura en K del punto de rocio es: %f", t)
        end        
    end
    
endfunction

//op_gid=1 //raoult modificada
//op_gid=2 //formulación gamma-phi
//n=2 //sistema 1-propanol(1) / agua(2)
//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//n=4 //sistema n-hexano(1) / etanol(2) / metilciclopentano(3) / benceno(4)

/////////

dir1=get_absolute_file_path("Baterias_pruebas_calK_vap_Rt.sce"); cd(dir1)
dir2=fullpath("..\..\..\..\\Scilab\\")
pathDir=dir2+"opuIII\\Destilacion\\"; //disp(pathDir)

//disp(pathDir)
////////
dt=getdate()
op_imp=3; 

if op_imp==2 then
    imp=list(op_imp,dt)
else 
    imp=list(op_imp)
end

////////
n=4
///////
//para n=2, se ocupó Antoine (4) para ambos (Van Ness) y Antoine y Wagner modificada (2,"C") (Prausnitz, 5 ed)
//para n=3, se ocupó Antoine (4) para todo el grupo (Van Ness) y Wagner (1,"B") para todo el grupo (Prausnitz, 4 ed)
//para n=4, se ocupó Antoine (4) para todo el grupo (Van Ness), Riedel (3) para todo el grupo (Perry) y
// Wagner modificada para el componente 1, 2 y 4 y Antoine modificada para el componente 3

if n==2 then
    bk1=4; eco1="C"; //Componente 1
    bk2=4; eco2="A" //Componente 2
    bkl=list(bk1,bk2); ecol=list(eco1,eco2)

elseif n==3
    bk1=4; eco1="B"; //Componente 1
    bk2=4; eco2="B" //Componente 2
    bk3=4; eco3="B" //Componente 3
    bkl=list(bk1,bk2,bk3); ecol=list(eco1,eco2,eco3)    
    
elseif n==4
    bk1=4; //eco1="C"; //Componente 1
    bk2=4; //eco2="C" //Componente 2
    bk3=4; //eco3="B" //Componente 3
    bk4=4; //eco4="C" //Componente 4
    bkl=list(bk1,bk2,bk3,bk4); //ecol=list(eco1,eco2,eco3,eco4)    
    
end

becl=list()
for i=1:n
    if bkl(i)==1 | bkl(i)==2 then
        becl(i)=list(bkl(i),ecol(i))
    else        
        becl(i)=list(bkl(i))
    end
    
end

//printf("linea 260, bat_opuIII")
//disp(becl)

if n==2 then
    Psis=101.33; TsisK0=60+273.15  
                
    if bkl(1)==2
        cpre1=[-8.53706,1.96214,-7.6918, 2.945,536.78,5168]; //Tmin = -, Tmax = 536.78 //Wagner mod
    elseif bkl(1)==4
        
        cpre1=[16.1154,3483.67,205.807]; //Tmin = 20, Tmax = 116
    end
    //disp(cpre1)
       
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
        
//    if bkl(1)==2
//        cpre1=[-7.53998,1.83759,-2.5438,-3.163,507.9,30.35] //Tmin=-, Tmax=507.9
        
    if bkl(1)==3
        cpre1=[104.65,-6995.5,-12.702,1.2381E-5,2]; //Tmin=177.83 Tmax=507.6   
    
    elseif bkl(1)==4
        cpre1=[13.821633,2697.55,224.37];
        
    end


//    if bkl(2)==2
//        cpre2=[-8.68587,1.17831,-4.8762,1.588,513.92,61.32] //Tmin=-, Tmax=5113.92
    
    if bkl(2)==3
        cpre2=[73.304,-7122.3,-7.1424,2.8853E-6,2]; //Tmin=159.05 Tmax=514
        
    elseif bkl(2)==4
        cpre2=[16.896933,3803.98,231.47]; 
    end
        
    
//    if bkl(3)==2
//        cpre3=[4.18199,1295.43,238.39,-741.05,2.70504,43373,80,532.79] //Tmin=373.15, Tmax=532.79
        //no puede utilizarse ant mod porque T0<Tmin
    
    if bkl(3)==3
        cpre3=[55.368,-5149.8,-5.0136,3.222E-6,2];  //Tmin=130.73 Tmax=532.7    

    elseif bkl(3)==4
        cpre3=[13.787333,2731,226.04]; 
    end
    
        
//    if bkl(4)==2
//        cpre4=[-7.01433,1.55256,-1.8479,-3.713,562.16,48.98] //Tmin=279.64, Tmax=377.06
        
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

op_gid=2; opi=2; opB=2

if op_gid==0 | op_gid==1 then
    gid=list(op_gid)
        
elseif op_gid==2
    gid=list(op_gid,opi,opB)
end

//disp(cat_mayor)
bat_opuIII_ELV_Rt(n,gid,cat_mayor,imp)

