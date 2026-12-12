//Cálculo de la temperatura en base a las ecuaciones de presion de vapor 
//de Properties of liquids and gases" 4th y 5th bkition

function catg1=cpre_ing(pathDir,p,t,st1)
   
    printf("\nIMPORTANTE")
    printf("\nTome en cuenta en la selección de la ecuación de vapor a ocupar, los intervalos de validez")
    printf("\nde temperatura y presión, en caso de haber disponibilidad.")    
               
    printf("\nElige el libro a ocupar para las constantes de las ecuaciones de presión de vapor")
    printf("\n1.Properties of Liquids and Gases, cuarta edición")
    printf("\n2.Properties of Liquids and Gases, quinta edición")
    printf("\n3.Chemical Engineers Handbook, séptima u octava edición")
    printf("\n4.Introducción a la Termodinámica en Ingeniería Química")
    bk=input("? "); s1=size(bk); vs1=s1(1,2)

    while type(bk)~=1 | vs1~=1 | bk~=[1,2,3,4]
        printf("\nDebe ingresar 1, 2, 3 ó 4")
        printf("\nElige el libro a ocupar para las constantes")
        printf("\n1.Properties of Liquids and Gases, cuarta edición")
        printf("\n2.Properties of Liquids and Gases, quinta edición")
        printf("\n3.Chemical Engineers Handbook, septima u octava edición")
        printf("\n4.Introducción a la Termodinámica en Ingeniería Química")
        bk=input("? "); s1=size(bk); vs1=s1(1,2)
    end
    clear vs1; clear s1

    if bk==1 then
        printf("\nElige la ecuación de presión de vapor a utilizar")
        printf("\nA.Ecuación de Frost-Kalkwarf-Thodos")
        printf("\nB.Ecuación de Wagner")
        printf("\nC.Ecuación de Antoine")
        eco=input("? ","string"); s1=length(eco); 
    
    while s1~=1 | eco~=["A","B","C"]
        printf("\nDebe elegir A, B o C")
        printf("\nElige la ecuación de presión de vapor a utilizar")        
        printf("\nA.Ecuación de Frost-Kalkwarf-Thodos")
        printf("\nB.Ecuación de Wagner")
        printf("\nC.Ecuación de Antoine")
        eco=input("? ","string"); s1=length(eco); 
    end
    clear s1;    
    
    elseif bk==2
        printf("\nElige la ecuación de presión de vapor a utilizar")
        printf("\nA.Ecuación de Antoine")
        printf("\nB.Ecuación de Antoine modificada")
        printf("\nC.Ecuación de Wagner modificada")
        eco=input("? ","string"); s1=length(eco); 
    
        while s1~=1 | eco~=["A","B","C"]
            printf("\nElige la ecuación de presión de vapor a utilizar")
            printf("\nA.Ecuación de Antoine")
            printf("\nB.Ecuación de Frost-Kalkwarf-Thodos")
            printf("\nC.Ecuación de Wagner")
            eco=input("? ","string"); s1=length(eco); 
        end
        clear s1;
    end

    if bk==1 then
        if eco=="A"
           printf("\nEcuación de Frost-Kalkwarf-Thodos")  
           printf("\nIngrese las constantes de la ecuación Frost-Kalkwarf-Thodos en el orden indicado")
           printf("\n.") 
           st2="A, B, C, D del compuesto "+st1+" ?:"
           cpre=input(st2,"string");
           cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
           cdc=(type(cpre)~=1 | vs1~=4)
    
           while cdc
               printf("\nLa ecuación de Frost-Kalwarf-Thodos requiere 4 constantes.")
               printf("\nIngrese las constantes de Frost-Kalwarf-Thodos en el orden indicado")
                              
               cpre=input(st2,"string");
               cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
               cdc=(type(cpre)~=1 | vs1~=4)
           end
       clear vs1; clear s1;
               
       elseif eco=="B"
           printf("\nEcuación de Wagner")
           printf("\nIngrese las constantes de Wagner en el orden indicado.")

           st2="A, B, C, D del compuesto "+st1+" ?:"
           cpre=input(st2,"string");                  
           cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
           cdc=(type(cpre)~=1 | vs1~=4)
    
           while cdc
               printf("\nLa ecuación de Wagner requiere 4 constantes")
               printf("\nIngrese las constantes de Wagner en el orden indicado.")

               cpre=input(st2,"string");               
               cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
               cdc=(type(cpre)~=1 | vs1~=4)
           end
           clear vs1; clear s1; 
           
           printf("\n")
           
           st3="Ingrese la temperatura critica en K del compuesto "+st1+" : "           
           tc=input(st3); s1=size(tc); vs1=s1(1,2)
    
           while type(tc)~=1 | vs1~=1 | tc<0
               tc=input(st3); s1=size(tc); vs1=s1(1,2)
           end
           clear vs1; clear s1           
            
           printf("\n")
           st4="Ingrese la presión critica en Kpa del compuesto "+st1+" : "
           pc=input(st4); s1=size(pc); vs1=s1(1,2)
           
           while type(pc)~=1 | vs1~=1 | pc<0
               pc=input(st4); s1=size(pc); vs1=s1(1,2)
           end
           clear vs1; clear s1        
            
           cpre=list(cpre,tc,pc)    
       
       elseif eco=="C"
          printf("\nEcuación de Antoine")
           printf("\nIngrese las constantes de Antoine en el orden indicado.")       
           
           st2="A, B, C, D del compuesto "+st1+" ?:"
           cpre=input(st2,"string");
           cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
           cdc=(type(cpre)~=1 | vs1~=3)
    
           while cdc
               printf("\nLa ecuación de Antoine requiere 3 constantes")
               printf("\nIngrese las constantes de Antoine en el orden indicado.")
                            
               cpre=input(st2,"string");
               cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2);
           
               cdc=(type(cpre)~=1 | vs1~=3)
           end
           clear vs1; clear s1; 
       end

    elseif bk==2
        if eco=="A"
            printf("\nEcuación de Antoine")
            printf("\nIngrese las constantes de la ecuación de Antoine modificada en el orden indicado.") 
            
            st2="A, B, C del compuesto "+st1+" ?:"
            cpre=input(st2,"string");
            cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
            cdc=(type(cpre)~=1 | vs1~=3)
    
            while cdc
                printf("\nLa ecuación de Antoine requiere 3 constantes para cada compuesto.")
                printf("\nIngrese las constantes de Antoine modificada el orden indicado")
                
                cpre=input(st2,"string");    
                cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
                cdc=(type(cpre)~=1 | vs1~=3)
            end
            clear vs1; clear s1;
            
            
        elseif eco=="B"
            printf("\nEcuación de Antoine modificada")
            printf("\nIngrese las constantes de la ecuación de Antoine modificada en el orden indicado.") 

            st2="A, B, C, E, n, F, t0, Tc (K) del compuesto "+st1+" ?:"
            cpre=input(st2,"string");
            cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
            cdc=(type(cpre)~=1 | vs1~=8)
    
            while cdc
                printf("\nLa ecuación de Antoine modificada requiere 8 constantes para cada compuesto.")
                printf("\nIngrese las constantes de Antoine modificada el orden indicado")
                
                cpre=input(st2,"string");   
                cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
                cdc=(type(cpre)~=1 | vs1~=8)
            end
            clear vs1; clear s1;
       
        elseif eco=="C"
            printf("\nEcuación de Wagner modificada")
            printf("\nIngrese las constantes de la ecuación de Wagner modificada en el orden indicado")
            
            st2="A, B, C, D, Tc (K), Pc (kpa) del compuesto "+st1+" ?:"
            cpre=input(st2,"string");
            cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
            cdc=(type(cpre)~=1 | vs1~=6)
        
            while cdc
               printf("\nLa ecuación de Wagner modificada requiere 6 constantes para cada compuesto.")
               printf("\nIngrese las constantes de Wagner modificada en el orden indicado")
               
               cpre=input(st2,"string");   
               cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
               cdc=(type(cpre)~=1 | vs1~=6)
            end       
            clear vs1; clear s1; clear vs2; clear s2;       
       end
      
    elseif bk==3
        printf("\nEcuación de Riedel")
        printf("\nIngrese las constantes de Riedel en el orden indicado")
        
        st2="A, B, C, D, E del compuesto "+st1+" ?:"
        cpre=input(st2,"string");
        cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
        cdc=(type(cpre)~=1 | vs1~=5)
        
        while cdc
            printf("\nLa ecuación de Riedel requiere 5 constantes para cada compuesto.")
            printf("\nIngrese las constantes de Riedel en el orden indicado")
            
            cpre=input(st2,"string");        
            cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
            cdc=(type(cpre)~=1 | vs1~=5)
        end
       
        clear vs1; clear s1; clear vs2; clear s2; 
        
    elseif bk==4
        printf("\nEcuación de Antoine")
        printf("\nIngrese las constantes de Antoine en el orden indicado")
        
        st2="A, B, C del compuesto "+st1+" ?:"
        cpre=input(st2,"string");
        cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
        cdc=(type(cpre)~=1 | vs1~=3)
        
        while cdc
            printf("\nLa ecuación de Antonine requiere 3 constantes para cada compuesto.")
            printf("\nIngrese las constantes de Antoine en el orden indicado")
            
            cpre=input(st2,"string");        
            cpre=evstr(strsplit(cpre,",")); cpre=cpre'; s1=size(cpre); vs1=s1(1,2)
           
            cdc=(type(cpre)~=1 | vs1~=3)
        end       
        clear vs1; clear s1; clear vs2; clear s2;  
    end
        
    if bk==1 | bk==2
       //disp("linea 226 bk, eco")
       //disp(bk); disp(eco)
       bec=list(bk,eco)
       //disp("linea 227 cpre_ing, bec para prausnitz 4 y 5 ed")
       //disp(bec)
       
    elseif bk==3 | bk==4
        
       //disp("linea 226 bk, eco")
       //disp(bk);         
       bec=list(bk)
       //disp("linea 231 cpre_ing, bec para perry y van ness")
       //disp(bec)
    end        

    catg1=list(p,t,bec,cpre,pathDir)

endfunction


function catag=cpre_ing2_t(tK,catag)
    
    catag(2)=tK
    
endfunction

//Psis=101.33; //las unidades de las presiones deben ser kPa
//Tsis0=30; TsisK0=Tsis0+273.15; //las unidades de las presiones deben ser K
//pathDir="C:\\Users\\RAZZ\\Desktop\\tesis\\version12\\Scilab\\termoII\\Equilibrio_Fases_Multi\\"
//st1=string(1)
//cat1=cpre_ing(pathDir,Psis,TsisK0,st1)
//
    
