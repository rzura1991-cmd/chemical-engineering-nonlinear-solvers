
//disp(pathDir)
////////

//op_gid=1 //raoult modificada
//op_gid=2 //formulación gamma-phi
//n=2 //sistema 1-propanol(1) / agua(2)
//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//n=4 //sistema n-hexano(1) / etanol(2) / metilciclopentano(3) / benceno(4)

//////

function lpKT=calc_lpk_t(n,op_gid,opi,opB,op_bk,imp,z,dir1,pathDir)

    dir1_ec_vapBRt=dir1+"ec_vapBRt.sci";  //disp(dir1_ec_vapBRt)
    exec(dir1_ec_vapBRt,-1);
    dir1_prop_BRt=dir1+"prop_BRt.sce"; //disp(dir1_prop_BRt)
    exec(dir1_prop_BRt,-1); 
            
    lec_vap=ec_vapBRt(n,op_gid,opi,opB,op_bk,pathDir)
    gid=lec_vap(1); cat_mayor=lec_vap(2); 
    
//    disp("cat_mayor")
//    disp(cat_mayor)
    //printf("linea 11 lpKT"); disp(gid)

    act_phi_prop=prop_BRt(n,z,gid,cat_mayor,imp,dir1,pathDir)

    if n==2 then
        if op_gid==0
            catagl1=act_phi_prop(1);
            catB=catagl1(1); tbur=catB(3); 
            catR=catagl1(2); tro=catR(3); 
        
            vt=[tbur;tro]
            lpKT=list(vt,cat_mayor)    
        
        elseif op_gid==1
            catagl1=act_phi_prop(1); prop_t1=act_phi_prop(2)
            catagl2=act_phi_prop(3); prop_t2=act_phi_prop(4)  
               
            opa=1
            catB1=catagl1(1); tbur1=catB1(3); cofbur1=catB1(6); 
            catR1=catagl1(2); tro1=catR1(3); cofro1=catR1(6); 
        
            vt1=[tbur1;tro1]; vcof1=[cofbur1;cofro1]
            lpar_cact1=list(opa,prop_t1(1)) //recordar que prop_t1=list(prop1)                        
            lpK1=list(vt1,cat_mayor,lpar_cact1,vcof1)                
               
            opa=2
            catB2=catagl2(1); tbur2=catB2(3); cofbur2=catB2(6);
            catR2=catagl2(2); tro2=catR2(3); cofro2=catR2(6); 
        
            vt2=[tbur2;tro2]; vcof2=[cofbur2;cofro2]
            lpar_cact2=list(opa,prop_t2(1)) //recordar que prop_t1=list(prop1)                        
            lpK2=list(vt2,cat_mayor,lpar_cact2,vcof2)  
                        
            lpKT=list(lpK1,lpK2)              
        
        elseif op_gid==2
            catagl1=act_phi_prop(1); prop_t1=act_phi_prop(2)
            catagl2=act_phi_prop(3); prop_t2=act_phi_prop(4)
           
            opa=1
            catB1=catagl1(1); tbur1=catB1(3); cofbur1=catB1(6); phibur1=catB1(7)
            catR1=catagl1(2); tro1=catR1(3); cofro1=catR1(6); phiro1=catR1(7)
        
            vt1=[tbur1;tro1]; vcof1=[cofbur1;cofro1]; vphi1=[phibur1;phiro1]
            lpar_cact1=list(opa,prop_t1(1)) //recordar que prop_t1=list(prop1,B) 
            lpar_phi1=prop_t1(2) 
            lpK1=list(vt1,cat_mayor,lpar_cact1,vcof1,lpar_phi1,vphi1)  
               
            opa=2
            catB2=catagl2(1); tbur2=catB2(3); cofbur2=catB2(6); phibur2=catB2(7)
            catR2=catagl2(2); tro2=catR2(3); cofro2=catR2(6); phiro2=catR2(7)
        
            vt2=[tbur2;tro2]; vcof2=[cofbur2;cofro2]; vphi2=[phibur2;phiro2]
            lpar_cact2=list(opa,prop_t2(1)) //recordar que prop_t1=list(prop1) 
            lpar_phi2=prop_t2(2) 
            lpK2=list(vt2,cat_mayor,lpar_cact2,vcof2,lpar_phi2,vphi2)  
         
            lpKT=list(lpK1,lpK2)
        end
    
    elseif n==3
        if op_gid==0
            catagl1=act_phi_prop(1);
            catB=catagl1(1); tbur=catB(3); 
            catR=catagl1(2); tro=catR(3); 
        
            vt=[tbur;tro]
            lpKT=list(vt,cat_mayor)    
        
        elseif op_gid==1
            catagl1=act_phi_prop(1); prop_t1=act_phi_prop(2)
            catagl2=act_phi_prop(3); prop_t2=act_phi_prop(4)    
        
            opa=1
            catB1=catagl1(1); tbur1=catB1(3); cofbur1=catB1(6);
            catR1=catagl1(2); tro1=catR1(3); cofro1=catR1(6); 
            
            vt1=[tbur1;tro1]; vcof1=[cofbur1;cofro1]; 
            lpar_cact1=list(opa,prop_t1(1)) //recordar que prop_t1=list(prop1,B) 
            lpK1=list(vt1,cat_mayor,lpar_cact1,vcof1)  
               
            opa=2
            catB2=catagl2(1); tbur2=catB2(3); cofbur2=catB2(6); 
            catR2=catagl2(2); tro2=catR2(3); cofro2=catR2(6); 
        
            vt2=[tbur2;tro2]; vcof2=[cofbur2;cofro2]; 
            lpar_cact2=list(opa,prop_t2(1)) //recordar que prop_t1=list(prop1) 
            lpK2=list(vt2,cat_mayor,lpar_cact2,vcof2)  
        
            lpKT=list(lpK1,lpK2)
        
        elseif op_gid==2
            catagl1=act_phi_prop(1); prop_t1=act_phi_prop(2)
            catagl2=act_phi_prop(3); prop_t2=act_phi_prop(4)
        
            opa=1
            catB1=catagl1(1); tbur1=catB1(3); cofbur1=catB1(6); phibur1=catB1(7)
            catR1=catagl1(2); tro1=catR1(3); cofro1=catR1(6); phiro1=catR1(7)
        
            vt1=[tbur1;tro1]; vcof1=[cofbur1;cofro1]; vphi1=[phibur1;phiro1]
            lpar_cact1=list(opa,prop_t1(1)) //recordar que prop_t1=list(prop1,B) 
            lpar_phi1=prop_t1(2) 
            lpK1=list(vt1,cat_mayor,lpar_cact1,vcof1,lpar_phi1,vphi1)  
               
            opa=2
            catB2=catagl2(1); tbur2=catB2(3); cofbur2=catB2(6); phibur2=catB2(7)
            catR2=catagl2(2); tro2=catR2(3); cofro2=catR2(6); phiro2=catR2(7)
        
            vt2=[tbur2;tro2]; vcof2=[cofbur2;cofro2]; vphi2=[phibur2;phiro2]
            lpar_cact2=list(opa,prop_t2(1)) //recordar que prop_t1=list(prop1) 
            lpar_phi2=prop_t2(2) 
            lpK2=list(vt2,cat_mayor,lpar_cact2,vcof2,lpar_phi2,vphi2) 
        
            lpKT=list(lpK1,lpK2)

        end
    
    elseif n==4
        if op_gid==0
            catagl1=act_phi_prop(1);// disp(catagl1)
            
            catB=catagl1(1); tbur=catB(3); 
            catR=catagl1(2); tro=catR(3); 
        
            vt=[tbur;tro]
            lpKT=list(vt,cat_mayor)    
        
        elseif op_gid==1
            catagl1=act_phi_prop(1); prop_t1=act_phi_prop(2)
        
            opa=1
            catB1=catagl1(1); tbur1=catB1(3); cofbur1=catB1(6);
            catR1=catagl1(2); tro1=catR1(3); cofro1=catR1(6); 
        
            vt1=[tbur1;tro1]; vcof1=[cofbur1;cofro1]; 
            lpar_cact1=list(opa,prop_t1(1)) //recordar que prop_t1=list(prop1,B) 
            lpKT=list(vt1,cat_mayor,lpar_cact1,vcof1)          
            
//            disp("Este es lpK1")
//            disp(lpKT)
//        
        elseif op_gid==2
            catagl1=act_phi_prop(1); prop_t1=act_phi_prop(2)
        
            opa=1
            catB1=catagl1(1); tbur1=catB1(3); cofbur1=catB1(6); phibur1=catB1(7)
            catR1=catagl1(2); tro1=catR1(3); cofro1=catR1(6); phiro1=catR1(7)
        
            vt1=[tbur1;tro1]; vcof1=[cofbur1;cofro1]; vphi1=[phibur1;phiro1]
            lpar_cact1=list(opa,prop_t1(1)) //recordar que prop_t1=list(prop1,B) 
            lpar_phi1=prop_t1(2) 
            lpKT=list(vt1,cat_mayor,lpar_cact1,vcof1,lpar_phi1,vphi1)          
            
//            disp("linea 160")
//            disp(vt1)
        end
    end

endfunction

