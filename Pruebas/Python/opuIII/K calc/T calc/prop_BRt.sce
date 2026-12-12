
//op_gid=1 //raoult modificada
//op_gid=2 //formulación gamma-phi
//n=2 //sistema 1-propanol(1) / agua(2)
//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//n=4 //sistema n-hexano(1) / etanol(2) / metilciclopentano(3) / benceno(4)

/////////

function prop_BRt(n,gid,cat_mayor,imp,pathDir)
    dir1=pathDir+"temp_cal\\BurbujaT\\BurbT.sci"; exec(dir1,-1)
    dir2=pathDir+"temp_cal\\RocioT\\RoT.sci"; exec(dir2,-1)
    
    if length(imp)==1 then
        op_imp=imp(1)
        
    elseif length(imp)==2
        op_imp=imp(1); dt=imp(2)
    end
    
    if n==2 then
        x=[0.3,0.7]; Psis=101.33                
        
        if length(gid)==1
            op_gid=gid(1)
            
            if op_gid==0
                opa=0; prop=0
                catag1B=yBurbt(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)  
                catag1R=xRot(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)    
                catagl1=list(catag1B,catag1R)
                act_phi_prop=list(catagl1)
                
            elseif op_gid==1
                
                //evaluación con Wilson
                opa=1
                v=[75.14,18.07]; aij=[0,775.48;1351.9,0]; prop1=list(v,aij)
                
                catag1B=yBurbt(x,Psis,cat_mayor,opa,prop1,op_gid,pathDir,n,imp) 
                catag1R=xRot(y,Psis,cat_mayor,opa,prop1,op_gid,pathDir,n,imp)   
                catagl1=list(catag1B,catag1R)
                
                prop_t1=list(prop1)
                //evaluación con NRTL     
                opa=2
                alf=[0,0.5081,;0.5081,0]; bij=[0,500.4;1636.57,0]; prop2=list(alf,bij)              
                
                //printf("linea 31, bat_termoII")
                //disp(x); disp(Psis); disp(opa); disp(prop); disp(op_gid); disp(n); disp(imp)
                
                //printf("cat_mayor = Psis, Tsis, bec, cpre, pathdir")
                //disp(cat_mayor)
                
                catag2B=yBurbt(x,Psis,cat_mayor,opa,prop2,op_gid,pathDir,n,imp)
                catag2R=xRot(y,Psis,cat_mayor,opa,prop2,op_gid,pathDir,n,imp)      
                catagl2=list(catag2B,catag2R)
                
                prop_t2=list(prop2)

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
            
            catag1B=yBurbt(x,Psis,cat_mayor,opa,prop1,op_gid,pathDir,n,imp,B,opi,opB)   
            catag1R=xRot(y,Psis,cat_mayor,opa,prop1,op_gid,pathDir,n,imp,B,opi,opB)   
            catagl1=list(catag1B,catag1R)
            
            prop_t1=list(prop1,B,opi,opB)            
            
            //evaluación con NRTL              
            opa=2
            alf=[0,0.5081,;0.5081,0];
            bij=[0,500.4;1636.57,0]
            prop2=list(alf,bij)        
            
            //disp("linea 61 bat_termoII")
            //disp(opB)            
                
            catag2B=yBurbt(x,Psis,cat_mayor,opa,prop2,op_gid,pathDir,n,imp,B,opi,opB)   
            catag2R=xRot(y,Psis,cat_mayor,opa,prop2,op_gid,pathDir,n,imp,B,opi,opB)   
            catagl2=list(catag2B,catag2R)
            
            prop_t2=list(prop2,B,opi,opB) 
            
            act_phi_prop=list(catagl1,prop_t1,catagl2,prop_t2)            
            
        end
        
    elseif n==3  
        x=[0.3,0.4,0.3]; Psis=101.33
                
        if length(gid)==1
            op_gid=gid(1) 
            
            if op_gid==0 
                opa=0; prop=0
                catag1B=yBurbt(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp) 
                catag1R=xRot(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)  
                catag1=list(catag1B,catag1R)
                act_phi_prop=list(catag1)                
                    
            elseif op_gid==1

                //evaluación con Wilson
                opa=1
                v=[74.05,40.73,18.07];
                aij=[0,-161.88,291.27;583.11,0,107.38;1448.01,469.55,0]
                prop1=list(v,aij)
                
                catag1B=yBurbt(x,Psis,cat_mayor,opa,prop1,op_gid,pathDir,n,imp) 
                catag1R=xRot(y,Psis,cat_mayor,opa,prop1,op_gid,pathDir,n,imp)                   
                catagl1=list(catag1B,catag1R) 
                
                prop_t1=list(prop1)  
                
                //evaluación con NRTL
                opa=2
                alf=[0,0.3084,0.5343;0.3084,0,0.2994;0.5343,0.2994,0];
                bij=[0,184.7,631.05;222.64,0,-253.88;1197.41,845.21,0]
                prop2=list(alf,bij)                
                            
                catag2B=yBurbt(x,Psis,cat_mayor,opa,prop2,op_gid,pathDir,n,imp) 
                catag2R=xRot(y,Psis,cat_mayor,opa,prop2,op_gid,pathDir,n,imp)  
                catagl2=list(catag2B,catag2R) 

                prop_t2=list(prop2)
                                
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
            aij=[0,-161.88,291.27;583.11,0,107.38;1448.01,469.55,0]
            prop1=list(v,aij)
            
            catag1B=yBurbt(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            catag1R=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)   
            catagl1=list(catag1B,catag1R)
            
            prop_t1=list(prop1,B,opi,opB)

            //evaluación con NRTL
            opa=2
            alf=[0,0.3084,0.5343;0.3084,0,0.2994;0.5343,0.2994,0];
            bij=[0,184.7,631.05;222.64,0,-253.88;1197.41,845.21,0]
            prop2=list(alf,bij)                            
            
            catag2=yBurbt(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB) 
            catag2=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)     
            catagl2=list(catag2B,catag2R)
            
            prop_t2=list(prop2,B,opi,opB)
            
            act_phi_prop=list(catagl1,prop_t1,catagl2,prop_t2)
         end
        
    elseif n==4
        x=[0.25,0.4,0.2,0.15]; Psis=101.325
        
        if length(gid)==1
            op_gid=gid(1)    
            
            if op_gid==0
                opa=0; prop=0
                catag1B=yBurbt(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp) 
                catag1R=xRot(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
                catagl1=list(catag1B,catag1R)
                act_phi_prop=list(catagl1)      
                
            elseif op_gid==1
                //evaluacion con Wilson
                opa=1
                v=[127.301,58.68,109.67,89.41]
                a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9];
                a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
                aij(1,1:4)=a1j; aij(2,1:4)=a2j; aij(3,1:4)=a3j; aij(4,1:4)=a4j

                prop=list(v,aij)
                                
                catag1B=yBurbt(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp) 
                catag1R=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp)   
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

            prop=list(v,aij)
              
            catag1B=yBurbt(x,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB) 
            catag1R=xRot(y,Psis,cat_mayor,opa,prop,op_gid,pathDir,n,imp,B,opi,opB)
            catagl1=list(catag1B,catag1R)  
                
            prop_t1=list(prop1,B,opi,opB)
            
            act_phi_prop=list(catagl1,prop_t1)     
        end        
    end
    
endfunction


