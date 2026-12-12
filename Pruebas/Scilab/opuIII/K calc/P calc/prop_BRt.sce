
//op_gid=1 //raoult modificada
//op_gid=2 //formulación gamma-phi
//n=2 //sistema 1-propanol(1) / agua(2)
//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//n=4 //sistema n-hexano(1) / etanol(2) / metilciclopentano(3) / benceno(4)

/////////

function act_phi_prop=prop_BRt(n,z,gid,cat_mayor,imp,dir1,pathDir)

    dir1_1=dir1+"Baterias_pruebas_calK_vap_Bt.sce"; exec(dir1_1,-1)
    dir1_2=dir1+"Baterias_pruebas_calK_vap_Rt.sce"; exec(dir1_2,-1)
    
    if length(gid)==1 then
        op_gid=gid(1); 
        
    elseif op_gid==2
        op_gid=gid(1); opi=gid(2); opB=gid(3)
    end
            
    if n==2 then
        compx(1,:)=z(1,:); compy(1,:)=z(1,:); Psis=101.33  
        
        if length(gid)==1
            op_gid=gid(1)
            
            if op_gid==0                
                opa=0; prop=0  
                catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
                catag1B=catagltB(1)

                catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
                catag1R=catagltR(1)
                
                catagl1=list(catag1B,catag1R)
                prop_t1=list(prop)
                
                act_phi_prop=list(catagl1,prop_t1)
                
            elseif op_gid==1
                
                //evaluación con Wilson
                opa=1
                v=[75.14,18.07]; aij=[0,775.48;1351.9,0]; prop1=list(v,aij)
                    
                prop_t1=list(prop1)
                //evaluación con NRTL     
                opa=2
                alf=[0,0.5081,;0.5081,0]; bij=[0,500.4;1636.57,0]; prop2=list(alf,bij)              
                
                catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
                catag1B=catagltB(1); catag2B=catagltB(2)
                
                catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
                catag1R=catagltR(1); catag2R=catagltR(2)

                catagl1=list(catag1B,catag1R); catagl2=list(catag2B,catag2R)  
                prop_t1=list(prop1); prop_t2=list(prop2)  
            
                act_phi_prop=list(catagl1,prop_t1,catagl2,prop_t2)
                        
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
            aij=[0,775.48;1351.9,0]; prop1=list(v,aij)
                        
            //evaluación con NRTL              
            opa=2
            alf=[0,0.5081,;0.5081,0];
            bij=[0,500.4;1636.57,0]; prop2=list(alf,bij)             
            
            catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
            catag1B=catagltB(1); catag2B=catagltB(2)
                
            catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
            catag1R=catagltR(1); catag2R=catagltR(2)

            catagl1=list(catag1B,catag1R); catagl2=list(catag2B,catag2R)  
            prop_t1=list(prop1,B); prop_t2=list(prop2,B)  
            
            act_phi_prop=list(catagl1,prop_t1,catagl2,prop_t2)
            
        end
        
    elseif n==3  
        compx(1,:)=z(1,:); compy(1,:)=z(1,:); Psis=101.33
                
        if length(gid)==1
            op_gid=gid(1) 
            
            if op_gid==0 
                opa=0; prop=0;
                catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
                catag1B=catagltB(1)

                catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
                catag1R=catagltR(1)
                
                catagl1=list(catag1B,catag1R)
                prop_t1=list(prop)
                
                act_phi_prop=list(catagl1,prop_t1)   
                    
            elseif op_gid==1

                //evaluación con Wilson
                opa=1
                v=[74.05,40.73,18.07];
                aij=[0,-161.88,291.27;583.11,0,107.38;1448.01,469.55,0]; prop1=list(v,aij)   
                
                //evaluación con NRTL
                opa=2
                alf=[0,0.3084,0.5343;0.3084,0,0.2994;0.5343,0.2994,0];
                bij=[0,184.7,631.05;222.64,0,-253.88;1197.41,845.21,0]; prop2=list(alf,bij)
                
                catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
                catag1B=catagltB(1); catag2B=catagltB(2)
                
                catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
                catag1R=catagltR(1); catag2R=catagltR(2)

                catagl1=list(catag1B,catag1R); catagl2=list(catag2B,catag2R)  
                prop_t1=list(prop1); prop_t2=list(prop2)  
            
                act_phi_prop=list(catagl1,prop_t1,catagl2,prop_t2)
                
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
            aij=[0,-161.88,291.27;583.11,0,107.38;1448.01,469.55,0]; prop1=list(v,aij)
            
            //evaluación con NRTL
            opa=2
            alf=[0,0.3084,0.5343;0.3084,0,0.2994;0.5343,0.2994,0];
            bij=[0,184.7,631.05;222.64,0,-253.88;1197.41,845.21,0]; prop2=list(alf,bij) 
                
            catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
            catag1B=catagltB(1); catag2B=catagltB(2)
                
            catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
            catag1R=catagltR(1); catag2R=catagltR(2)

            catagl1=list(catag1B,catag1R); catagl2=list(catag2B,catag2R)  
            prop_t1=list(prop1,B); prop_t2=list(prop2,B)  
            
            act_phi_prop=list(catagl1,prop_t1,catagl2,prop_t2)
         end
        
    elseif n==4
        compx(1,:)=z(1,:); compy(1,:)=z(1,:); Psis=101.325
        
        if length(gid)==1
            op_gid=gid(1)    
            
            if op_gid==0
                opa=0; prop=0           
                catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
                catag1B=catagltB(1)

                catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
                catag1R=catagltR(1)
                
                catagl1=list(catag1B,catag1R)
                prop_t1=list(prop)
                
                act_phi_prop=list(catagl1,prop_t1)      
                
            elseif op_gid==1
                //evaluacion con Wilson
                opa=1                
                v=[127.301,58.68,109.67,89.41]
                a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9];
                a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
                aij(1,1:4)=a1j; aij(2,1:4)=a2j; aij(3,1:4)=a3j; aij(4,1:4)=a4j

                prop1=list(v,aij)
                
                catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
                catag1B=catagltB(1)
                
                catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
                catag1R=catagltR(1)

                catagl1=list(catag1B,catag1R)    
                prop_t1=list(prop1)
                
                act_phi_prop=list(catagl1,prop_t1) 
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

            prop1=list(v,aij)
            
            catagltB=bat_opuIII_ELV_Bt(n,compx,gid,cat_mayor,imp,pathDir)     
            catag1B=catagltB(1)
               
            catagltR=bat_opuIII_ELV_Rt(n,compy,gid,cat_mayor,imp,pathDir)
            catag1R=catagltR(1)

            catagl1=list(catag1B,catag1R)      
            prop_t1=list(prop1,B)
            
            act_phi_prop=list(catagl1,prop_t1)     
        end        
    end
    
endfunction
