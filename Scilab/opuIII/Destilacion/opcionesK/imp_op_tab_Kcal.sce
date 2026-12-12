
function imp_op_tab_Kcal(tab_g2,n,car1,car2_1,car2_2,car2_3,car3,pathDir,imp,nfile,name1)
    
    if length(imp)==2 then
        op_imp=imp(1); dt=imp(2)
    else
        op_imp=imp(1)
    end

    
    path1=pathDir+"opcionesK\\"; chdir(path1); 
    dir1=path1+"imp_tab.sce"; exec(dir1,-1)
    
    [tab1A,tab1C]=comptab_impK(n,car1,car2_1,car3); [tab2A,tab2C]=comptab_impK(n,car1,car2_2,car3); 
    [tab3A,tab3C]=comptab_impK(n,car1,car2_3,car3); 
    
    tabA=[tab1A,tab2A,tab3A]; tabC=[tab1C,tab2C,tab3C]
                 
    //disp(tab_g2)
            
    if op_imp==1 then
        st_titulo="\nTablas de cálculo del punto de "+name1+"\n"
        printf(st_titulo)
        printf(tab1A); printf(tab1C)
        disp(tab_g2(1)); 
    
        printf(tab2A); printf(tab2C)  
        disp(tab_g2(2)); 

        printf(tab3A); printf(tab3C)
        disp(tab_g2(3));     
              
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
        
        
        cad=["valores_x","valores_y","valores_K"]
        for i=1:3
            name2="data"+cad(i)+string(sdat)+".csv"
            //disp(name2)          
            filename = fullfile(dir2,name2);        
            comments=[tabA(i); tabC(i)]
            csvWrite(tab_g2(i), filename, ',',[],[],comments);  
            mgetl(filename)         
        end  

        printf("\nLos archivos del punto de "+name1+" se encuentran guardados en: \n\n")
        disp(dir2)    
    end    
endfunction

//coetf_g1=zeros(2,6); coetf_g2=zeros(2,6); coetf_g3=zeros(2,6); coetf_g4=zeros(2,6)
//coetf_g1(1:2,:)=1.000001; coetf_g2(1:2,:)=1.000001; coetf_g3(1:2,:)=1.000001; coetf_g4(1:2,:)=1.000001
//coetf_gru=list(coetf_g1,coetf_g2,coetf_g3,coetf_g4)

//n=4; car1="T"; car2="Tem"; car3="x"; 
//pathDir="C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Scilab\\opuIII\\DestilacionInstantanea_valoresK\\" 
//pathDir=r"C:\Users\RAZZ\Desktop"
//op_imp=2; dat=getdate(); imp=list(op_imp,dat); disp(imp); disp(imp(2))
//nfile="\BurbujaT"; name="Burbuja T"
//imp_op_tab(coetf_gru,n,car1,car2,car3,pathDir,imp,nfile,name) 
