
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
    format(9)
    for i=1:n
        Cof(1,i)=exp(ln_coef_act(1,i));
    end    

endfunction

//n=2 //sistema 1-propanol(1) / agua(2)
//v=[75.14,18.07];
//aij=[0,775.48;1351.9,0]
//x=[0.3,0.7]
//Tsis=361.107695 //solucion ideal
//Tsis=361.424235 //solucion ideal, resuelto con secante
//Tsis=361.243071 //phi, solucion ideal
//Tsis=361.246329 //phi, solucion real
//cof=Wcomp(v,aij,Tsis,x,n)
//disp("los coeficientes de actividad son ")
//disp(cof)
//
//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//v=[74.05,40.73,18.07];
//aij=[0,-161.88,291.27;583.11,0,107.38;1448.01,469.55,0]
//x=[0.3,0.4,0.3]
//Tsis=334.085037 //solucion ideal
////Tsis=334.09455 //phi, solucion ideal
////Tsis=334.093 //phi, solucion real
//format(9)
//cof=Wcomp(v,aij,Tsis,x,n)
//disp("los coeficientes de actividad son ")
//disp(cof)

//n=4 //sistema benceno(1)/etanol(2)/metilciclopentano(3)/benceno(4)
//v=[127.301,58.68,109.67,89.41]
//a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9]; a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
//aij(1,1:4)=a1j; aij(2,1:4)=a2j; aij(3,1:4)=a3j; aij(4,1:4)=a4j
//x=[0.162,0.068,0.656,0.114]

//sin coeficientes del virial
//Tsis=335.858656; //ley de Raoult modificada
//Tsis=335.496877 //phi, solucion ideal
//Tsis=335.484745 //phi, solucion real

//con coeficientes del virial
//Tsis=335.469004 //phi, solucion ideal
//Tsis=335.699134
//disp("los coeficientes de actividad son ")
//cof=Wcomp(v,aij,Tsis,x,n)
//disp(cof)
