//rootNewton.sci
//Implementa el método de Newton para encontrar una raíz f(x)=0.
//Requiere dos funciones: y=f(x) y y=fp(x) donde fp(x) es la derivada de f(x).
//La búsqueda comienza en x0. La raíz es retornada como r

function vm=rootNewton_cubic2(x0,f,fp,tol,imax,store)
    
     //Obtiene los argumentos de entrada
    __comprob_f__ = f
    
    if and(type(__comprob_f__) <> [11 13 15 130]) then
    //Debe ser una funcion (sin compilar o compilada?) o una lista
       error(msprintf("\n%s: Tipo erróneo de argumento #%d: se espera una función o lista.\n", "rootBracket_3", 1));
    end

    if type(__comprob_f__) == 15 then
    // en el caso de que haya una lista
    // Verifica que el primer elemento en una lista es una función
        if and(type(__comprob_f__(1)) <> [11 13]) then
          error(msprintf("\n%s: Tipo erróneo para argumento #%d: se espera una funcion en el primer elemento de una lista.\n", "rootBracket_3", 1));
        end

       if length(__comprob_f__) < 2 then
          error(msprintf("%s: Número erróneo de elementos en el argumento de entrada #%d: se esperan al menos %d elementos, pero el número actual es %d.\n", "rootBracket_3", 1, 2, length(__comprob_f__)));
       end
    end
    
    __comprob_f2__ = fp
       
    
    if and(type(__comprob_f2__) <> [11 13 15 130]) then
    //Debe ser una funcion (sin compilar o compilada?) o una lista
       error(msprintf("\n%s: Tipo erróneo de argumento #%d: se espera una función o lista.\n", "rootBracket_3", 1));
    end

    if type(__comprob_f2__) == 15 then
    // en el caso de que haya una lista
    // Verifica que el primer elemento en una lista es una función
        if and(type(__comprob_f2__(1)) <> [11 13]) then
          error(msprintf("\n%s: Tipo erróneo para argumento #%d: se espera una funcion en el primer elemento de una lista.\n", "rootBracket_3", 1));
        end

       if length(__comprob_f2__) < 2 then
          error(msprintf("%s: Número erróneo de elementos en el argumento de entrada #%d: se esperan al menos %d elementos, pero el número actual es %d.\n", "rootBracket_3", 1, 2, length(__comprob_f2__)));
       end
    end
    
    
    ve(1,1)=0;
    iterv=1;
    
    vx(1,1)=x0 //primera raíz del vector x
    rv=vx(1,1) //primera raiz a utilizar en el error%
    vi(1,1)=iterv; //guarda el número de iteración
    x=x0;

    fx0=rootNewton_cubic2_evalf(__comprob_f__, x); f_x(1,1)=fx0;
    
    fpv=rootNewton_cubic2_evalf(__comprob_f2__, x);
    r=x0-fx0/fpv; //Fórmula de Newton para la próxima raíz estimada
    iterv=iterv+1;
    vx(1,iterv)=r  //segunda raíz del vector vx
    rn=vx(1,iterv); //segunda raíz a utilizar en el error%
    vi(1,iterv)=iterv //guarda el número de iteracion
    fr=rootNewton_cubic2_evalf(__comprob_f__, x); f_x(1,iterv)=fr;
    
    if(rn~=0) then
      ve(1,iterv)=abs((rv-rn)/rn)*100; //obtiene el error%
    else
      ve(1,iterv)=100; //caso en el que el denominador es cero, error% se ajusta
      //a 100 
    end
        
    while (abs(r-x)>tol)&(iterv<=imax)       
       x=r; //Se asigna el valor de r anterior
       fr=rootNewton_cubic2_evalf(__comprob_f__, x); 
       fpv=rootNewton_cubic2_evalf(__comprob_f2__, x);
       r=x-fr/fpv; //Fórmula de Newton para la próxima raíz estimada
       iterv=iterv+1;
       //disp(iterv)
       vx(1,iterv)=r  //Se asigna a la columna iterv-isima el valor de iterv   
       rn=vx(1,iterv); //valor nuevo de raíz a utilizar en el error%
       rv=vx(1,iterv-1); //antiguo valor de raíz a utilizar en el error%
       vi(1,iterv)=iterv //guarda el numero de iteracion
       f_x(1,iterv)=fr
        
       if(rv~=0) then
         ve(1,iterv)=abs((rv-rn)/rn)*100;
       else
         ve(1,iterv)=ve(1,iterv-1); //caso en el que el denominador es cero, error% se ajusta
      //al valor de la anterior iteracion ;
       end
    end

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

function y = rootNewton_cubic2_evalf(__comprob_f__, x)
    if type(__comprob_f__) == 15 then
        // List case
        __comprob_fun__ = __comprob_f__(1);
        instr = "y = __comprob_fun__(x, __comprob_f__(2:$))";
    elseif or(type(__comprob_f__) == [11 13 130]) then
        // Function case
        instr = "y = __comprob_f__(x)";
    else
        error(msprintf("%s: Tipo erróneo de argumento de entrada #%d: Se espera una función.\n", "rootNewton_cubic2", 1));
    end
    ierr = execstr(instr, "errcatch")
    if ierr <> 0 then
        lamsg = lasterror();
        lclmsg = "%s: Error al evaluar la funcion : ""%s""\n";
        error(msprintf(lclmsg, "rootNewton_cubic2", lamsg));
    end
endfunction


