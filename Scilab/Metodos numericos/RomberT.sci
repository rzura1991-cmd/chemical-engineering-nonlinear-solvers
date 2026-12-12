
function res=TrapEq(nit,numc,a,b,lfun_pri)
    
    //disp(lfun_pri)
    fun=lfun_pri(1); lfun_sec=lfun_pri(2); pathDir=lfun_pri(3)
    //disp(fun)
    //disp(pathDir)
    //disp("Esta es lfun_sec")
    //disp(lfun_sec); disp("Aqui termina")
    
    h=(b-a)/nit; //disp(h)
    x=a

    suma=fun(x,lfun_sec,numc,pathDir)

    for i=1:nit-1
        x=x+h  
        suma=suma+2*fun(x,lfun_sec,numc,pathDir)
        
    end
    suma=suma+fun(b,lfun_sec,numc,pathDir)
    
    res=(b-a)*suma/(2*nit)
    
endfunction

                    
function res=Romberg(numc,a,b,lfun,itermax,tol)
    //disp(lfun)
    I=zeros(10,10)
    nit=1
    //disp(lfun)
    I(1,1)=TrapEq(nit,numc,a,b,lfun)
//    disp("primer valor de I")
//    disp(I(1,1))
    iter=0    
    ea=10; es=tol*100
    
    while ea>=es
        iter=iter+1
        nit=2^iter
        
        I(iter+1,1)=TrapEq(nit,numc,a,b,lfun)
        
        //disp(iter+1)
        for k=2:iter+1
            j=2+iter-k
            I(j,k)=(4^(k-1)*I(j+1,k-1)-I(j,k-1))/(4^(k-1)-1)
        end
        
        ea=abs((I(1,iter+1)-I(1,iter))/I(1,iter+1))*100
//        disp("Este es ea")
//        disp(ea); 
        if iter>=itermax 
            break
        end
        
    end
//    disp(iter)
//    disp(I)
    ultI=I(1,iter+1)
    res=list(I,ultI)
endfunction


//function y=f(x)
//    y=0.2+25*x-200*x^2+675*x^3-900*x^4+400*x^5
//endfunction
//
//function y=f1(x)
//    y=x^2-2*x+1
//endfunction
//

//n=1;
//res=TrapEq(n,a,b,cpH)
//disp(res)
//Rcons=8.314
//l1=list(list(1.702,9.081E-3,-2.164E-6,0),Rcons)
//path1="C:\Users\RAZZ\Desktop\tesis\version12\Scilab\termoII\Equilibrio_rxns\"
//path2=path1+"cal_HSK\cK.sci"; exec(path2,-1)
//path3=path1+"cal_HSK\CalcDH_DS.sci"; exec(path3,-1)
//itermax=10; tol=0.0001; numc=1
//
//lf_cpH=list(cpH_SVN,l1); lf_cpH_evalf=list(Int_cpH_evalf,lf_cpH,path1);
//
//a=260+273.15; b=600+273.15;
//res=Romberg(numc,a,b,lf_cpH_evalf,itermax,tol)
//disp(res(2))
//disp(res(1))

//a=533.15; b=873.15

//a=298.15; b=1073.15
//itermax=10; tol=0.0001; 
//

//l1=list(-7.663,10.815E-3,-3.45E-6,-0.135E5)
//lf_cpH=list(cpH,l1)
//lf_cpH_evalf=list(cpH_evalf,lf_cpH)
//
//Hint=Romberg(a,b,lf_cpH_evalf,itermax,tol); Rcons=8.314
//delH=Rcons*Hint
//disp(delH)
//
