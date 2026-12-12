//rootBracket.sci
//Dada una función f(x), un valor inicial x=x0 y un tama;o de
//paso, busca un xl y un xu tal que f(x) cambien de signo 
//dentro del intervalo [a,b], por lo tanto acotando una raíz.

//la funcion original aceptaba unicamente tres argumentos: f, x0 y h
//los argumentos de entrada se cambiaron por varargin para poder admitir los parametros 
//de la funcion

function [xl,xu]=rootBracket_3(varargin)
    //Obtiene los argumentos de entrada
    __comprob_f__ = varargin(1)
    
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
       //disp("este es __comprob_f__")
       //disp(__comprob_f__)
       if length(__comprob_f__) < 2 then
          error(msprintf("%s: Número erróneo de elementos en el argumento de entrada #%d: se esperan al menos %d elementos, pero el número actual es %d.\n", "rootBracket_3", 1, 2, length(__comprob_f__)));
       end
    end
    
    x0=varargin(2)
    //disp("Este es x0")
    //disp(x0)
    h=varargin(3)
    //disp("Este es h")
    //disp(h)
    
    xl=x0;
    //disp("Este es xl")
    //disp(xl)
    fxl=rootBracket_evalf(__comprob_f__, xl);
    //disp("Este es fxl")
    //disp(fxl)
    
    xu=xl+h;
    //disp("Este es xu")
    //disp(xu)
    fxu=rootBracket_evalf(__comprob_f__, xu);
    //disp("Este es fxu")
    //disp(fxu)
    
    done=(sign(fxl)~=sign(fxu)); //si los signos de fxl y fxu difieren 
    //el programa ha cumplido su proposito
    if(~done)//si no hemos acotado la raíz
        if(abs(fxu)>abs(fxl))//chequea si a -> b se está moviendo lejos
            //del eje x
            h=-h;//si es asi, utiliza un paso en la otra direccion
            xu=xl;//y comenzaremos desde xl en lugar de xu 
            fxu=fxl;
        end
    end
    while(~done)
        xl=xu;//toma otro paso
        fxl=fxu;
        h=2*h;//toma pasos mas grandes cada vez
        
        xu=xl+h;
        fxu=rootBracket_evalf(__comprob_f__, xu);    
        done=(sign(fxu)~=sign(fxl));
        if ((abs(fxu)>abs(fxl))&(~done))
            error("rootBracket: cannot find a bracket");
        end
    end
    
    if xu<0 then
        xu=0
    elseif xl<0 then
        xl=0
    end
endfunction

function y = rootBracket_evalf(__comprob_f__, x)
    if type(__comprob_f__) == 15 then
        // List case
        __comprob_fun__ = __comprob_f__(1);
        instr = "y = __comprob_fun__(x, __comprob_f__(2:$))";
    elseif or(type(__comprob_f__) == [11 13 130]) then
        // Function case
        instr = "y = __comprob_f__(x)";
    else
        error(msprintf("%s: Tipo erróneo de argumento de entrada #%d: Se espera una función.\n", "rootBracket_3", 1));
    end
    ierr = execstr(instr, "errcatch")
    if ierr <> 0 then
        lamsg = lasterror();
        lclmsg = "%s: Error al evaluar la funcion : ""%s""\n";
        error(msprintf(lclmsg, "rootBracket_3", lamsg));
    end
endfunction
