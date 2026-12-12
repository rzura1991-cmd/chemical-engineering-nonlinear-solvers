
//prueba unión de métodos
r_prin=get_absolute_file_path("Calc_EqC (2).sce"); cd(r_prin)
dir1=r_prin+"cal_HSK\cK.sci"; exec(dir1, -1)
dir2=r_prin+"cal_HSK\CalcDH_DS.sci"; exec(dir2, -1)
dir3=r_prin+"opcionesRxn\func_cad.sci"; exec(dir3,-1)
dir4=fullpath("..\..\Metodos numericos\rootRegulaFA2p3.sci"); exec(dir4,-1)
regBracket=fullpath("..\..\..\Scilab")


//ejemplo Watson-Ragatz
//Rcons=8.314
//l1=list(list(5.699,0.801E-3,0E-6,-1.0150E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.639,0.506E-3,0E-6,-0.227E5),Rcons); f2=cpH_SVN; v2=-0.5
//l3=list(list(8.06,1.056E-3,0E-6,-2.028E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.28,0.593E-3,0E-6,0.04E5),Rcons); f4=cpH_SVN; v4=0
//delH0=-98890; delG0=-70866
//mol_ini=[7.8,10.8,0,81.4]; lv=[v1,v2,v3,v4]; //K=85;
//P=1.01325;

//Rxn Etileno + Agua -> Etanol
//Rcons=8.314
//l1=list(list(1.424,14.394E-3,-4.392E-6,0E5),Rcons); f1=cpH_SVN;
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; 
//l3=list(list(3.518,20.001E-3,-6.002E-6,0E5),Rcons); f3=cpH_SVN; 

//constantes Prausnitz 4ed
//Rcons=8.314
//l1=list(3.806,1.566E-1,-8.348E-5,1.755E-8); f1=cpH_Prausnitz_4ed; 
//l2=list(3.194E1,1.436E-3,2.432E-5,-1.176E-8); f2=cpH_Prausnitz_4ed;
//l3=list(9.014,2.141E-1,-8.39E-5,1.373E-9); f3=cpH_Prausnitz_4ed; 
//

//constantes Prausnitz 5ed
//Rcons=8.314
//l1=list(list(4.221,-8.782E-3,5.795E-5,-6.729E-8,2.511E-11),Rcons); f1=cpH_Prausnitz_5ed; 
//l2=list(list(4.395,-4.186E-3,1.405E-5,-1.564E-8,0.632E-11),Rcons); f2=cpH_Prausnitz_5ed;
//l3=list(list(4.396,0.628E-3,5.546E-5,-7.024E-8,2.685E-11),Rcons); f3=cpH_Prausnitz_5ed; 

//constantes Perry 7ed
//Rcons=8.314
//l1=list(0.338E5,0.9479E5,1.5965E3,0.551E5,740.08); f1=cpH_Perry7_1; 
//l2=list(0.3336,0.2679E5,2.6105E3,0.089E5,1169); f2=cpH_Perry7_1;
//l3=list(0.492,1.4577E5,1.6628E3,0.939E5,744.7); f3=cpH_Perry7_1;

//delH0=-98890; delG0=-70866
//mol_ini=[1,1,0]; lv=[v1,v2,v3]; //K=85;
//P=1.01325;


//ejemplo SVN 7 ed
//Rcons=8.314 //parte a) pag 503
//l1=list(list(3.376,0.557E-3,0E-6,-0.034E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; v2=-1
//l3=list(list(5.457,1.045E-3,0E-6,-1.157E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.249,0.422E-3,0E-6,0.083E5),Rcons); f4=cpH_SVN; v4=1
//mol_ini=[1,1,0,0];  //K=85;
//lc=list(l1,l2,l3,l4); lf=list(f1,f2,f3,f4); lv=[v1,v2,v3,v4]

//Rcons=8.314 //parte c) pag 503
//l1=list(list(3.376,0.557E-3,0E-6,-0.034E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; v2=-1
//l3=list(list(5.457,1.045E-3,0E-6,-1.157E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.249,0.422E-3,0E-6,0.083E5),Rcons); f4=cpH_SVN; v4=1
//l5=list(list(3.28,0.593E-3,0E-6,0.04E5),Rcons); f5=cpH_SVN; v5=0
//mol_ini=[1,1,0,0,2];  //K=85;
//lc=list(l1,l2,l3,l4,l5); lf=list(f1,f2,f3,f4,f5); lv=[v1,v2,v3,v4,v5]

//Rcons=8.314 //parte d) pag 503
//l1=list(list(3.376,0.557E-3,0E-6,-0.034E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; v2=-1
//l3=list(list(5.457,1.045E-3,0E-6,-1.157E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.249,0.422E-3,0E-6,0.083E5),Rcons); f4=cpH_SVN; v4=1
//mol_ini=[1,2,0,0];  //K=85;
//lc=list(l1,l2,l3,l4); lf=list(f1,f2,f3,f4); lv=[v1,v2,v3,v4]

//Rcons=8.314 //parte e) pag 503
//l1=list(list(3.376,0.557E-3,0E-6,-0.034E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; v2=-1
//l3=list(list(5.457,1.045E-3,0E-6,-1.157E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.249,0.422E-3,0E-6,0.083E5),Rcons); f4=cpH_SVN; v4=1
//mol_ini=[2,1,0,0];  //K=85;
//lc=list(l1,l2,l3,l4); lf=list(f1,f2,f3,f4); lv=[v1,v2,v3,v4]

//Rcons=8.314 //parte f) pag 503
//l1=list(list(3.376,0.557E-3,0E-6,-0.034E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; v2=-1
//l3=list(list(5.457,1.045E-3,0E-6,-1.157E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.249,0.422E-3,0E-6,0.083E5),Rcons); f4=cpH_SVN; v4=1
//mol_ini=[1,1,1,0];  //K=85;
//lc=list(l1,l2,l3,l4); lf=list(f1,f2,f3,f4); lv=[v1,v2,v3,v4]

//Rcons=8.314 //parte f) pag 503
//l1=list(list(3.376,0.557E-3,0E-6,-0.034E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; v2=-1
//l3=list(list(5.457,1.045E-3,0E-6,-1.157E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.249,0.422E-3,0E-6,0.083E5),Rcons); f4=cpH_SVN; v4=1
//mol_ini=[1,1,0,0];  //K=85;
//lc=list(l1,l2,l3,l4); lf=list(f1,f2,f3,f4); lv=[v1,v2,v3,v4]

//Rcons=8.314 //parte f) pag 503
//l1=list(list(3.376,0.557E-3,0E-6,-0.034E5),Rcons); f1=cpH_SVN; v1=-1
//l2=list(list(3.47,1.45E-3,0E-6,0.121E5),Rcons); f2=cpH_SVN; v2=-1
//l3=list(list(5.457,1.045E-3,0E-6,-1.157E5),Rcons); f3=cpH_SVN; v3=1
//l4=list(list(3.249,0.422E-3,0E-6,0.083E5),Rcons); f4=cpH_SVN; v4=1
//mol_ini=[1,1,1,0];  //K=85;
//lc=list(l1,l2,l3,l4); lf=list(f1,f2,f3,f4); lv=[v1,v2,v3,v4]
//delH0=-41166; delG0=-28618
//

Rcons=8.314
l1=list(list(1.424,14.397E-3,-4.392E-6,0E5),Rcons); f1=cpH_SVN; v1=-1
l2=list(list(3.47,1.45E-3,0E-6,0.1210E5),Rcons); f2=cpH_SVN; v2=-1
l3=list(list(3.518,20.001E-3,-6.0020E-6,0E5),Rcons); f3=cpH_SVN; v3=1
mol_ini=[1,1,0];  //K=85;
lc=list(l1,l2,l3); lf=list(f1,f2,f3); lv=[v1,v2,v3]
delH0=-45792; delG0=-8378

lf_cpH=list(lf,lc,lv); lf_cpS=list(lf,lc,lv)
itemRom=10; tol=0.0001; 

//Ejemplos Van Ness
numc=length(lc); 

T0=298.15; T=418.15; P=1

//K0=exp(-delG0/(Rcons*T0)); disp(K0)
//K=K0*exp((-delH0/Rcons)*(1/T-1/T0)); disp("K"); disp(K)
//
K=cK(numc,T,T0,lf_cpH,lf_cpS,r_prin,itemRom,delH0,delG0); disp(K)

e0=Rlimit(mol_ini,lv,K); //disp(e0)

tol=0.00001
imax=200;
l=list(comEq,mol_ini,lv,K,P)

h=0.0000005; e0=e0-h; //disp(e0)
bracket=[0+h,e0]; //disp(bracket)

vm1=rootRegulaFA2(e0,h,l,tol,imax,store=%T,bracket)
s=size(vm1); fil=s(1,1)
e_eq=vm1(fil,2)
//disp("Avance de reacción")
//disp(e_eq)
//
n=length(lc)

molv=[]; compv=[]
for i=1:n
    molv(i)=mol_ini(i)+lv(i)*e_eq
end
molT=sum(molv)

//disp(molv); disp(molT)

for i=1:n
    compv(i)=molv(i)/molT
end

CmI=0; numI=0
numR=2; numP=1; 
numP2=numR+numP; 

R=molv(1:numR); P=molv(numR+1:numP2); 
cR=compv(1:numR); cP=compv(numR+1:numP2); 

printf("\n\n\t*****Estos son los resultados*****"); 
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

