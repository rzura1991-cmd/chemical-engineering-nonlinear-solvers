funcprot(0)

function fun=phisat(catg1,Bii,Tsis,pathDir)
    
    dir2=pathDir+"tsat_cal\"; //printf(dir2)
    chdir(dir2)  
    dir2_1=dir2+"fpres_vap.sci"; exec(dir2_1)    
    
    //print(Tsis); print(catg1)
    PsatKpa=Psat(Tsis,catg1); //print(PsatKpa)
    Psatbar=PsatKpa/100
    fun=exp((Bii*Psatbar)/(Tsis*83.14))//presiones en bar, volumen molar en cm^3/mol y temperatura en K
    
endfunction
    

function tabl_calc=phiCM(Tsis,Psis,cat_mayor,B,opi,opB,n,pathDir,varargin)               
      
    if opB==1 //sin coeficientes del virial         
        w=B(1,:); tc=B(2,:); vc=B(3,:); zc=B(4,:); 
        pcKpa=B(5,:); pc=(pcKpa)/100
        clear B
                     
        T=Tsis*ones(1,n);
         
        tr=T./tc; //disp(T); disp(tr)
         
        wm=zeros(n,n); tcm=zeros(n,n); vcm=zeros(n,n);
        zcm=zeros(n,n); pcm=zeros(n,n); trm=zeros(n,n)
        tabl_calc=zeros(1,n)
         
        //print(wm)
        for i=1:n
           for j=1:n
               if i==j
                   wm(i,j)=w(j)
                   tcm(i,j)=tc(j)
                   vcm(i,j)=vc(j)
                   zcm(i,j)=zc(j)
                   pcm(i,j)=pc(j)
                   trm(i,j)=tr(j)
                                                            
               elseif i~=j
                   wm(i,j)=0.5*(w(i)+w(j));
                   wm(j,i)=wm(i,j)
                    
                   tcm(i,j)=(tc(i)*tc(j))^0.5;
                   tcm(j,i)=tcm(i,j)
                    
                   vcm(i,j)=((vc(i)**(1/3)+vc(j)**(1/3))/2)**3; 
                   vcm(j,i)=vcm(i,j)
                    
                   zcm(i,j)=(zc(i)+zc(j))/2;
                   zcm(j,i)=zcm(i,j)
                    
                   pcm(i,j)=zcm(i,j)*83.14*tcm(i,j)/vcm(i,j); 
                   pcm(j,i)=pcm(i,j)
 
                   trm(i,j)=Tsis/tcm(i,j); 
                   trm(j,i)=trm(i,j)                  
                end
             end
         end
         //print("Esta es la matriz de w")
        //disp(wm); disp(tcm); disp(vcm); disp(zcm); disp(pcm); disp(trm)
        
        Bn_r=zeros(n,n); Bn_i=zeros(1,n); B0=zeros(1,n); B1=zeros(1,n)
        
        for i=1:n
            for j=1:n
                if opi~=1
                   B0(j)=0.083-0.422/(trm(i,j)**1.6);
                   B1(j)=0.139-0.172/(trm(i,j)**4.2);
                   Bn_r(i,j)=(B0(j)+B1(j)*wm(i,j))*83.14*tcm(i,j)/pcm(i,j);
                   Bn_r(j,i)=Bn_r(i,j)
                
                elseif opi==1
                    if i==j
                        B0(j)=0.083-0.422/(trm(i,j)**1.6);
                        B1(j)=0.139-0.172/(trm(i,j)**4.2);
                    
                        Bn_i(1,j)=(B0(j)+B1(j)*wm(i,j))*83.14*tcm(i,j)/pcm(i,j);                                            
                     end
                end
             end
        end
        
       // disp(Bn_r)
    end
    //disp(B)
    ////Ahora se calcula los coeficientes de fugacidad para opB=1 o para opB=2
    if opi==1
        if opB==1
            clear B; B=Bn_i(1,:); //disp(B)
        end
        
        ln_phi_solid=zeros(1,n); phi_solid=zeros(1,n); phis=zeros(1,n); phiM=zeros(1,n)
        
        for j=1:n
            ln_phi_solid(1,j)=Psis*B(j)/(83.14*Tsis);
            phi_solid(1,j)=exp(ln_phi_solid(j)); phis(j)=phisat(cat_mayor(j),B(j),Tsis)
            phiM(1,j)=phi_solid(j)/phis(j);                          
        end
            //print(B)        
            //SE NECESITA LA MATRIZ PARA EL CALCULO DE LOS Bij             
            //print("Estos son phi_solid"); //print(phi_solid); //print("Estos son phi_sat"); //print(phis);
        //disp(phiM)
        tabl_calc=phiM(:); tabl_calc=tabl_calc';  
        //disp(tabl_calc)
        
    elseif opi~=1
        if opB==1
            clear B; B=Bn_r(:,:);
//        print(B)
        end
        
        y=varargin(1)
        delta_ji=zeros(n,n); delta_jk=zeros(n,n); pro=zeros(n,n);
        sp_k=zeros(1,n); sp_i=zeros(1,n)
                
        expr_corch=zeros(1,n); 
        ln_phi_sol=zeros(1,n); phi_sol=zeros(1,n); phis=zeros(1,n); phiM=zeros(1,n)
        
        //printf("linea 104 phiCM")
        //disp(B)
        for i=1:n
            for j=1:n
                if j==i
                   delta_ji(j,j)=0  
                end
                       
                if j>i                
                    delta_ji(j,j)=2*B(j,i)-B(j,j)-B(i,i);
                    delta_ji(i,j)=delta_ji(j,i)  
                end
            end
        end        

//        print(delta_ji);

        for j=1:n
            for k=1:n
                if k==j
                    delta_jk(k,j)=0
                end
                
                if k>j
                    delta_jk(j,k)=2*B(j,k)-B(j,j)-B(k,k);
                    delta_jk(k,j)=delta_ji(j,k)
                end
            end
        end    
        
//        print(delta_jk)        
//        print(delta_ji)
        for i=1:n
            for j=1:n
                for k=1:n
                    //print(delta_ji(j,i)); print(delta_jk(j,k))
                    //print(y(1,j)); print(y(1,k))
                    
                    pro(j,k)=y(j)*y(k)*(2*delta_ji(j,i)-delta_jk(j,k))
                end
                
                sp_k(j)=sum(pro(j,:))
             end
        
//            print("linea 148, pro")
//            print(pro)

//           print("linea 135")                  
            //print("Esta es la suma de sp_k")
            //print("linea 134 phiCM")                
            //print(sp_k[i,j])
            
//            print("linea 157, sp_k")
//            print(sp_k)
            sp_i(i)=sum(sp_k)
            //print("Esta es la suma de sp_i")
//            print("linea 161, sp_i, B")            
//            print(sp_i(j))
//            print(B(j,j))
            
            expr_corch(i)=B(i,i)+0.5*sp_i(i)
            //print("Esta es la expresión de expr_corch")
            //print(expr_corch(1,i))
                                
            ln_phi_sol(1,i)=Psis*(expr_corch(i))/(83.14*Tsis);
            phi_sol(1,i)=exp(ln_phi_sol(i)); phis(i)=phisat(cat_mayor(i),B(i,i),Tsis,pathDir)
            //disp(phis(i))
            phiM(1,i)=phi_sol(i)/phis(i); //print(phi_sol1)
        
        end
        tabl_calc=phiM(:); tabl_calc=tabl_calc';  
        
    end

endfunction

//phiCM(Tsis,Psis,cat_mayor,B,opi,opB,n,pathDir,param): 
//n=2 //con Wilson
//Tsis=361.915144; //solución ideal
//Tsis=360.91853 //solucion real

//n=2 //con NRTIL
//Tsis=360.79165; //solución ideal
//Tsis=360.657846 //solucion real

//Psis=101.33/100; vc1=[16.1154,3483.67,205.807]; vc2=[16.3872,3885.7,230.17]; vant=[vc1;vc2]

//opB=1//sin coeficientes del virial
//w=[0.622,0.345]; tc=[536.8,647.1]; vc=[219,55.9]; zc=[0.254,0.229]; pc=[51.75,220.55]; 
//B(1,:)=w; B(2,:)=tc; B(3,:)=vc; B(4,:)=zc; B(5,:)=pc;

//opB=2//con coeficientes del virial
//opi=1 //solucion ideal
//opi=2 //solucion real
//y=[0.41897,0.58103] //con Wilson
//y=[0.416393, 0.583607] //con NRTL

//tab_calc=phiCM(Tsis,Psis,vant,B,opi,opB,n) //solucion ideal
//tab_calc=phiCM(Tsis,Psis,vant,B,opi,opB,n,y) //solucion real
//print(tab_calc)
//clear B

//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//bec=list(1,"B")
//cpre1=[-7.45514,1.202,-2.43926,-3.3559]; //acetona (1)
//cpre2=[-8.54796,0.76982,-3.1085,1.54481]; //metanol (2)
//cpre3=[-7.76451,1.45838,-2.7758,-1.23303]; //agua (3)
//
//tc1=508.1; tc2=512.6; tc3=647.3; //temperaturas críticas de los compuestos
//pc1=4700; pc2=8090; pc3=22120  //presiones críticas de los compuestos// deben estar en bares
//cpre1wag=list(cpre1,tc1,pc1); cpre2wag=list(cpre2,tc2,pc2); cpre3wag=list(cpre3,tc3,pc3);
//
//opa=1; 
//
//Psis=101.33; //las unidades de las presiones deben ser bares
//Psis_bar=1.0133
//Tsis0=30; TsisK0=Tsis0+273.15; //las unidades de las presiones deben ser K
//pathDir="C:\Users\RAZZ\Desktop\tesis\version12\Scilab\termoII\Equilibrio_Fases_Multi\"
////         C:\Users\RAZZ\Desktop\tesis\version12\Scilab\termoII\Equilibrio_Fases_Multi\ //error C es cuando hay una
//         //direccion pero no como cadena de caracteres
//cat1=list(Psis_bar,TsisK0,bec,cpre1wag,pathDir); 
//cat2=list(Psis_bar,TsisK0,bec,cpre2wag,pathDir); 
//cat3=list(Psis_bar,TsisK0,bec,cpre3wag,pathDir); 
//cat_mayor=list(cat1,cat2,cat3);
//
//op_gid=2; 
//opi=1
//opB=1//sin coeficientes del virial
//w=[0.307,0.564,0.345]; tc=[508.2,512.6,647.1]; vc=[209,118,55.9]; zc=[0.233,0.224,0.229]; pc=[47.01,80.97,220.55]; 
//B(1,:)=w; B(2,:)=tc; B(3,:)=vc; B(4,:)=zc; B(5,:)=pc;
//
//tab=phiCM(TsisK0,Psis_bar,cat_mayor,B,opi,opB,n,pathDir)               
//disp(tab)

//
//Tsis=334.09455; //solución ideal, phi
//Tsis=334.0903 //solucion real, phi

//n=3 //con NRTIL
//Tsis=334.580401; //solución ideal
//Tsis=334.525972 //solucion real

//Psis=101.33/100; vc1=[14.3145,2756.22,228.06]; vc2=[16.5785,3638.27,239.5]; vc3=[16.3872,3885.7,230.17] 
//vant=[vc1;vc2;vc3]

//opB=1//sin coeficientes del virial
//w=[0.307,0.564,0.345]; tc=[508.2,512.6,647.1]; vc=[209,118,55.9]; zc=[0.233,0.224,0.229]; pc=[47.01,80.97,220.55]; 
//B(1,:)=w; B(2,:)=tc; B(3,:)=vc; B(4,:)=zc; B(5,:)=pc;


//y=[0.533339,0.362581,0.10408] //con Wilson
//y=[0.529577,0.366749,0.103674] //con NRTL

//tab_calc=phiCM(Tsis,Psis,vant,B,opi,opB,n) //solucion ideal
//tab_calc=phiCM(Tsis,Psis,vant,B,opi,opB,n,y) //solucion real
//print(tab_calc)
//clear B
//
//n=4
////sistema n-hexano(1)/etanol(2)/metilciclopentano(3)/benceno(4)
//Psis=1.01325; Tsis=61
//cpre1=[13.821633,2697.55,224.37]; cpre2=[16.896933,3803.98,231.47];
//cpre3=[13.787333,2731,226.04]; cpre4=[13.885833,2788.51,220.79];
//bec=[4]; opa=1; 
//v=[127.301,58.68,109.67,89.41]
//a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9]; a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
//aij=np.zeros(n,n)
//aij[0,:]=a1j(:); aij[1,:]=a2j(:); aij[2,:]=a3j(:); aij[3,:]=a4j(:); prop=[v,aij]
//
//pathDir1=os.path.abspath(r"C:\Users\RAZZ\Desktop\tesis\version12\Python\opuIII\DestilacionInstantanea_valoresK"); 
//cat1=[Psis,Tsis,bec,cpre1,pathDir1]; cat2=[Psis,Tsis,bec,cpre2,pathDir1];
//cat3=[Psis,Tsis,bec,cpre3,pathDir1]; cat4=[Psis,Tsis,bec,cpre4,pathDir1]
//cat_mayor=[cat1,cat2,cat3,cat4]; 
//
//opB=1 //sin coeficientes del virial
//whex=0.301; wet=0.645; wmcp=0.23; wben=0.21; wsus=[whex,wet,wmcp,wben]; B(1,:)=wsus
//tchex=507.6; tcet=513.9; tcmcp=532.8; tcben=562.2; tcsus=[tchex,tcet,tcmcp,tcben]; B(2,:)=tcsus
//vchex=371; vcet=167; vcmcp=319; vcben=259; vcsus=[vchex,vcet,vcmcp,vcben]; B(3,:)=vcsus
//zchex=0.266; zcet=0.24; zcmcp=0.272; zcben=0.271;zcsus=[zchex,zcet,zcmcp,zcben]; B(4,:)=zcsus
//pchex=30.25; pcet=61.48; pcmcp=37.85; pcben=48.98;pcsus=[pchex,pcet,pcmcp,pcben]; B(5,:)=pcsus

//solucion ideal 
//opi=1; Tsis=61+273.15
//B11=-1360.1; B22=-1174.7; B33=-1191.9; B44=-1086.9; B=[B11,B22,B33,B44]

//solucion real
//Tsis=334.15
//opB=2 //con coeficientes del virial
//opi=2 
//B=np.zeros(n,n)
//B11=-1360.1; B12=-657; B13=-1274.2; B14=-1218.8; B[0,:]=[B11,B12,B13,B14]
//B21=B12; B22=-1174.7; B23=-621.8; B24=-589.7; B[1,:]=[B21,B22,B23,B24]
//B31=B13; B32=B23; B33=-1191.9; B34=-1137.9; B[2,:]=[B31,B32,B33,B34]
//B41=B14; B42=B24; B43=B34; B44=-1086.9; B[3,:]=[B41,B42,B43,B44] //solucion real
//////
//y=[0.25,0.4,0.2,0.15]
//
//cat1=phiCM(Tsis,Psis,cat_mayor,B,opi,opB,n,pathDir1,y)
//print("\n")
//print(cat1)
//
