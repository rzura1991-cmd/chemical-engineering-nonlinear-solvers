//rootNewton.sci
//Implementa el método de Newton para encontrar una raíz f(x)=0.
//Requiere dos funciones: y=f(x) y y=fp(x) donde fp(x) es la derivada de f(x).
//La búsqueda comienza en x0. La raíz es retornada como r

function fun=fp(x,f)
    h=0.001
    xv=[x-2*h,x-h,x+h,x+2*h]
    
    i=1
    while i<=4
       fxv(1,i)=rootSecantePlus2A_evalf(f,xv(1,i))
       i=i+1
    end
    //disp("Este es fxv")
    //disp(fxv)
    fun=(-fxv(1,4)+8*fxv(1,3)-8*fxv(1,2)+fxv(1,1))/(12*h);
    
    //se calcula la derivada de la funcion f7 a traves de la formula de
    //cuatro puntos para diferencias dividas finitas centradas 
endfunction

function vm=rootSecantePlus2A(varargin)
    
    //Obtiene los argumentos de entrada
    __comprob_f__=varargin(2)

    if and(type(__comprob_f__)<>[11,13,15,130])  then
       //Debe ser una funcion (sin compilar o compilada?) o una lista
       error(msprintf("\n%s: Tipo erróneo de argumento #%d: se espera una función o lista.\n", "rootSecantePlus2A", 1));
    end
    
    if type(__comprob_f__) == 15 then
    // en el caso de que haya una lista
    // Verifica que el primer elemento en una lista es una función
        if and(type(__comprob_f__(1)) <> [11 13]) then
          error(msprintf("\n%s: Tipo erróneo para argumento #%d: se espera una funcion en el primer elemento de una lista.\n", "rootSecantePlus2A", 1));
        end

       if length(__comprob_f__) < 2 then
          error(msprintf("%s: Número erróneo de elementos en el argumento de entrada #%d: se esperan al menos %d elementos, pero el número actual es %d.\n", "rootSecantePlus2A", 1, 2, length(__comprob_f__)));
       end
    end
    
    x0=varargin(1)
    tol=varargin(3)
    imax=varargin(4)
    store=varargin(5)
    
    ve(1,1)=0;
    iterv=1;
    
    vx(1,1)=x0 //primera raíz del vector x
    rv=vx(1,1) //primera raiz a utilizar en el error%
    vi(1,1)=iterv; //guarda el número de iteración
    fx=rootSecantePlus2A_evalf(__comprob_f__, x0); //printf("\nlinea 34 %8.7f",fx)
    fx_p=fp(x0,__comprob_f__); //printf("\nlinea 34 %8.7f",fx_p)
    f_x(1,iterv)=fx; 
    x=x0
    
    r=x0-fx/fx_p; 
//    printf("linea 40 rootSecantePlus2Ap2")
//    disp(x0); disp(fx); disp(fx_p)
    
    iterv=iterv+1;
    
    vx(1,iterv)=r  //segunda raíz del vector vx
    rn=vx(1,iterv); //segunda raíz a utilizar en el error%
    vi(1,iterv)=iterv //guarda el número de iteracion
    fx=rootSecantePlus2A_evalf(__comprob_f__, r); //printf("\nlinea 46 %8.7f",fx)
    fx_p=fp(r,__comprob_f__); //printf("\nlinea 47 %8.7f",fx_p)
    f_x(1,iterv)=fx
    
//    printf("linea 50 rootSecantePlus2Ap2")
//    disp(r)
    if r<0 then
        r=0
    end
    
    if(rn~=0) then
      ve(1,iterv)=abs((rv-rn)/rn)*100; //obtiene el error%
    else
      ve(1,iterv)=100; //caso en el que el denominador es cero, error% se ajusta
      //a 100 
    end
    
//    disp(r); disp(x); disp(r-x); disp(tol)
//    disp(abs(r-x))
//    disp((abs(r-x)>tol)); disp((iterv<=imax))
//    disp(iterv); disp(imax)
//    disp((abs(r-x)>tol)&(iterv<=imax))
    
    op=1
    while op==1
        
       x=r
       r=x-fx/fx_p
       
       iterv=iterv+1
       
       vx(1,iterv)=r  //segunda raíz del vector vx
       rn=vx(1,iterv); //segunda raíz a utilizar en el error%
       rv=vx(1,iterv-1);
       vi(1,iterv)=iterv //guarda el número de iteracion
       
       fxw=fx; //disp(fx)
       fx=rootSecantePlus2A_evalf(__comprob_f__, r); //printf("\nlinea 73 %f",fx)
       fx_p=fp(r,__comprob_f__); //printf("\nlinea 74 %f",fx_p)
       f_x(1,iterv)=fx;        
                         
       if(rv~=0) then
         ve(1,iterv)=abs((rv-rn)/rn)*100;
       else
         ve(1,iterv)=ve(1,iterv-1); //caso en el que el denominador es cero, error% se ajusta
      //al valor de la anterior iteracion ;
       end
       
//       disp("linea 99 rootSecante")
//       disp(r); disp(x)
       
       //disp(r); disp(x)
       if isreal(r-x)
           if (r-x)<tol 
               dif_fx=abs(fxw-fx)
           
               if dif_fx>tol
                   op=1
               else
                   op=2
               end           
           end
        else
            printf("\nSe necesita una nueva estimación inicial")
            printf("\nse obtuvo un resultado irreal para la raiz")
            disp(r)
            break
        end       
       if iterv>=imax
           break
       end
       
    end
//    disp("linea 104 rootSecante")
//    disp(fx); disp(fxw)
    //printf("\n\n")
    //disp(vx)
    //disp(iterv); disp(f_x); disp(vi); disp(ve); disp(vx)
    if (store==%T) then
        vm(1:iterv,1) = vi(1,1:iterv)' //extrae los valores del vector vi desde 
         //la columna 0 hasta la columna iter-isima
        vm(1:iterv,2) = vx(1,1:iterv)'  //igual que en la anterior linea pero con el vector vx
        vm(1:iterv,3) = f_x(1,1:iterv)'  //igual que en la anterior linea pero con el vector vx
        vm(1:iterv,4) = ve(1,1:iterv)'  //igual que en la anterior linea pero con el vector vx
    else
        vm=[iterv,vx(1,iterv),ve(1,iterv),f_x(1,iterv)]
    end
endfunction

function y = rootSecantePlus2A_evalf(__comprob_f__, x)
    if type(__comprob_f__) == 15 then
        // List case
        __comprob_fun__ = __comprob_f__(1);
        instr = "y = __comprob_fun__(x, __comprob_f__(2:$))";
    elseif or(type(__comprob_f__) == [11 13 130]) then
        // Function case
        instr = "y = __comprob_f__(x)";
    else
        error(msprintf("%s: Tipo erróneo de argumento de entrada #%d: Se espera una función.\n", "rootRegulaFA2", 1));
    end
    ierr = execstr(instr, "errcatch")
    if ierr <> 0 then
        lamsg = lasterror();
        lclmsg = "%s: Error al evaluar la funcion : ""%s""\n";
        error(msprintf(lclmsg, "rootSecantePlus2Ap2", lamsg));
    end
endfunction
