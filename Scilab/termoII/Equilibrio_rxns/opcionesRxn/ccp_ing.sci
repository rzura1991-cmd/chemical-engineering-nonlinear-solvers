//Cálculo de la temperatura en base a las ecuaciones de presion de vapor 
//de Properties of liquids and gases" 4th y 5th bkition

function catg1=ccp_ing(pathDir,st1,Rcons)

    dir1=pathDir+"cal_HSK\CalcDH_DS.sci"; //disp(dir1)
    exec(dir1,-1)
    
    printf("\nIMPORTANTE")
    printf("\nTomar en cuenta en la selección de la ecuación de vapor a ocupar, los intervalos de validez")
    printf("\nde temperatura y presión, en caso de haber disponibilidad.")    
    
    printf("\nElige el libro a ocupar para las constantes de las ecuaciones de presión de vapor")
    printf("\n1.Properties of Liquids and Gases, cuarta edición")
    printf("\n2.Properties of Liquids and Gases, quinta edición")
    printf("\n3.Chemical Engineers Handbook, séptima edición")
    printf("\n4.Chemical Engineers Handbook, octava edición")
    printf("\n5.Introducción a la Termodinámica en Ingeniería Química")
    bk=input("? "); s1=size(bk); vs1=s1(1,2)

    while type(bk)~=1 | vs1~=1 | bk~=[1,2,3,4,5]
        printf("\nDebe ingresar 1, 2, 3, 4 ó 5")
        printf("\nElige el libro a ocupar para las constantes")
        printf("\n1.Properties of Liquids and Gases, cuarta edición")
        printf("\n2.Properties of Liquids and Gases, quinta edición")
        printf("\n3.Chemical Engineers Handbook, séptima edición")
        printf("\n4.Chemical Engineers Handbook, octava edición")
        printf("\n5.Introducción a la Termodinámica en Ingeniería Química")
        bk=input("? "); s1=size(bk); vs1=s1(1,2)
    end
    clear vs1; clear s1

    if bk==3 then        
        printf("\nElige el tipo ecuación de la capacidad calorífica a utilizar")        
        printf("\nA.Ecuación de ajuste hiberbólico")
        printf("\nB.Ecuación de ajuste polinomial de grado 4")
        printf("\nC.Ecuación con términos polinomiales y logarítmicos")
        eco=input("? ","string"); s1=length(eco); 
    
        while s1~=1 | eco~=["A","B","C"]
            printf("\nDebe elegir A, B o C")
            printf("\nA.Ecuación de ajuste hiberbólico")
            printf("\nB.Ecuación de ajuste polinomial de grado 4")
            printf("\nC.Ecuación con términos polinomiales y logarítmicos")
            eco=input("? ","string"); s1=length(eco); 
        end
        clear s1; 
    elseif bk==4
        printf("\nElige el tipo ecuación de la capacidad calorífica a utilizar")        
        printf("\nA.Ecuación de ajuste polinomial de grado 4")
        printf("\nB.Ecuación de ajuste hiberbólico") 
        eco=input("? ","string"); s1=length(eco); 
    
        while s1~=1 | eco~=["A","B"]
            printf("\nDebe elegir A, o B")
            printf("\nA.Ecuación de ajuste polinomial de grado 4")
            printf("\nB.Ecuación de ajuste hiberbólico")
            eco=input("? ","string"); s1=length(eco); 
        end
        clear s1; 
    end
    
    if bk==1
        printf("\nEcuación de ajuste polinomial de grado 3")
        printf("\nIngrese las constantes en el orden indicado.")
                        
        st2="A, B, C, D del compuesto "+st1+" ?:"
        ccp=input(st2,"string");
        ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
        cdc=(type(ccp)~=1 | vs1~=4)
    
        while cdc
            printf("\nError en los datos de entrada")
            printf("\nLa ecuación requiere 4 constantes")
            printf("\nIngrese las constantes en el orden indicado.")
                
            ccp=input(st2,"string");    
            ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
          
            cdc=(type(ccp)~=1 | vs1~=4)
        end
        clear vs1; clear s1;
        
        catg1=list(ccp,cpH_Prausnitz_4ed)        
    
    elseif bk==2
        printf("\nEcuación de ajuste polinomial de grado 4")
        printf("\nIngrese las constantes en el orden indicado.")
            
        st2="a0, a1, a2, a3, a4 del compuesto "+st1+" ?:"
        ccp=input(st2,"string");
        ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
            cdc=(type(ccp)~=1 | vs1~=5)
    
            while cdc
                printf("\nError en los datos de entrada")
                printf("\nLa ecuación requiere 5 constantes")
                printf("\nIngrese las constantes en el orden indicado.")
                
                ccp=input(st2,"string");    
                ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
                cdc=(type(ccp)~=1 | vs1~=5)
            end
            clear vs1; clear s1;
            
            catg1=list(ccp,cpH_Prausnitz_5ed,Rcons)        
                
    elseif bk==3 then
        if eco=="A"
           printf("\nEcuación de ajuste hiberbólico") 
           printf("\nIngrese las constantes en el orden indicado")
           printf("\n.") 
           st2="C1, C2, C3, C4, C5 del compuesto "+st1+" ?:"
           ccp=input(st2,"string");
           ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
           cdc=(type(ccp)~=1 | vs1~=5)
    
           while cdc
               printf("\nError en los datos de entrada")
               printf("\nLa ecuación requiere 5 constantes")
               printf("\nIngrese las constantes de la ecuación en el orden indicado")
                              
               ccp=input(st2,"string");
               ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
               cdc=(type(ccp)~=1 | vs1~=5)
           end
           clear vs1; clear s1;
           
           catg1=list(ccp,cpH_Perry7_1)
               
       elseif eco=="B"
           printf("\nEcuación de ajuste polinomial de grado 4")
           printf("\nIngrese las constantes en el orden indicado.")

           st2="C1, C2, C3, C4, C5 del compuesto "+st1+" ?:"
           ccp=input(st2,"string");                  
           ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
           cdc=(type(ccp)~=1 | vs1~=5)
    
           while cdc
               printf("\nError en los datos de entrada")
               printf("\nLa ecuación requiere 5 constantes")
               printf("\nIngrese las constantes en el orden indicado.")

               ccp=input(st2,"string");               
               ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
               cdc=(type(ccp)~=1 | vs1~=5)
           end
           clear vs1; clear s1;    
            
           catg1=list(ccp,cpH_Perry7_2)
       
       elseif eco=="C"
           printf("\nEcuación con términos polinomiales y logarítmicos")   
           printf("\nIngrese las constantes en el orden indicado.")       
           
           st2="C1, C2, C3, C4 del compuesto "+st1+" ?:"
           ccp=input(st2,"string");
           ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
           cdc=(type(ccp)~=1 | vs1~=4)
    
           while cdc
               printf("\nError en los datos de entrada")
               printf("\nLa ecuación requiere 4 constantes")
               printf("\nEcuación con términos polinomiales y logarítmicos")   
               printf("\nIngrese las constantes en el orden indicado.")       
                            
               ccp=input(st2,"string");
               ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2);
           
               cdc=(type(ccp)~=1 | vs1~=4)
           end
           clear vs1; clear s1; 
           
           catg1=list(ccp,cpH_Perry7_3)
       end
    
    elseif bk==4 then
        
        if eco=="A"
           printf("\nEcuación de ajuste polinomial de grado 4")
           printf("\nIngrese las constantes en el orden indicado.")

           st2="C1, C2, C3, C4, C5 del compuesto "+st1+" ?:"
           ccp=input(st2,"string");                  
           ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
           cdc=(type(ccp)~=1 | vs1~=5)
    
           while cdc
               printf("\nError en los datos de entrada")
               printf("\nLa ecuación requiere 5 constantes")
               printf("\nIngrese las constantes en el orden indicado.")

               ccp=input(st2,"string");               
               ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
               cdc=(type(ccp)~=1 | vs1~=5)
           end
           clear vs1; clear s1;    
           
           catg1=list(ccp,cpH_Perry8_1)
    
        elseif eco=="B"
           printf("\nEcuación de ajuste hiberbólico") 
           printf("\nIngrese las constantes en el orden indicado")
           printf("\n.") 
           st2="C1, C2, C3, C4, C5 del compuesto "+st1+" ?:"
           ccp=input(st2,"string");
           ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
           cdc=(type(ccp)~=1 | vs1~=5)
    
           while cdc
               printf("\nError en los datos de entrada")
               printf("\nLa ecuación requiere 5 constantes")
               printf("\nIngrese las constantes de la ecuación en el orden indicado")
                              
               ccp=input(st2,"string");
               ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
               cdc=(type(ccp)~=1 | vs1~=5)
           end
           clear vs1; clear s1;
           
           catg1=list(ccp,cpH_Perry8_2)
       end
    
    elseif bk==5
        printf("\nEcuación de ajuste polinomial")
        printf("\nIngrese las constantes en el orden indicado.") 
            
        st2="A, B, C, D del compuesto "+st1+" ?:"
        ccp=input(st2,"string");
        ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
        cdc=(type(ccp)~=1 | vs1~=4)
    
        while cdc
            printf("\nError en los datos de entrada")
            printf("\nLa ecuación requiere 4 constantes")
            printf("\nIngrese las constantes en el orden indicado.") 
                
            ccp=input(st2,"string");    
            ccp=evstr(strsplit(ccp,",")); ccp=ccp'; s1=size(ccp); vs1=s1(1,2)
           
            cdc=(type(ccp)~=1 | vs1~=4)
        end
        clear vs1; clear s1;        
        
        catg1=list(ccp,cpH_SVN,Rcons)
    end

endfunction

//pathDir="C:\Users\RAZZ\Desktop\tesis\version12\Scilab\termoII\Equilibrio_rxns\"
//Rcons=8.314
////catalog=list()
////n=1
////
//n=4
//numR=2; numP=1; numI=1; numP2=numR+numP;
//catalog=list()
//for i=1:n
//    if i<=numR
//        st1="R"+string(i)
//    elseif i>numR & i<=numP2
//        st1="P"+string(i-numR)
//    elseif i>numP2
//        st1="I"+string(i-numP2)
//    end
//    printf("\nCONSTANTES PARA EL CÁLCULO DE LA PRESIÓN DE VAPOR DEL COMPUESTO %s\n",st1)   
//    catalog(i)=ccp_ing(pathDir,st1,Rcons)
//end  
//
//disp(catalog)
////
////lc=list(); lf_cpH=list(); lf_cpS=list()
////for i=1:n
////    compt=catalog(i); valc=compt(1); valf_H=compt(2); valf_S=compt(2)
////               
////    if length(compt)==3
////        valc=list(valc,Rcons)
////    end
////    disp(compt); disp("hola compt")
////    disp(valc); disp("hola valc")
////    disp(valf_H); disp("hola valf_H")
////    disp(valf_S); disp("hola valf_S")
////    lc(i)=valc; 
////    lf_cpH(i)=valf_H; 
////    lf_cpS(i)=valf_S
////end
////           
//////Psis=101.33; //las unidades de las presiones deben ser kPa
//////Tsis0=30; TsisK0=Tsis0+273.15; //las unidades de las presiones deben ser K
//////pathDir="C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Scilab\\termoII\\Equilibrio_Fases_Multi\\"
//////st1=string(1)
//////cat1=ccp_ing(pathDir,Psis,TsisK0,st1)
//
