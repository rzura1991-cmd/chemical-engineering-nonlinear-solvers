
//prueba unión de métodos
r_prin=get_absolute_file_path("Calc_EqC.sce"); cd(r_prin)
dir1=r_prin+"cal_HSK\cK.sci"; exec(dir1, -1)
dir2=r_prin+"cal_HSK\CalcDH_DS.sci"; exec(dir2, -1)
dir3=r_prin+"opcionesRxn\func_cad.sci"; exec(dir3,-1)
dir4=r_prin+"opcionesRxn\defK.sci"; exec(dir4,-1)
dir5=fullpath("..\..\Metodos numericos\rootRegulaFA2p3.sci"); exec(dir5,-1)
regBracket=fullpath("..\..\..\Scilab")


printf("\n\nIngrese el número de reactivos:\n")
numR=input("?: ","string"); 
numR=evstr(numR); s1=size(numR); vs1=s1(1,2);
           
while type(numR)~=1 | vs1>1 | numR<0
    printf("\nLa cantidad de reactivos es un número positivo")    
    numR=input("?: ","string"); 
    numR=evstr(numR); s1=size(numR); vs1=s1(1,2);
    
end
clear vs1; clear s1

car="R"
sf_aux1="\nIngrese las cantidades molares iniciales de los reactivos en el orden indicado."
sf_aux2="\nLas cantidades molares iniciales de los reactivos pueden ser positivas o igual a 0\n"
sf_aux3="\nAdemás dicho vector debe tener "+string(numR)+" columnas.\n"
CantR=com_ing(numR,car,sf_aux1,sf_aux2,sf_aux3)    

car="vR"
sf_aux1="\nIngrese los coeficientes estequioétricos de los reactivos en el orden indicado."
sf_aux2="\nLos coeficientes estequiométricos de los reactivos deben ser negativos\n"
sf_aux3="\nAdemás dicho vector debe tener "+string(numR)+" columnas.\n"
vR=com_ingR(numR,car,sf_aux1,sf_aux2,sf_aux3)    


printf("\n\nIngrese el número de productos:\n")
numP=input("?: ","string"); 
numP=evstr(numP); s1=size(numP); vs1=s1(1,2);

while type(numP)~=1 | vs1~=1 | numP<0
    printf("\nLa cantidad de productos debe ser positiva")   
    numP=input("?: ","string"); 
    numP=evstr(numP); s1=size(numP); vs1=s1(1,2);

end
clear vs1; clear s1


car="P"
sf_aux1="\nIngrese las cantidades molares iniciales de los productos en el orden indicado."
sf_aux2="\nLas cantidades molares iniciales de los reactivos deben ser positivas\n"
sf_aux3="\nAdemás dicho vector debe tener "+string(numP)+" columnas.\n"
CantP=com_ing(numP,car,sf_aux1,sf_aux2,sf_aux3)    

car="vP"
sf_aux1="\nIngrese los coeficientes estequioétricos de los reactivos en el orden indicado."
sf_aux2="\nLos coeficientes estequiométricos de los reactivos deben ser negativos \n"
sf_aux3="\nAdemás dicho vector debe tener "+string(numP)+" columnas.\n"
vP=com_ing(numP,car,sf_aux1,sf_aux2,sf_aux3) 

Cant=cat(2,CantR,CantP); v=cat(2,vR,vP);
//disp(Cant)

printf("\n¿Hay presencia de compuestos inertes?")
printf("\n1. Si")
printf("\n2. No")
CmI=input("?: ","string"); 
CmI=evstr(CmI); s1=size(CmI); vs1=s1(1,2);

while type(CmI)~=1 | vs1~=1 | CmI~=[1,2,3]
    printf("\nDebe ingresar 1 o 2")
    printf("\n1. Si")
    printf("\n2. No")
    CmI=input("?: ","string"); 
    CmI=evstr(CmI); s1=size(CmI); vs1=s1(1,2);
    
end
clear vs1; clear s1

numI=0
if CmI==1 then   
    printf("\n¿Cuantos compuestos inertes son?")
    numI=input("?: ","string"); 
    numI=evstr(numI); s1=size(numI); vs1=s1(1,2);

    while type(numI)~=1 | vs1~=1 | numI<0
        printf("\nLa cantidad de compuestos inertes debe ser positiva")   
        numI=input("?: ","string"); 
        numI=evstr(numI); s1=size(cI); vs1=s1(1,2);

    end
    clear vs1; clear s1
    
    car="I"
    sf_aux1="\nIngrese las cantidades molares iniciales de los productos en el orden indicado."
    sf_aux2="\nLas cantidades molares iniciales de los compuestos inertes deben ser positivas\n"
    sf_aux3="\nAdemás dicho vector debe tener "+string(numI)+" columnas.\n"
    CantIn=com_ing(numI,car,sf_aux1,sf_aux2,sf_aux3) 
    
    vI=zeros(numI)
    
    Cant=cat(2,Cant,CantIn); v=cat(2,v,vI)
end

n=length(Cant)
//disp(Cant); disp(v)

printf("\nIngrese la temperatura de reacción en K")
T=input("?: ","string"); 
T=evstr(T); s1=size(T); vs1=s1(1,2);

while type(T)~=1 | vs1~=1 | T<0
    printf("\nLa temperatura debe ser positiva")   
    T=input("?: ","string"); 
    T=evstr(T); s1=size(T); vs1=s1(1,2);
end
clear vs1; clear s1


printf("\nIngrese la presión de reacción en bares")
P=input("?: ","string"); 
P=evstr(P); s1=size(T); vs1=s1(1,2);

while type(P)~=1 | vs1~=1 | P<0
    printf("\nLa presión debe ser positiva")   
    P=input("?: ","string"); 
    P=evstr(P); s1=size(P); vs1=s1(1,2);
end
clear vs1; clear s1

datc=[numR,numP,numI]
K=defK(datc,T,P,v,Cant,r_prin); //disp(K)

e0=Rlimit(Cant,v,K); //disp(e0)

tol=0.00001; imax=100; l=list(comEq,Cant,v,K,P); h=0.0000005; e0=e0-h; bracket=[0+h,e0]; 
vm1=rootRegulaFA2(e0,h,l,tol,imax,store=%T,bracket)                
s=size(vm1); fil=s(1,1)
e_eq=vm1(fil,2) // disp(e_eq)

molv=[]; compv=[]
for i=1:n
    molv(i)=mol_ini(i)+v(i)*e_eq
end
molT=sum(molv)

for i=1:n
    compv(i)=molv(i)/molT
end

//numR=2; numP=1
numP2=numR+numP; 

R=molv(1:numR); P=molv(numR+1:numP2); 
cR=compv(1:numR); cP=compv(numR+1:numP2); 

printf("\n\n\t*****Estos son los resultados*****"); 
printf("\nEl grado de avance de la reacción es %5.3f ",e_eq)
printf("\nCANTIDADES MOLARES")
car="R"; 
[stRcar,stRimp]=cad_comp_imp(car,numR)    
stRc="\n\tLas cantidades molares de equilibrio de los reactivos R son son:  "+stRcar

car="P"; 
[stPcar,stPimp]=cad_comp_imp(car,numP)    
stPc="\n\tLas cantidades molares de equilibrio de los productos P son son:  "+stPcar

printf(stRc, evstr(stRimp))
printf(stPc, evstr(stPimp))    

printf("\nCOMPOSICIONES MOLARES")
car="cR"; 
[stRcar,stRimp]=cad_comp_imp(car,numR)    
stRc="\n\tLas composiciones molares de equilibrio de los reactivos R son son:  "+stRcar

car="cP"; 
[stPcar,stPimp]=cad_comp_imp(car,numP)    
stPc="\n\tLas composiciones molares de equilibrio de los productos P son son:  "+stPcar

printf(stRc, evstr(stRimp))
printf(stPc, evstr(stPimp)) 


if CmI==1 then    
    
    printf("\nCOMPUESTOS INERTES")
    numI2=numP2+numI; I=molv(numP2+1:numI2); cI=compv(numP2+1:numI2)
    
    car="I"; 
    [stIcar,stIimp]=cad_comp_imp(car,numI)    
    stIc="\n\tLas cantidades molares de los compuestos inertes I son:  "+stIcar
    printf(stIc, evstr(stIimp)) 
    
    car="cI"; 
    [stIcar,stIimp]=cad_comp_imp(car,numI)    
    stIc="\n\tLas composiciones molares de los compuestos inertes I son son:  "+stIcar
    printf(stIc, evstr(stIimp))     

end
