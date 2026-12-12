
function imp_op_tab(coetf_g2,n,car1,car2,car3,pathDir,imp,nfile,name1)
    
    if length(imp)==2 then
        op_imp=imp(1); dt=imp(2)
    else
        op_imp=imp(1)
    end
    
//    disp("Este es imp")
//    disp(imp)
//    disp("Este es pathDir")
//    disp(pathDir)
    path1=pathDir+"opcionesK\\"; chdir(path1); 
    dir1=path1+"imp_tab.sce"; exec(dir1,-1)
    
    [st3c,st4c]=comptab_imp(n,car1,car2,car3); [st3p,st4p]=pstab_imp(n,car1,car3); 
    [st3a,st4a]=coactab_imp(n,car1,car3); [st3f,st4f]=phitab_imp(n,car1,car3)  
    
    st3_g=[st3c,st3p,st3a,st3f]; st4_g=[st4c,st4p,st4a,st4f];            
    //disp(st3_g); disp(st4_g)
    //    print(tab1); #print(tab2); print(tab3)
    //   print(tabB)
       
    //    print(int(ns))
            
    if op_imp==1 then
        st_titulo="\nTablas de cálculo del punto de "+name1+"\n"
        printf(st_titulo)
        printf(st3c); printf(st4c)
        disp(coetf_g2(1)); 
    
        printf(st3p); printf(st4p)  
        disp(coetf_g2(2)); 

        printf(st3a); printf(st4a)
        disp(coetf_g2(3)); 
    
        printf(st3f); printf(st4f)
        disp(coetf_g2(4));             
              
    elseif op_imp==2
                
        sdat=0; l=length(dt)
        
        for i=1:l
            sdat=dt(i)+sdat
        end        
        
        chdir(pathDir); //disp(pathDir)
        dir1=fullpath("..\Archivos_usuario"); chdir(dir1)
        //disp(dir1)
        dir2=dir1+"\tablas"+string(sdat)+nfile;
        mkdir(dir2)
        //disp(dir2)
        
        
        cad=["comp","Psat","coet_act","Phi"]
        for i=1:4
            name2="data"+cad(i)+string(sdat)+".csv"
            //disp(name2)          
            filename = fullfile(dir2,name2);        
            comments=[st3_g(i); st4_g(i)]
            csvWrite(coetf_g2(i), filename, ',',[],[],comments);  
            mgetl(filename)         
        end  
           
        printf("\nLos archivos del punto de "+name1+" se encuentran guardados en: \n\n")
        disp(dir2)    
    end    
endfunction

//coetf_g1=zeros(2,6); coetf_g2=zeros(2,6); coetf_g3=zeros(2,6); coetf_g4=zeros(2,6)
//coetf_g1(1:2,:)=1.000001; coetf_g2(1:2,:)=1.000001; coetf_g3(1:2,:)=1.000001; coetf_g4(1:2,:)=1.000001
//coetf_gru=list(coetf_g1,coetf_g2,coetf_g3,coetf_g4)
//
//n=4; car1="T"; car2="Tem"; car3="x"; 
//pathDir="C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Scilab\\opuIII\\Destilacion\\" 
//op_imp=2; dat=getdate(); imp=list(op_imp,dat); disp(imp); disp(imp(2))
//nfile="\BurbujaT"; name="Burbuja T"
//imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name) 
//
