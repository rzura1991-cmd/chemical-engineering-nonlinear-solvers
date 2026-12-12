//rootRegula.sci
//Implementa el método de Regula Falsi para encontrar una raíz f(x) = 0.
//Requiere un valor inicial x0 y un tama;o de paso h.
//Llama a la funcion rootBracket para encontrar un intervalor que acote a la
//la raíz. Retorna una raíz como r con un error maximo tol.

funcprot(0)
function vm=rootRegulaFA2(varargin)
        
    //Obtiene los argumentos de entrada
    __comprob_f__ = varargin(3)
    //disp("Este es __comprob_f_")
    //disp(__comprob_f__)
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
    
    x0=varargin(1)
    h=varargin(2)
    tol=varargin(4)
    imax=varargin(5)
    store=varargin(6)
    pathDir=varargin(7); pathBracket=pathDir+"\Metodos numericos\rootBracket_3p3.sci"; exec(pathBracket,-1)
        
    [xl,xu]=rootBracket_3(__comprob_f__,x0,h);//LLama a la funcion rootBracket que
    //disp("Este es el primer xl")
    //disp(xl)
    //disp("Este es el primer xu")
    //disp(xu)
    //devuelve un valor xl y xu
    ve=[0,0];
    iterv = 1;
    
    fxl=rootRegulaFA2_evalf(__comprob_f__, xl);
    //disp("Este es fxl")
    //disp(fxl)
    fxu=rootRegulaFA2_evalf(__comprob_f__, xu);
    //disp("Este es fxl")
    //disp(fxl)
        
    x=xu-fxu*(xl-xu)/(fxl-fxu); //Punto medio del interavalo
    fx=rootRegulaFA2_evalf(__comprob_f__, x)
    
    if(sign(fx)==sign(fxl)) //r esta en x,xu
       xl=x;                //Se mueve xl a x
       fxl=fx;
    elseif(sign(fx)==sign(fxu)) //r esta en xl,x
       xu=x;                    //Se mueve xu a x
       fxu=fx;
    else //Caso improbable en el que fx==0, la raíz se ha encontrado 
       xl=x;//El intervalo se reduce a xl = xu = x  
       xu=x;
    end
    
    vi(1,1)=iterv;
    vx(1,1)=x;
    f_x(1,1)=fx;
    iterv=iterv+1;

    //disp("Este es xl")
    //disp(xl)
    //disp("Este es xu")
    //disp(xu)
    //disp("Este es fxl")
    //disp(fxl)
    //disp("Este es fxu")
    //disp(fxu)

    if (fxl*fxu>=0)//Se asegura que a,b contiene una raíz
        error('rootRegulaFA2: fxl*fxu>=0');
    end
    while(abs(xu-xl)/2>tol & iterv<imax) 
        //Se detiene cuando el error en la raíz <tol y el
        //numero de iteraciones > 100
        x=xu-fxu*(xl-xu)/(fxl-fxu); //Punto medio del interavalo
        fx=rootRegulaFA2_evalf(__comprob_f__, x);
        if(sign(fx)==sign(fxl)) //r esta en x,xu
            xl=x;                //Se mueve xl a x
            fxl=fx;
        elseif(sign(fx)==sign(fxu)) //r esta en xl,x
            xu=x;                    //Se mueve xu a x
            fxu=fx;
        else //Caso improbable en el que fx==0, la raíz se ha encontrado 
            xl=x;//El intervalo se reduce a xl = xu = x  
            xu=x;
        end
        
        vi(1,iterv) = iterv   //Se asigna a la columna iter-isima de vi el  
        //valor de iter
        vx(1,iterv) = x   //Se asigna a la columna iter-isima de vx el  
        //valor de iter  
        f_x(1,iterv)=fx;
        rn=vx(1,iterv);
        rv=vx(1,iterv-1);     
        
        if(iterv>=2) then
            if(rv~=0) then
                ve(1,iterv)=abs((rv-rn)/rn)*100;
            else
                ve(1,iterv)=0;
            end
        end
        iterv = iterv +1;
    end

    if (store==%T) then
        vm(1:iterv-1,1) = vi(1,1:iterv-1)' //extrae los valores del vector vi desde 
         //la columna 0 hasta la columna iter-isima
        vm(1:iterv-1,2) = vx(1,1:iterv-1)'  //igual que en la anterior linea pero con el vector vx
        vm(1:iterv-1,3)= f_x(1,1:iterv-1)'
        vm(1:iterv-1,4) = ve(1,1:iterv-1)'  //igual que en la anterior linea pero con el vector vx
        
    else
        vm=[iterv-1,vx(1,iterv-1),f_x(1,iterv-1),ve(1,iterv-1)]
    end
endfunction 

function y = rootRegulaFA2_evalf(__comprob_f__, x)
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
        error(msprintf(lclmsg, "rootRegulaFA2", lamsg));
    end
endfunction

