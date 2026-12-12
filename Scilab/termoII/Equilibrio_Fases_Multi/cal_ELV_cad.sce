
function com_ing(n,car,sf_aux1,sf_aux2,sf_aux3)
    st2=""
    //print(n)
    st=[]
    for i=1:n
        if i~=n
            s2=car; s3=string(i); s6=", "
            st(i)=s2+s3+s6
            
        elseif i==n
            s2=car; s3=string(i); s6=": "; 
            st(i)=s2+s3+s6
        end 
        //print(st(i))
        st2=st2+st(i)    
    end
      
    printf(sf_aux1)
        
    c_st=input(st2,"string");
    ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
    //disp(aijtem)
    cdc=(type(ctem2)~=1 | vs1~=n | sum(ctem2)~=1)
                      
    while cdc
        printf(sf_aux2)
        printf(sf_aux3);
        printf(sf_aux1)
        
        c_st=input(st2,"string");
        ctem=evstr(strsplit(c_st,", ")); ctem2=ctem'; s1=size(ctem2); vs1=s1(1,2)
                 
        cdc=(type(ctem2)~=1 | vs1~=n | sum(ctem2)~=1)
    end
    clear vs1; clear s1; clear st2, clear sf_aux
       
    c=zeros(1,n)
    c(:)=ctem2(:);
    
endfunction            

r_prin=get_absolute_file_path("cal_ELV_cad.sce"); cd(r_prin)
//disp(r)

//////// ESTE PROGRAMA PERMITE CALCULAR LOS PUNTOS DE BURBUJA T PARA MEZCLAS DE 2, 3 Y 4 COMPONENTES /////////

printf("\n\t\t*******        CÁLCULO DEL PUNTO DE BURBUJA T        ********")
op_p=1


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


printf("\n\nSeleccione el grado de idealidad de la solución a tomar en cuenta en los cálculos: \n")
printf("1. La fase vapor es un gas ideal pero se consideran desviaciones de la idealidad en la fase líquida (Ley de\n")
printf("   de Raoult modificada.\n")
printf("2. La fase vapor y la fase líquida presentan desviaciones de la idealidad (Formulación Gamma-Phi)\n")
op_gid=input("?: "); s1=size(op_gid); vs1=s1(1,2)

while type(op_gid)~=1 | vs1~=1 | op_gid~=[1,2]
    printf("\nDebe ingresar 1, 2. Grado de idealidad de la solución a tomar en cuenta.")    
    printf("1. La fase vapor es un gas ideal pero se consideran desviaciones de la idealidad en la fase líquida (Ley de\n")
    printf("   de Raoult modificada.\n")
    printf("2. La fase vapor y la fase líquida presentan desviaciones de la idealidad (Formulación Gamma-Phi)\n")
    op_gid=input("?: "); s1=size(op_gid); vs1=s1(1,2)
end
clear vs1; clear s1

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

p=input("Ingrese la presión en Kpa: "); s1=size(p); vs1=s1(1,2)

while type(p)~=1 | vs1~=1 | p<0
    p=input("Ingrese una presión positiva en Kpa: "); s1=size(p); vs1=s1(1,2)
end
clear vs1; clear s1    

printf("\n")
printf("Ingrese una temperatura inicial en K. Considere los intervalos de validez")
printf("\nde la ecuación de presión de vapor a utilizar.")

t=input("?: "); s1=size(p); vs1=s1(1,2)

while type(t)~=1 | vs1~=1 | t<0
    t=input("Ingrese la temperatura en K: "); s1=size(p); vs1=s1(1,2)
end
clear vs1; clear s1    
            
r1=r_prin+"opciones\opc2.sci"; exec(r1,-1); //disp(r1)            
                        
n=opC+1
car="x"
sf_aux1="\nIngrese el vector de las composiciones molares "+car+" en el orden indicado."
sf_aux2="\nLa suma de los elementos del vector de las composiciones "+car+" debe ser igual a 1\n"
sf_aux3="\nAdemás dicho vector debe tener "+string(n)+" columnas.\n"

x=com_ing(n,car,sf_aux1,sf_aux2,sf_aux3)            


printf("\nPuede imprimir los resultados para los cálculos de punto de burbuja y rocío\n")
printf("y de vaporización instantánea\n")
printf("1. Imprimir en la consola de Scilab\n")
printf("2. Imprimir en archivos .csv (pueden abrise en excel)\n")
printf("3. No imprimir nada\n")                
op_imp=input("? "); s1=size(op_imp); vs1=s1(1,2)
    
while type(op_imp)~=1 | vs1~=1 | op_imp~=[1,2,3]
    printf("\n\nDebe ingresar 1, 2 o 3.\n")
    printf("1. Imprimir en la consola de Spyder\n")
    printf("2. Imprimir en archivos .csv (pueden abrise en excel)\n")
    printf("3. No imprimir nada\n") 
    op_imp=input("?: "); s1=size(op_imp); vs1=s1(1,2)        
end
clear vs1; clear s1    

//op_gid=1; op_p=1; opi=1; opB=1; 

dt=getdate()
imp=list(op_imp,dt)

if op_gid==0 | op_gid==1 then
    ct=opc(op_gid,op_p,n,r_prin,p,t,x,imp)
    //disp(op_gid); disp(op_p);disp(r_prin); disp(r2arch)
elseif op_gid==2
    ct=opc(op_gid,op_p,n,r_prin,p,t,x,imp,opi,opB)
end      

t=ct(3)
printf("\n")
printf("\n\tLa temperatura en el punto de burbuja es: %f K", t)
