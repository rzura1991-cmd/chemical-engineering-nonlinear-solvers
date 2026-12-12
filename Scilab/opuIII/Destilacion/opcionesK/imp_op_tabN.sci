
function imp_op_tabN(vri,imp,name1,nfile)
    
    st3="iter   raiz    fx   %error"
    st4=name1
    
    if length(imp)==2 then
        op_imp=imp(1); dt=imp(2)
    else
        op_imp=imp(1)
    end
     
    if op_imp==2
                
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
                            
        name2="data_vri"+string(sdat)+".csv"
       //disp(name2)          
        filename = fullfile(dir2,name2);        
        comments=[st3; st4]
        csvWrite(vri, filename, ',',[],[],comments);  
        mgetl(filename)          
           
    end    
endfunction
