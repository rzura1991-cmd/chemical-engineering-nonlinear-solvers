//entrada de datos

//pathname = get_absolute_file_path('op2cB.sci'); cd(pathname)


function lpK=opdK(op_gid,op_p,ct)        
    
    lbur=ct(1); lroc=ct(2); 
   
    if op_gid==0
        if op_p==1   
             pbur=lbur(2); proc=lroc(2); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio    
             vp=[pbur;proc] 
             cat_mayor=ct(3)
             lpK=list(vp,cat_mayor)
            
        elseif op_p==2
            
            tbur=lbur(3); troc=lroc(3); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio
            vt=[tbur;troc]
            cat_mayor=ct(3)
            lpK=list(vt,cat_mayor)
        end          
    
    elseif op_gid==1
                  
        if op_p==1 
            
             pbur=lbur(2); proc=lroc(2); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio             
             vp=[pbur;proc]
             cat_mayor=ct(3)
                
             cofbur=lbur(6); cofroc=lroc(6); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio
             vcof=[cofbur;cofroc]
             
             lopa_cact=ct(4); lprop_cact=ct(5)
             lpar_cact=list(lopa_cact,lprop_cact)
             
             lpK=list(vp,cat_mayor,lpar_cact,vcof)            
            
        elseif op_p==2            
            
            tbur=lbur(3); troc=lroc(3); //el primer valor de la lista lbur y lro es una cadena de texto que identifica          
            //disp("tbur"); disp(tbur)
            //disp("troc"); disp(troc)
            
             //a la sublista del punto de burbuja o de rocio
            vt=[tbur;troc]
            
            cat_mayor=ct(3)
            
            cofbur=lbur(6); cofroc=lroc(6); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio
            vcof=[cofbur;cofroc]
            
            lopa_cact=ct(4); lprop_cact=ct(5)
            lpar_cact=list(lopa_cact,lprop_cact)
             
            lpK=list(vt,cat_mayor,lpar_cact,vcof)                                                   
        end       
        
    elseif op_gid==2
        if op_p==1                                      
             pbur=lbur(2); proc=lroc(2); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio
             vp=[pbur;proc]
             
             cat_mayor=ct(3)   
                       
             cofbur=lbur(6); cofroc=lroc(6); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio
             vcof=[cofbur;cofroc]
             
             lopa_cact=ct(4); lprop_cact=ct(5)
             lpar_cact=list(lopa_cact,lprop_cact)
             
             phibur=lbur(7); phiroc=lroc(7); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio
             vphi=[phibur;phiroc]
                          
             lpar_phi=ct(6); //disp(phibur); disp(phiroc)
             
             lpK=list(vp,cat_mayor,lpar_cact,vcof,lpar_phi,vphi)   
                         
        elseif op_p==2
            
            tbur=lbur(3); troc=lroc(3);
            vt=[tbur;troc]
            
            cat_mayor=ct(3)
            
            cofbur=lbur(6); cofroc=lroc(6);
            vcof=[cofbur;cofroc] 
            
            lopa_cact=ct(4); lprop_cact=ct(5)
            lpar_cact=list(lopa_cact,lprop_cact)
             
            phibur=lbur(7); phiroc=lroc(7); //el primer valor de la lista lbur y lro es una cadena de texto que identifica
             //a la sublista del punto de burbuja o de rocio
            vphi=[phibur;phiroc]
                          
            lpar_phi=ct(6)
             
            lpK=list(vt,cat_mayor,lpar_cact,vcof,lpar_phi,vphi)   
        end               
    end

endfunction
