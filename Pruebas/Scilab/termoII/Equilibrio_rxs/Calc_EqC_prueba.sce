
//prueba unión de métodos
r_prin=get_absolute_file_path("Calc_EqC.sce"); cd(r_prin)
dir1=r_prin+"cal_HSK\cK.sci"; exec(dir1, -1)
dir2=r_prin+"cal_HSK\CalcDH_DS.sci"; exec(dir2, -1)
dir3=r_prin+"opcionesRxn\func_cad.sci"; exec(dir3,-1)
dir4=fullpath("..\..\Metodos numericos\rootRegulaFA2p3.sci"); exec(dir4,-1)
regBracket=fullpath("..\..\..\Scilab")


printf("\n\nIngrese el número de reactivos:\n")
numR=input("?: "); s1=size(numR); vs1=s1(1,2)

while type(numR)~=1 | vs1~=1 | numR<0
    printf("\nLa cantidad de reactivos debe ser positiva")    
    
    numR=input("?: "); s1=size(numR); vs1=s1(1,2)
end
clear vs1; clear s1


printf("\nIngrese las cantidades molares iniciales de los reactivos")
car="R"
sf_aux1="\nIngrese el vector de las composiciones molares "+car+" en el orden indicado."
sf_aux2="\nLas cantidades iniciales molares de los reactivos pueden ser positivas o igual a 0\n"
sf_aux3="\nAdemás dicho vector debe tener "+string(numR)+" columnas.\n"
CantR=com_ing(numR,car,sf_aux1,sf_aux2,sf_aux3)    


printf("\n\nIngrese el número de productos:\n")
numP=input("?: "); s1=size(numP); vs1=s1(1,2)

while type(numP)~=1 | vs1~=1 | numP<0
    printf("\nLa cantidad de productos debe ser positiva")    
    
    numP=input("?: "); s1=size(numP); vs1=s1(1,2)
end
clear vs1; clear s1

printf("\nIngrese las cantidades molares iniciales de los reactivos")
car="P"
sf_aux1="\nIngrese el vector de las composiciones molares "+car+" en el orden indicado."
sf_aux2="\nLas cantidades iniciales molares de los productos pueden ser positivas o igual a 0\n"
sf_aux3="\nAdemás dicho vector debe tener "+string(numP)+" columnas.\n"
CantP=com_ing(numP,car,sf_aux1,sf_aux2,sf_aux3)    

Cant=cat(2,CantR,CantP)

////se elige la ecuacion de estado
//printf("\nElige la ecuación cúbica de estado a ocupar")
//printf("\n\nA.Ecuación de van der Waals")
//printf("\nB.Ecuación de Redlich-Kwong")
//printf("\nC.Ecuación de Soave-Redlich-Kwong")
//printf("\nD.Ecuación de Peng-Robinson")
//opn=input("? ","string");  s1=length(opn); 
//
//while s1~=1 | opn~=["A","B","C","D"]
//    printf("\nDebe elegir A, B, C, D")
//    printf("\nA.Ecuación de van der Waals")
//    printf("\nB.Ecuación de Redlich-Kwong")
//    printf("\nC.Ecuación de Soave-Redlich-Kwong")
//    printf("\nD.Ecuación de Peng-Robinson")
//    opn=input("?: ","string"); s1=length(opn); 
//end
//clear s1;
//
////se ingresan las condiciones de temperatura y presion
//printf("\n")
//t=input("Ingrese la temperatura en K: "); s1=size(t); vs1=s1(1,2)
//while type(t)~=1 | vs1~=1 | t<0
//    t=input("Ingrese temperatura positiva en K: "); s1=size(t); vs1=s1(1,2)
//end
//clear vs1; clear s1            
//
//p=input("Ingrese la presión en Kpa: "); s1=size(p); vs1=s1(1,2)
//while type(p)~=1 | vs1~=1 | p<0
//    p=input("Ingrese una presión positiva en Kpa: "); s1=size(p); vs1=s1(1,2)
//end
//clear vs1; clear s1            
//
//printf("\n")
//tc=input("Ingrese la temperatura critica en K ");s1=size(tc); vs1=s1(1,2)
//while type(tc)~=1 | vs1~=1 | tc<0
//    tc=input("La temperatura crítica en K debe ser positiva: "); s1=size(tc); vs1=s1(1,2)
//end
//clear vs1; clear s1           
//
//printf("\n")
//pc=input("Ingrese la presión critica en Kpa "); s1=size(pc); vs1=s1(1,2)
//while type(pc)~=1 | vs1~=1 | pc<0
//    pc=input("La presión crítica en Kpa debe ser positiva: "); s1=size(pc); vs1=s1(1,2)
//end
//clear vs1; clear s1            
//
//Si la temperatura es menor que la temperatura crítica, se calculará la presión de saturación en base a la ecuación cúbica elegida 
//
//car="R"
//sf_aux1="\nIngrese el vector de las composiciones molares "+car+" en el orden indicado."
//sf_aux2="\nLa suma de los elementos del vector de las composiciones "+car+" debe ser igual a 1\n"
//sf_aux3="\nAdemás dicho vector debe tener "+string(n)+" columnas.\n"
//z=com_ing(n,car,sf_aux1,sf_aux2,sf_aux3)            
//

//ejemplo Watson-Ragatz
//Rcons=8.314
//l1=list(8.06,1.056E-3,0E-6,-2.028E5,Rcons); f1=cpH_SVN; v1=1
//l2=list(5.699,0.801E-3,0E-6,-1.0150E5,Rcons); f2=cpH_SVN; v2=-1
//l3=list(3.639,0.506E-3,0E-6,-0.227E5,Rcons); f3=cpH_SVN; v3=-0.5
//l4=list(3.28,0.593E-3,0E-6,0.04E5,Rcons); f4=cpH_SVN; v4=0
//delH0=-98890; delG0=-70866
//mol_ini=[0,7.8,10.8,81.4]; lv=[1,-1,-0.5,0]; //K=85;
//P=1.01325;
//
//lc=list(l1,l2,l3,l4); lf=list(f1,f2,f3,f4); lv=[v1,v2,v3,v4]
//lf_cpH=list(lf,lc,lv); lf_cpS=list(lf,lc,lv)
//
//itemRom=10; tol=0.0001; 
//
////Ejemplos Van Ness
//numc=3; 
//
//T0=298.15; T=773.15
//K=cK(T,T0,lf_cpH,lf_cpS,r_prin,itemRom,delH0,delG0);// disp(K)
//
//e0=Rlimit(mol_ini,lv,K); //disp(e0)
//
//tol=0.00001
//imax=100;
//l=list(comEq,mol_ini,lv,K,P)
//
//h=0.0000005; e0=e0-h; //disp(e0)
//bracket=[0+h,e0]; //disp(bracket)
//
//vm1=rootRegulaFA2(e0,h,l,tol,imax,store=%T,bracket)
//s=size(vm1); fil=s(1,1)
//e_eq=vm1(fil,2)
//disp(e_eq)
//
//

//
//lz=desc_region_cubic(t,tc,p,pc,opn,r_prin)    
////disp("lz"); disp(lz); disp("\n")
////disp(lz(1))
//
////[Hr,Sr]=Hr_Sr_imp(lz,t,tc,p,pc,opn)
//res=Hr_Sr_imp(lz,t,tc,p,pc,opn) //para SRK y PR
//
//
//if res~=0 then
//    Hr=res(1); Sr=res(2)
//    printf("\nLa Entalpía Residual Hr en J/mol es: %f",Hr)
//    printf("\nLa Entropía Residual Sr en J/mol K es: %f\n",Sr)
//
//else
//    printf("\nPruebe distintas condiciones de temperatura y presión\n")
//end
//
