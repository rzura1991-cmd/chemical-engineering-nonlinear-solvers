
function Cof=NRTLcomp(alf,bij,Tsis,x,n)//R debe ser 1.987 cal/(mol*K) porque los coeficientes aij
    //tienen unidades de cal/mol, R puede evitarse como parámetro
    R=1.987

    for i=1:n
        for j=1:n
           tauij(i,j)=bij(i,j)/(R*Tsis); 
           G(i,j)=exp(-alf(i,j)*tauij(i,j));           
        end    
    end
    //disp(tauij) 
    
    for i=1:n
        for j=1:n
            for k=1:n
                p11(k)=x(k)*tauij(k,j)*G(k,j)
            end
            s1_n(j)=sum(p11)
            
            for k=1:n
                p12(k)=G(k,j)*x(k)
            end
            s1_d(j)=sum(p12)
            
            s1t(j)=s1_n(j)/s1_d(j)
            //printf("\nEste es frac %d antes de la resta con tauij: %f",j,s1t(j))            
            
            frac(j)=tauij(i,j)-s1t(j)            
            //printf("\nEste es frac %d luego de la resta de tauij: %f",j,frac(j))            
            
            p21(j)=x(j)*G(i,j)
            p22(j)=p21(j)*frac(j)
            
            for k=1:n
                p23(k)=G(k,j)*x(k)
            end
            s2_d(j)=sum(p23)
            
            frac2(j)=p22(j)/s2_d(j)
            //printf("\nEste es prod %d con corchetes: %f",j,frac2(j))  
            
        end
        sfrac2(i)=sum(frac2)
        //printf("\nEste es suma del termino 2 de la ecuacion para el componente %d : %f",i,sfrac2(i))  
        
        for j=1:n
            p31(j)=tauij(j,i)*G(j,i)*x(j)            
        end
        s3_n(i)=sum(p31)
        //disp(s3_n(j))
        
        for k=1:n
            p32(k)=G(k,i)*x(k)
        end
        s3_d(i)=sum(p32)
        //disp(s3_d(i))
        
        frac3(i)=s3_n(i)/s3_d(i)
        //printf("\nEste es el termino 1 de la ecuacion para el componente %d : %f",i,frac3(i))  
        
        ln_coef_act(1,i)=frac3(i)+sfrac2(i)
    end        
    
    for i=1:n
        Cof(1,i)=exp(ln_coef_act(1,i));
    end    

endfunction

//n=2 //sistema 1-propanol(1) / agua(2)
//alf=[0, 0.5081; 0.5081, 0];
//bij=[0,500.4;1636.57,0]
//x=[0.3,0.7]
//Tsis=360.84603 //solucion ideal
//Tsis=360.652897 //phi, solucion ideal
//Tsis=360.656226 //phi, solucion real
//cof=NRTLcomp(alf,bij,Tsis,x,n)
//disp("los coeficientes de actividad son ")
//disp(cof)

//n=3 //sistema acetona(1) / metanol(2) / agua(3)
//alf=[0,0.3084,0.5343;0.3084,0,0.22994;0.5343,0.2994,0];
//bij=[0,184.7,631.05;222.64,0,-253.88;1197.41,845.21,0]
//x=[0.3,0.4,0.3]
//Tsis=345.88986 //t de prueba
//Tsis=334.52711 //solucion ideal
//Tsis=334.580401 //phi, solucion ideal
//Tsis=334.57608 //phi, solucion real
//cof=NRTLcomp(alf,bij,Tsis,x,n)
//disp("los coeficientes de actividad son ")
//disp(cof)

//n=4 //sistema benceno(1)/etanol(2)/metilciclopentano(3)/benceno(4)
//v=[127.301,58.68,109.67,89.41]
//a1j=[0,283.63,272.09,169.92]; a2j=[2281.99,0,2221.47,1297.9]; a3j=[-175.7,161.53,0,97.33]; a4j=[173.93,131.47,161.44,0]
//aij(1,1:4)=a1j; aij(2,1:4)=a2j; aij(3,1:4)=a3j; aij(4,1:4)=a4j
//x=[0.162,0.068,0.656,0.114]
//Tsis=335.857234;
//cof=Wcomp4(v,aij,Tsis,x)
//disp(cof)
