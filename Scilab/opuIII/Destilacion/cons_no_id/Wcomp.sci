
function Cof=Wcomp(v,aij,Tsis,x,n)//R debe ser 1.987 cal/(mol*K) porque los coeficientes aij
    //tienen unidades de cal/mol, R puede evitarse como parámetro
    R=1.987

    for i=1:n
        for j=1:n
           lamb(i,j)=v(j)*exp(-aij(i,j)/(R*Tsis))/v(i);         
        end    
    end
    //disp(lamb) 

    for i=1:n
        for j=1:n
            p1(j)=x(j)*lamb(i,j)
        end
        s1(1,i)=1-log(sum(p1))
        //disp("s1")
        //disp(s1(1,i))
           
        for k=1:n
            p2(k)=x(k)*lamb(k,i)
          
            for j=1:n
               p3(j)=x(j)*lamb(k,j)
            end
            s3=sum(p3)              
              
            rk(k)=p2(k)/s3   
            //disp("rk")
            //disp(rk(k))
        end
           
        sk(1,i)=-sum(rk)           
        //disp("sk")
        //disp(sk(1,i))
           
        //disp(s1(1,i))
        //disp(sk(1,i))
        ln_coef_act(1,i)=s1(1,i)+sk(1,i)
        //disp(ln_coef_act(1,i))
    end

    for i=1:n
        Cof(1,i)=exp(ln_coef_act(1,i));
    end    

endfunction
