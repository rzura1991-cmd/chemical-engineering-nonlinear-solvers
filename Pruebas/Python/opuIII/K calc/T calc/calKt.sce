dir1=get_absolute_file_path("calKt.sce"); cd(dir1)
dir2=fullpath("..\..\..\..\\Scilab\\")
pathDir=dir2+"opuIII\\Destilacion\\"; //disp(pathDir)

//disp(pathDir)
////////


//op_gid=1 //raoult modificada
//op_gid=2 //formulación gamma-phi
//n=2 //sistema 1-propanol(1) / agua(2)
//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//n=4 //sistema n-hexano(1) / etanol(2) / metilciclopentano(3) / benceno(4)

/////////

dir1=get_absolute_file_path("Baterias_pruebas_calK_vap_Bt.sce"); cd(dir1)
dir2=fullpath("..\..\..\..\\Scilab\\")
pathDir=dir2+"opuIII\\Destilacion\\"; //disp(pathDir)

//disp(pathDir)

bat_opuIII_ELV_Bt(n,gid,cat_mayor,imp)
