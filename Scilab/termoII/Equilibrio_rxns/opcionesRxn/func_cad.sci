
function [st3,st4]=cad_comp_imp(car,n)
    st1=[]; st2=[]; st3=""; st4=""
    
    for i=1:n
        if n==2
            if i==1
                st1(i)="\n\t"+car+string(i)+"=%6.5f y "
                st2_1=car+"("; st2_2=string(i); st2_3="), "  
                st2(i)=st2_1+st2_2+st2_3
            
            elseif i==2
                st1(i)=car+string(i)+"=%6.5f\n"
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3
            end
                
        elseif n~=2
            if i~=n
                if i~=n-1
                    if i==1
                        st1(i)="\n\t"+car+string(i)+"=%6.5f, "
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3
                    
                    elseif i~=1
                        st1(i)=car+string(i)+"=%6.5f, "
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3
                    end
                    
                elseif i==n-1
                    st1(i)=car+string(i)+"=%6.5f y "   
                    st2_1=car+"("; st2_2=string(i); st2_3="), "
                    st2(i)=st2_1+st2_2+st2_3
                end
                
            elseif i==n
                st1(i)=car+string(i)+"=%6.5f\n"
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3   
            end
       end
       st3=st3+st1(i)
       st4=st4+st2(i)
    end
        
endfunction


function c=com_ing(n,car,sf_aux1,sf_aux2,sf_aux3)
    st2=""
    //disp(n)
    for i=1:n   
        if i~=n
            s2=car; s3=string(i); s6=", "
            st(i)=s2+s3+s6

        elseif i==n
            s2=car; s3=string(i); s6=": "; 
            st(i)=s2+s3+s6
        end  
        //disp(st(i))
        st2=st2+st(i)               
    end    
    
    printf(sf_aux1)
    
    c_st=input(st2,"string");
    ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
    //disp(aijtem)
        
    cdc=(type(ctem2)~=1 | vs1~=n | and(ctem2<0))
                      
    while cdc
        printf(sf_aux2)
        printf(sf_aux3);
        printf(sf_aux1)
        
        c_st=input(st2,"string");
        ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
                 
        cdc=(type(ctem2)~=1 | vs1~=n | and(ctem2<0))
    end
    clear vs1; clear s1; clear st2, clear sf_aux
       
    c=zeros(1,n)
    c(:)=ctem2(:);
endfunction


function c=com_ingR(n,car,sf_aux1,sf_aux2,sf_aux3)
    st2=""
    //disp(n)
    for i=1:n   
        if i~=n
            s2=car; s3=string(i); s6=", "
            st(i)=s2+s3+s6

        elseif i==n
            s2=car; s3=string(i); s6=": "; 
            st(i)=s2+s3+s6
        end  
        //disp(st(i))
        st2=st2+st(i)               
    end    
    
    printf(sf_aux1)
    
    c_st=input(st2,"string");
    ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
    //disp(aijtem)
        
    cdc=(type(ctem2)~=1 | vs1~=n | and(ctem2>0))
                      
    while cdc
        printf(sf_aux2)
        printf(sf_aux3);
        printf(sf_aux1)
        
        c_st=input(st2,"string");
        ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
                 
        cdc=(type(ctem2)~=1 | vs1~=n | and(ctem2>0))
    end
    clear vs1; clear s1; clear st2, clear sf_aux
       
    c=zeros(1,n)
    c(:)=ctem2(:);
endfunction


function st4=func_def(car,lf,n)
    
    st4=""    
    
    for i=1:n        
        st2_1=car; st2_2=string(i); st2_3="=lf("; st2_4=string(i); st2_5="); "
        st2(i)=st2_1+st2_2+st2_3+st2_4+st2_5
                             
        st4=st4+st2(i)
    end
        
endfunction


function st4=func_cad_impH(car,lc,lv,n)
    st4=""    
    
    for i=1:n
        //disp(i)
        if i~=n
            st2_0=string(lv(i))+"*"; //disp(st2_0)
            st2_1=car; st2_2=string(i); st2_3="("; st2_4="t,"; st2_5="lc("+string(i)+")"; st2_6=")+";
            st2(i)=st2_0+st2_1+st2_2+st2_3+st2_4+st2_5+st2_6; //disp(st2(i))
            
        elseif i==n
            st2_0=string(lv(i))+"*"      
            st2_1=car; st2_2=string(i); st2_3="("; st2_4="t,"; st2_5="lc("+string(i)+")"; st2_6=")";
            //disp(st2_4)
            st2(i)=st2_0+st2_1+st2_2+st2_3+st2_4+st2_5+st2_6; //disp(st2(i))
        end
       st4=st4+st2(i)
    end
        
endfunction


function st4=func_cad_impS(car,lc,lv,n)
    st4=""    
    
    for i=1:n
        //disp(i)
        if i~=n
            st2_0=string(lv(i))+"*"
            st2_1=car; st2_2=string(i); st2_3="("; st2_4="t,"; st2_5="lc("+string(i)+")"; st2_6=")/t+";
            st2(i)=st2_0+st2_1+st2_2+st2_3+st2_4+st2_5+st2_6; //disp(st2(i))
            
        elseif i==n
            st2_0=string(lv(i))+"*"
            st2_1=car; st2_2=string(i); st2_3="("; st2_4="t,"; st2_5="lc("+string(i)+")"; st2_6=")/t";
            //disp(st2_4)
            st2(i)=st2_0+st2_1+st2_2+st2_3+st2_4+st2_5+st2_6; //disp(st2(i))
        end
       st4=st4+st2(i)
    end
        
endfunction

