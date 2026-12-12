

function y=cpH_SVN(t,l1)
    //disp(l1)
    ccp=l1(1); Rcons=l1(2)
    A=ccp(1); B=ccp(2); C=ccp(3); D=ccp(4); 
    y=(A+B*t+C*t^2+D*t^-2)*Rcons
endfunction


function y=cpH_Prausnitz_4ed(t,l1)    
    A=l1(1); B=l1(2); C=l1(3); D=l1(4);
    y=A+B*t+C*t^2+D*t^3
endfunction


function y=cpH_Prausnitz_5ed(t,l1) 
    ccp=l1(1); Rcons=l1(2)
    a0=ccp(1); a1=ccp(2); a2=ccp(3); a3=ccp(4); a4=ccp(5); Rcons=l1(2)
    y=(a0+a1*t+a2*t^2+a3*t^3+a4*t^4)*Rcons
endfunction


function y=cpH_Perry7_1(t,l1) 
    //disp(t); disp(l1)
    C1=l1(1); C2=l1(2); C3=l1(3); C4=l1(4); C5=l1(5)
    y=(C1+C2*((C3/t)/sinh(C3/t))^2+C4*((C5/t)/cosh(C5/t))^2)/1000
endfunction


function y=cpH_Perry7_2(t,l1)    
    C1=l1(1); C2=l1(2); C3=l1(3); C4=l1(4); C5=l1(5)
    y=C1+C2*t+C3*t^2+C4*t^3+C5*t^4
endfunction


function y=cpH_Perry7_3(t,l1)    
    C1=l1(1); C2=l1(2); C3=l1(3); C4=l1(4)
    y=C1+C2*ln(t)+C3/t+C4*t
endfunction


function y=cpH_Perry8_1(t,l1)    
    C1=l1(1); C2=l1(2); C3=l1(3); C4=l1(4); C5=l1(5)
    y=C1+C2*t+C3*t^2+C4*t^3+C5*t^4
endfunction


function y=cpH_Perry8_2(t,l1)    
    C1=l1(1); C2=l1(2); C3=l1(3); C4=l1(4); C5=l1(5)
    y=C1+C2*((C3/t)/sinh(C3/t))^2+C4*((C5/t)/cosh(C5/t))^2
endfunction


function y = Int_cpH_evalf(t,lf_cpH,numc,pathDir)
    //disp("hola Int_cpH_evalf")
    
    if numc==1 then
        f_cpH=lf_cpH(1)
        instr = "y = f_cpH(t,lf_cpH(2))";
        execstr(instr)
        
    elseif numc>1 
        dir1=pathDir+"opcionesRxn\func_cad.sci"; exec(dir1,-1)
        //disp(dir1)    
        
        car="func";
        lf=lf_cpH(1); lc=lf_cpH(2); lv=lf_cpH(3)
        //disp(lf_cpH)
        
        vf=func_def(car,lf,numc); execstr(vf); //disp(func1)
        //disp(vf)
        sum_fun=func_cad_impH(car,lc,lv,numc)
        //disp(sum_fun)
        
        instr="y="+sum_fun; //disp(instr)
        execstr(instr)   
    end
       
    //disp("termina Int_cpH_evalf")
endfunction


function y = Int_cpS_evalf(t,lf_cpS,numc,pathDir)
    //disp("hola")
    
    if numc==1 then
        f_cpS=lf_cpS(1)
        instr = "y = f_cpS(t,lf_cpS(2))/t";
        execstr(instr)
        
    elseif numc>1 
        dir1=pathDir+"opcionesRxn\func_cad.sci"; exec(dir1,-1)
        //disp(dir1)
        
        car="func";
        lf=lf_cpS(1); lc=lf_cpS(2); lv=lf_cpS(3)
                
        vf=func_def(car,lf,numc); execstr(vf); //disp(func1)
        sum_fun=func_cad_impS(car,lc,lv,numc)
        
        instr="y="+sum_fun; //disp(type(st5))
        execstr(instr)   
    end
        
endfunction

