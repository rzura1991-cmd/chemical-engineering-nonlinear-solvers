//prueba unión de métodos

r_prin=get_absolute_file_path("Hr_Sr_prin.sce"); cd(r_prin)
r2=r_prin+"sat_condicion\prueba_sat.sce"; exec(r2, -1);
r3=r_prin+"calc_res\Hr_Sr_calc.sci"; exec(r3, -1)

//se elige la ecuacion de estado
printf("\nElige la ecuación cúbica de estado a ocupar")
printf("\n\nA.Ecuación de van der Waals")
printf("\nB.Ecuación de Redlich-Kwong")
printf("\nC.Ecuación de Soave-Redlich-Kwong")
printf("\nD.Ecuación de Peng-Robinson")
opn=input("? ","string");  s1=length(opn); 

while s1~=1 | opn~=["A","B","C","D"]
    printf("\nDebe elegir A, B, C, D")
    printf("\nA.Ecuación de van der Waals")
    printf("\nB.Ecuación de Redlich-Kwong")
    printf("\nC.Ecuación de Soave-Redlich-Kwong")
    printf("\nD.Ecuación de Peng-Robinson")
    opn=input("?: ","string"); s1=length(opn); 
end
clear s1;

//se ingresan las condiciones de temperatura y presion
printf("\n")
t=input("Ingrese la temperatura en K: "); s1=size(t); vs1=s1(1,2)
while type(t)~=1 | vs1~=1 | t<0
    t=input("Ingrese temperatura positiva en K: "); s1=size(t); vs1=s1(1,2)
end
clear vs1; clear s1            

p=input("Ingrese la presión en Kpa: "); s1=size(p); vs1=s1(1,2)
while type(p)~=1 | vs1~=1 | p<0
    p=input("Ingrese una presión positiva en Kpa: "); s1=size(p); vs1=s1(1,2)
end
clear vs1; clear s1            

printf("\n")
tc=input("Ingrese la temperatura critica en K ");s1=size(tc); vs1=s1(1,2)
while type(tc)~=1 | vs1~=1 | tc<0
    tc=input("La temperatura crítica en K debe ser positiva: "); s1=size(tc); vs1=s1(1,2)
end
clear vs1; clear s1           

printf("\n")
pc=input("Ingrese la presión critica en Kpa "); s1=size(pc); vs1=s1(1,2)
while type(pc)~=1 | vs1~=1 | pc<0
    pc=input("La presión crítica en Kpa debe ser positiva: "); s1=size(pc); vs1=s1(1,2)
end
clear vs1; clear s1            

//Si la temperatura es menor que la temperatura crítica, se calculará la presión de saturación en base a la ecuación cúbica elegida 


lz=desc_region_cubic(t,tc,p,pc,opn,r_prin)    
//disp("lz"); disp(lz); disp("\n")
//disp(lz(1))

//[Hr,Sr]=Hr_Sr_imp(lz,t,tc,p,pc,opn)
res=Hr_Sr_imp(lz,t,tc,p,pc,opn) //para SRK y PR


if res~=0 then
    Hr=res(1); Sr=res(2)
    printf("\nLa Entalpía Residual Hr en J/mol es: %f",Hr)
    printf("\nLa Entropía Residual Sr en J/mol K es: %f\n",Sr)

else
    printf("\nPruebe distintas condiciones de temperatura y presión\n")
end
