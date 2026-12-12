

//prueba unión de métodos
r_prin=get_absolute_file_path("Calc_EqC_prueba2.sce"); cd(r_prin)
dir1=r_prin+"cal_HSK\cK.sci"; exec(dir1, -1)
dir2=r_prin+"cal_HSK\CalcDH_DS.sci"; exec(dir2, -1)
dir3=r_prin+"opcionesRxn\func_cad.sci"; exec(dir3,-1)
dir4=fullpath("..\..\Metodos numericos\rootRegulaFA2p3.sci"); exec(dir4,-1)
regBracket=fullpath("..\..\..\Scilab")

//ejemplo Watson-Ragatz
Rcons=8.314
l1=list(list(1.424,14.397E-3,-4.392E-6,0E5),Rcons); f1=cpH_SVN; v1=-1
l2=list(list(3.47,1.45E-3,0E-6,0.1210E5),Rcons); f2=cpH_SVN; v2=-1
l3=list(list(3.518,20.001E-3,-6.0020E-6,0E5),Rcons); f3=cpH_SVN; v3=1
delH0=-45792; delG0=-8378
mol_ini=[1,1,0]; lv=[-1,-1,1]; //K=85;
P=1.01325;

lc=list(l1,l2,l3); lf=list(f1,f2,f3); lv=[v1,v2,v3]
lf_cpH=list(lf,lc,lv); lf_cpS=list(lf,lc,lv)

itemRom=10; tol=0.0001; 

//Ejemplos Van Ness
numc=3; 

T0=298.15; T=418.15
K=cK(3,T,T0,lf_cpH,lf_cpS,r_prin,itemRom,delH0,delG0); //disp(K)

e0=Rlimit(mol_ini,lv,K); //disp("e0"); disp(e0)

tol=0.00001
imax=100;
l=list(comEq,mol_ini,lv,K,P)

h=0.0000005; e0=e0-h; //disp(e0)
bracket=[0+h,e0]; disp(bracket)

vm1=rootRegulaFA2(e0,h,l,tol,imax,store=%T,bracket); //disp(vm1)
s=size(vm1); fil=s(1,1)
e_eq=vm1(fil,2)
disp(e_eq)
