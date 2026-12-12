//prueba unión de métodos

r_prin=get_absolute_file_path("cal_fz.sce"); cd(r_prin)
r2=r_prin+"sub_file\prueba_sat.sce"; exec(r2, -1);

//se elige la ecuacion de estado
printf("\nPor favor, elige la ecuación cúbica de estado o bien la correlacion de")
printf("\nPitzer para el tercer coeficiente virial")
printf("\n\nA.Ecuación de van der Waals")
printf("\nB.Ecuación de Redlich-Kwong")
printf("\nC.Ecuación de Soave-Redlich-Kwong")
printf("\nD.Ecuación de Peng-Robinson")
printf("\nE.Correlación de Pitzer del tercer coeficiente virial")
opn=input("? ","string");  s1=length(opn); 

while s1~=1 | opn~=["A","B","C","D","E"]
    printf("\nDebe elegir A, B, C, D o E")
    printf("\nA.Ecuación de van der Waals")
    printf("\nB.Ecuación de Redlich-Kwong")
    printf("\nC.Ecuación de Soave-Redlich-Kwong")
    printf("\nD.Ecuación de Peng-Robinson")
    printf("\nE.Correlación de Pitzer del tercer coeficiente virial")
    opn=input("?: ","string"); s1=length(opn); 
end
clear s1;

//se elige el metodo de resolución para la ecuación no lineal
printf("\nPor favor, elige el método de resolución para la ecuación cúbica del volumen")
printf("\n\n1.Método de Regula falsi")
printf("\n2.Método de sustitución sucesiva")
printf("\n3.Método de Newton-Raphson")
op=input("? "); s1=size(op); vs1=s1(1,2)

while type(op)~=1 | vs1~=1 | op~=[1,2,3]
    printf("\nDebe elegir 1, 2 o 3")
    printf("\n1.Método de Regula falsi")
    printf("\n2.Método de sustitución sucesiva")
    printf("\n3.Método de Newton-Raphson")
    op=input("?: "); s1=size(op);  vs1=s1(1,2)
end
clear s1; clear vs1

//se ingresan las condiciones de temperatura y presion
printf("\n")
t=input("Ingrese la temperatura en K: "); s1=size(t); vs1=s1(1,2)
while type(t)~=1 | vs1~=1 | t<0
    t=input("Ingrese temperatura positiva en K: "); s1=size(t); vs1=s1(1,2)
end
clear vs1; clear s1            

p=input("Ingrese la presión en bar: "); s1=size(p); vs1=s1(1,2)
while type(p)~=1 | vs1~=1 | p<0
    p=input("Ingrese una presión positiva en bares: "); s1=size(p); vs1=s1(1,2)
end
clear vs1; clear s1            

printf("\nSon la temperatura y la presión, condiciones de saturación?")
printf("\n1. Si")
printf("\n2. No o se desconoce")
consat=input("? "); s1=size(consat); vs1=s1(1,2)

while type(consat)~=1 | vs1~=1 | consat~=[1,2]
    printf("\nDebe elegir 1 o 2")
    print("\n1. Si")
    print("\n2. No o se desconoce")
    consat=input("? "); s1=size(consat); vs1=s1(1,2)
    
end
clear s1; clear vs1

printf("\nSi escogio 2 se calculará la presión de saturación en base a la ecuación cúbica elegida")
printf("\ny se determinará en base a dicha presión, la región en que se ubica la sustancia")
printf("\n")

printf("\n")
tc=input("Ingrese la temperatura critica en K ");s1=size(tc); vs1=s1(1,2)
while type(tc)~=1 | vs1~=1 | tc<0
    tc=input("La temperatura crítica en K debe ser positiva: "); s1=size(tc); vs1=s1(1,2)
end
clear vs1; clear s1           

printf("\n")
pc=input("Ingrese la presión critica en bar "); s1=size(pc); vs1=s1(1,2)
while type(pc)~=1 | vs1~=1 | pc<0
    pc=input("La presión crítica en bares debe ser positiva: "); s1=size(pc); vs1=s1(1,2)
end
clear vs1; clear s1            

desc_region(t,tc,p,pc,op,opn,consat,r_prin)    

