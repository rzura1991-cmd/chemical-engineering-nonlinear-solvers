    

function tab=tabK(n,op_bk,op_imp,op_p,dir1tabK)
    
    dir1tabK_1=dir1tabK+"K_ul_impt.sci";
    //disp(dir1tabK)
    exec(dir1tabK_1,-1)
    
    if n==2 | n==3 then
        op_gid=0; opi=1; opB=1
                
        tabT0=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V0=tabT0(1); x0=tabT0(2); y0=tabT0(3); K0=tabT0(4);   
        
        op_gid=1; opi=1; opB=1
        
        disp("linea 15 tabK")
        disp(dir1tabK)
        tabT1=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V1i=[]; x1i=[]; y1i=[]; K1i=[];
        for i=1:2
            tabT1i=tabT1(i);            
            V1i(i)=tabT1i(1); x1i(i)=tabT1i(2); y1i(i)=tabT1i(3); K1i(i)=tabT1i(4);      
        end
            
        op_gid=2; opi=1; opB=1
        
        tabT2_1=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)   
        V2_1i=[]; x2_1i=[]; y2_1i=[]; K2_1i=[];
        for i=1:2
            tabT2_1i=tabT2_1(i); 
            V2_1i(i)=tabT2_1i(1); x2_1i(i)=tabT2_1i(2); y2_1i(i)=tabT2_1i(3); K2_1i(i)=tabT2_1i(4); 
        end

        op_gid=2; opi=2; opB=1

        tabT2_2=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)   
        V2_2i=[]; x2_2i=[]; y2_2i=[]; K2_2i=[];
        for i=1:2
            tabT2_2i=tabT2_2(i); 
            V2_2i(i)=tabT2_2i(1); x2_2i(i)=tabT2_2i(2); y2_2i(i)=tabT2_2i(3); K2_2i(i)=tabT2_2i(4); 
        end
        
        Vtab=[]; xtab=[]; ytab=[]; Ktab=[]; 
        Vxtab=list(); Vytab=list(); VKtab=list(); tab=list()
        for i=1:2
            Vtab(i)=cat(1,V0,V1i(i),V2_1i(i),V2_2i(i))
            xtab(i)=cat(1,x0,x1i(i),x2_1i(i),x2_2i(i))
            ytab(i)=cat(1,y0,y1i(i),y2_1i(i),y2_2i(i))
            Ktab(i)=cat(1,K0,K1i(i),K2_1i(i),K2_2i(i))
            
            Vxtab(i)=cat(2,Vtab,xtab)
            Vytab(i)=cat(2,Vtab,ytab)
            VKtab(i)=cat(2,Vtab,Ktab)
            tab(i)=list(Vxtab,Vytab,VKtab)
        end                
        
    elseif n==4
        op_gid=0; opi=1; opB=1
        tabT0=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V0=tabT0(1); x0=tabT0(2); y0=tabT0(3); K0=tabT0(4);
        disp(x0)
                
        disp("linea 15 tabK")
        disp(dir1tabK)
        
        op_gid=1; opi=1; opB=1
        tabT1=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V1=tabT1(1); x1=tabT1(2); y1=tabT1(3); K1=tabT1(4);
        
        op_gid=2; opi=1; opB=1
        tabT2_11=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V2_11=tabT2_11(1); x2_11=tabT2_11(2); y2_11=tabT2_11(3); K2_11=tabT2_11(4);
        
        op_gid=2; opi=1; opB=2
        tabT2_12=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V2_12=tabT2_12(1); x2_12=tabT2_12(2); y2_12=tabT2_12(3); K2_12=tabT2_12(4);
        
        op_gid=2; opi=2; opB=1
        tabT2_21=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V2_21=tabT2_21(1); x2_21=tabT2_21(2); y2_21=tabT2_21(3); K2_21=tabT2_21(4);      
        
        op_gid=2; opi=2; opB=2
        tabT2_22=K_ul_impt(n,op_gid,opi,opB,op_bk,op_imp,op_p,dir1tabK)
        V2_22=tabT2_22(1); x2_22=tabT2_22(2); y2_22=tabT2_22(3); K2_22=tabT2_22(4);      
         
        sx0=size(x0); sx1=size(x1); sx2_11=size(x2_11); sx2_12=size(x2_12); sx2_21=size(x2_22); sx2_22=size(x2_22);
        cx0=sx0(1,2); cx1=sx1(1,2); cx2_11=sx2_11(1,2); cx2_12=sx2_12(1,2); cx2_21=sx2_21(1,2); cx2_22=sx2_22(1,2);
        disp(cx0); disp(cx1); disp(cx2_11); disp(cx2_12); disp(cx2_21); disp(cx2_22);
        
        Vtab=cat(1,V0,V1,V2_11,V2_12,V2_21,V2_22)
        xtab=cat(1,x0,x1,x2_11,x2_12,x2_21,x2_22)
        ytab=cat(1,y0,y1,y2_11,y2_12,y2_21,y2_22)
        Ktab=cat(1,K0,K1,K2_11,K2_12,K2_21,K2_22)
        
        Vxtab=cat(2,Vtab,xtab)
        Vytab=cat(2,Vtab,ytab)
        VKtab=cat(2,Vtab,Ktab)
        tab=list(Vxtab,Vytab,VKtab)
    end        
    
endfunction

dir1tabK=get_absolute_file_path("tabK.sci"); cd(dir1tabK)
disp(dir1tabK)
n=4
op_bk=2; op_imp=3; op_p=2; 
tab=tabK(n,op_bk,op_imp,op_p,dir1tabK)
disp(tab)
