
function [st3,st4]=cad_comp_imp(car,n)
    st1=[]; st2=[]; st3=""; st4=""
    
    for i=1:n
        if n==2
            if i==1
                st1(i)="\n\t"+car+string(i)+"=%6.5f y "
                st2_1=car+"("; st2_2=string(i); st2_3="), "  
                st2(i)=st2_1+st2_2+st2_3
            
            elseif i==2
                st1(i)=car+string(i)+"=%6.5f\n"
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3
            end
                
        elseif n~=2
            if i~=n
                if i~=n-1
                    if i==1
                        st1(i)="\n\t"+car+string(i)+"=%6.5f, "
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3
                    
                    elseif i~=1
                        st1(i)=car+string(i)+"=%6.5f, "
                        st2_1=car+"("; st2_2=string(i); st2_3="), "
                        st2(i)=st2_1+st2_2+st2_3
                    end
                    
                elseif i==n-1
                    st1(i)=car+string(i)+"=%6.5f y "   
                    st2_1=car+"("; st2_2=string(i); st2_3="), "
                    st2(i)=st2_1+st2_2+st2_3
                end
                
            elseif i==n
                st1(i)=car+string(i)+"=%6.5f\n"
                st2_1=car+"("; st2_2=string(i); st2_3=")"
                st2(i)=st2_1+st2_2+st2_3   
            end
       end
       st3=st3+st1(i)
       st4=st4+st2(i)
    end
        
endfunction


r_prin=get_absolute_file_path("Kdatos.sce"); cd(r_prin)
//disp(r)

//////// ESTE PROGRAMA PERMITE CALCULAR LOS VALORES K DE EQUILIBRIO LÍQUIDO VAPOR DE MEZCLAS DE 2, 3 Y 4 COMPONENTES/////////

printf("\n\nSeleccione el tipo de mezcla en solución con Equlibrio Líquido Vapor:\n")
printf("1. Sistema Binario\n")
printf("2. Sistema Ternario\n")
printf("3. Sistema Cuaternario\n")
opC=input("?: "); s1=size(opC); vs1=s1(1,2)

while type(opC)~=1 | vs1~=1 | opC~=[1,2,3]
    printf("\nDebe ingresar 1, 2 o 3")
    printf("\n\nSeleccione el tipo de mezcla en solución con Equlibrio Líquido Vapor:\n")
    printf("1. Sistema Binario\n")
    printf("2. Sistema Ternario\n")
    printf("3. Sistema Cuaternario\n")
    opC=input("?: "); s1=size(opC); vs1=s1(1,2)
end
clear vs1; clear s1

printf("\n\nSeleccione el tipo de cálculo a realizar: \n")
printf("\n\nSeleccione el tipo de cálculo a realizar: \n")
printf("1. Puntos de Burbuja y de Rocío P\n")
printf("2. Puntos de Burbuja y de Rocío T\n")
op_p=input("?: "); s1=size(op_p); vs1=s1(1,2)

while type(op_p)~=1 | vs1~=1 | op_p~=[1,2]
    printf("\nDebe ingresar 1 o 2")
    printf("\n\nSeleccione el tipo de cálculo a realizar: \n")
    printf("1. Puntos de Burbuja y de Rocío P\n")
    printf("2. Puntos de Burbuja y de Rocío T\n")
    op_p=input("?: "); s1=size(op_p); vs1=s1(1,2)
end
clear vs1; clear s1

printf("\n\nSeleccione el grado de idealidad de la solución a tomar en cuenta en los cálculos: \n")
printf("1. Se consideran mezclas gaseosas y soluciones liquidas ideales\n")
printf("2. La fase vapor es un gas ideal pero se consideran desviaciones de la idealidad en la fase líquida (Ley de\n")
printf("   de Raoult modificada.\n")
printf("3. La fase vapor y la fase líquida presentan desviaciones de la idealidad (Formulación Gamma-Phi)\n")
op_gid=input("?: "); s1=size(op_gid); vs1=s1(1,2)

while type(op_gid)~=1 | vs1~=1 | op_gid~=[1,2,3]
    printf("\nDebe ingresar 1, 2. Grado de idealidad de la solución a tomar en cuenta.")    
    printf("1. Se consideran mezclas gaseosas y soluciones liquidas ideales\n")
    printf("2. La fase vapor es un gas ideal pero se consideran desviaciones de la idealidad en la fase líquida (Ley de\n")
    printf("   de Raoult modificada.\n")
    printf("3. La fase vapor y la fase líquida presentan desviaciones de la idealidad (Formulación Gamma-Phi)\n")
    op_gid=input("?: "); s1=size(op_gid); vs1=s1(1,2)
end
clear vs1; clear s1

op_gid=op_gid-1;

if op_gid==2 then
    printf("\n\nEl cálculo de los coeficientes de fugacidad utiliza los segundos coeficientes del virial para los")
    printf("\ncompuestos. ¿Cuenta con coeficientes del virial?: \n\n")
    printf("1. Si\n")
    printf("2. No\n")
    opB=input("?: "); s1=size(opB); vs1=s1(1,2)

    while type(opB)~=1 | vs1~=1 | opB~=[1,2]
        printf("\n\nDebe ingresar 1 o 2. ¿Cuenta con coeficientes del virial?: \n\n")
        printf("1. Si\n")
        printf("2. No\n")
        opB=input("?: "); s1=size(opB); vs1=s1(1,2)        
    end
    clear vs1; clear s1    
    
    if opB==1
        opB=2
    elseif opB==2
        opB=1
    end    
    
    printf("\n\n¿Puede considerarse la fase vapor como una solución ideal?\n")
    printf("1. Si\n")
    printf("2. No\n")
    opi=input("?: "); s1=size(opi); vs1=s1(1,2)
    
    while type(opi)~=1 | vs1~=1 | opi~=[1,2]
        printf("\n\nDebe ingresar 1 o 2. ¿Puede considerarse la fase vapor como una solución ideal?\n")
        printf("1. Si\n")
        printf("2. No\n")
        opi=input("?: "); s1=size(opi); vs1=s1(1,2)        
    end
    clear vs1; clear s1    
       
else
    opB=1; opi=1
end

printf("\n")
printf("\nPara los cálculos de vaporización instantánea se necesitan la temperatura y presión del sistema:")
printf("\n")
t=input("Ingrese la temperatura del sistema en Kelvin: "); s1=size(t); vs1=s1(1,2)

while type(t)~=1 | vs1~=1
    printf("\n")
    t=input("Ingrese la temperatura del sistema en Kelvin: "); s1=size(t); vs1=s1(1,2)
end
clear vs1; clear s1

printf("\n")
p=input("Ingrese la presión del sistema en Kpa: ") ; s1=size(p); vs1=s1(1,2)

while type(p)~=1 | vs1~=1 | p<0
    printf("\n")
    p=input("Ingrese una presión positiva: "); s1=size(p); vs1=s1(1,2)
end
clear vs1; clear s1 

r1=r_prin+"opcionesK\opcK.sci"; exec(r1,-1); //disp(r1)

n=opC+1
car="z"
sf_aux1="\nIngrese el vector de las composiciones molares "+car+" en el orden indicado."
sf_aux2="\nLa suma de los elementos del vector de las composiciones "+car+" debe ser igual a 1\n"
sf_aux3="\nAdemás dicho vector debe tener "+string(n)+" columnas.\n"
z=com_ing(n,car,sf_aux1,sf_aux2,sf_aux3)            


printf("\nPuede imprimir los resultados\n")
printf("1. Imprimir en la consola de Scilab\n")
printf("2. Imprimir en archivos .csv (pueden abrise en excel)\n")
printf("3. No imprimir nada\n")
op_imp=input("?: "); s1=size(op_imp); vs1=s1(1,2)

//op_gid=1; op_p=1; opi=1; opB=1; 
while type(op_imp)~=1 | vs1~=1 | op_imp~=[1,2,3]        
        printf("\nDebe ingresar 1, 2 o 3\n")
        printf("1. Imprimir en la consola de Scilab\n")
        printf("2. Imprimir en archivos .csv (pueden abrise en excel)\n")
        printf("3. No imprimir nada\n")        
        op_imp=input("?: "); s1=size(op_imp); vs1=s1(1,2)
end
clear vs1; clear s1
    
dt=getdate()
imp=list(op_imp,dt)


if op_gid==0 | op_gid==1 then
    ct=opcK(op_gid,op_p,n,r_prin,p,t,z,imp)
    //disp(op_gid); disp(op_p);disp(r_prin); disp(r2arch)
elseif op_gid==2
    ct=opcK(op_gid,op_p,n,r_prin,p,t,z,imp,opi,opB)
end        

r3=r_prin+"opcionesK\opdK.sci"; exec(r3,-1); //disp(r1) //generar la direccion
lpk=opdK(op_gid,op_p,ct)
vt=lpk(1); //disp(lpk)

r4=r_prin+"cal_K\Vaporz_ins.sce"; exec(r4,-1); //disp(r1) //generar la direccion

if op_gid==0 | op_gid==1 then
    resultados=vi(op_gid,op_p,p,t,z,lpk,n,r_prin,imp)
elseif op_gid==2
    resultados=vi(op_gid,op_p,p,t,z,lpk,n,r_prin,imp,opi,opB)    
end

//disp("linea 142 Kdatos, resultados")
//disp(resultados)


if type(resultados)==1 then
    printf("\n\tPruebe diferentes condiciones de presiones y temperatura")

else
    v=resultados(1); x=resultados(2); y=resultados(3); K=resultados(4)
    
    printf("\n\n\t*****Estos son los resultados*****"); 
    printf("\n\tLas moles de vapor son: %f", v)
        
    car="x"; 
    [stxcar,stximp]=cad_comp_imp(car,n)    
    stxc="\n\tLos valores de x son:  "+stxcar
    
    car="y"; 
    [stycar,styimp]=cad_comp_imp(car,n)    
    styc="\n\tLos valores de y son:  "+stycar
    
    car="K";
    [stkcar,stkimp]=cad_comp_imp(car,n)  
    stkc="\n\tLos valores de K son:  "+stkcar
    
    printf(stxc, evstr(stximp))
    printf(styc, evstr(styimp))    
    printf(stkc, evstr(stkimp))  
end

clear


