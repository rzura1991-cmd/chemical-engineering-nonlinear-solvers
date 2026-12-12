
function fun=fcg(z,data) //funcion que se ocupara para la correlacion del tercer coeficiente de virial
    pr=data(1,1); tr=data(1,2); Bs=data(1,3); Cs=data(1,4);
    facpt=pr/tr
    fun=z-1-Bs*facpt/z-Cs*(facpt/z)^2
endfunction


function fun=dfcg(z,data) //funcion que se ocupara para la correlación del tercer coeficiente de virial
    pr=data(1,1); tr=data(1,2); Bs=data(1,3); Cs=data(1,4);
    facpt=pr/tr //para el metodo de newton, donde es necesario obtener la derivada de la funcion fcg(z)
    fun=1+Bs*facpt/z**2-2*Cs*(facpt/z)^3
endfunction        


function fun=ffz(z,cof) //funcion que se ocupara para la obtencion del factor de compresibilidad con las ede
    fact1=cof(1,1); fact2=cof(1,2); fact3=cof(1,3);
    fun=z^3+fact1*z^2+fact2*z+fact3
endfunction


function fun=dffz(z,cof) //en el metodo de newton, funcion que servira como la derivada de ffz(z)
    fact1=cof(1,1); fact2=cof(1,2);
    fun=3*z^2+2*fact1*z+fact2
endfunction       


function lz=fv2(t,tc,p,pc,op,opn,op_extra,r_prin,varargin)
    
    //condiciones reducidas
    tr=t/tc
    pr=p/pc

    //constantes adimensionales
    select opn
    case "A" then
        alf=1
        ome=1/8
        psi=27/64
        sig=0
        epsi=0
    case "B" then
        alf=tr^-0.5
        ome=0.08664
        psi=0.42748
        sig=1
        epsi=0
    case "C" then
        fac=varargin(1)
        facf=0.48+1.574*fac-0.176*fac^2
        alf=(1+facf*(1-tr^0.5))^2
        ome=0.08664
        psi=0.42748
        sig=1
        epsi=0
    case "D" then
        fac=varargin(1)
        facf=0.37464+1.5422*fac-0.26992*fac^2
        alf=(1+facf*(1-tr^0.5))^2
        ome=0.0778
        psi=0.45724
        sig=1+2^0.5
        epsi=1-2^0.5
    case "E" then
        B0=0.083-0.422/(tr^1.6)
        B1=0.139-0.172/(tr^4.2)
        Bs=B0+fac*B1
    
        C0=0.01407+0.02432/tr-0.00313/(tr^10.5)
        C1=-0.02676+0.05539/(tr^2.7)-0.00242/(tr^10.5)
        Cs=C0+fac*C1
        dat=[pr,tr,Bs,Cs]
    end 

    z0=1;
    tol=0.00001
    imax=100;

    if opn=="E" then //se define un if para manejar las ecuaciones de la correlación generalizada del tercer
//coeficiente de virial
        if op==1 | op==3 then //controla a las opciones del metodo de Regula Falsi y de Newton
            l1=list(fcg,dat)
            l2=list(dfcg,dat)  

            if op==1 then
                cd(r_prin)
                r4=fullpath("..\..\Metodos numericos\rootRegulaFA2p2.sci"); exec(r4, -1)
                regBracket=fullpath("..\..\..\Scilab")
                //r5=fullpath("..\..\Metodos numericos\rootBracket_3p3.sci"); exec(r5, -1)

                h=0.0005;
                vm=rootRegulaFA2(z0,h,l1,tol,imax,store=%F,regBracket)
                lz=vm(1,2)
            else 
                cd(r_prin)
                r3=fullpath("..\..\Metodos numericos\rootNewton_cubic2.sci"); exec(r3, -1)
            
                vm=rootNewton_cubic2(z0,l1,l2,tol,imax,store=%F)
                lz=vm(1,2)
            end
        else//unicamente trata del metodo de sustitucion sucesiva
            facpt=pr/tr
            z=1+Bs*facpt/z0+Cs*(facpt/z0)^2

            dif=abs(z-z0)
    
            while(dif>0.00001)
                z0=z
                facpt=pr/tr
                z=1+Bs*facpt/z0+Cs*(facpt/z0)^2
                dif=abs(z-z0)
            end
            
            lz=z
        end
    else //aqui se manejarn las ecuaciones cubicas de estado únicamente
        bet=ome*pr/tr
        q=psi*alf/(ome*tr)
        
        if op_extra==1
            z0v=1; z0l=bet
        
            if op==1 | op==3 then //controla las opciones de los metodos de Regula Falsi y de Newton
               fact1=epsi*bet+sig*bet-1-bet
               fact2=epsi*sig*bet^2-epsi*bet-sig*bet-epsi*bet^2-sig*bet^2+q*bet
               fact3=-epsi*sig*bet^2-epsi*sig*bet^3-q*bet^2
               cof=[fact1,fact2,fact3]; //printf("linea 95 cof"); disp(cof)
               l1=list(ffz,cof)
               l2=list(dffz,cof)
           
               if op==1       
                   //disp(r_prin)
                   cd(r_prin)
                   r4=fullpath("..\..\Metodos numericos\rootRegulaFA2p2.sci");
                   //disp(r4)
                   exec(r4, -1)
                   //r5=fullpath("..\..\Metodos numericos\rootBracket_3p3.sci"); exec(r5, -1)

                   h=0.0005;
                   regBracket=fullpath("..\..\..\Scilab")
                   vm1=rootRegulaFA2(z0v,h,l1,tol,imax,store=%F,regBracket)
                   zv=vm1(1,2)
               
                   vm2=rootRegulaFA2(z0l,h,l1,tol,imax,store=%F,regBracket)
                   zl=vm2(1,2)  
               
                   lz=list(zv,zl,bet,q,sig,epsi)
               
               else         
                   cd(r_prin)      
                               
                   r3=fullpath("..\..\Metodos numericos\rootNewton_cubic2.sci"); 
                   //printf("\t\t\tlinea 118, fv2\n"); 
                   //printf("\t\t"); printf(r_prin); 
                   //printf("\n")
                   //printf(r3)
                   exec(r3, -1)

                   //disp(r3)
                   //printf("linea 121 fv2, z0v, l1, l2, tol, imax"); disp(z0v); disp(l1); disp(l2); disp(tol); disp(imax)
                   vm1=rootNewton_cubic2(z0v,l1,l2,tol,imax,store=%F)
                   zv=vm1(1,2)
               
                   vm2=rootNewton_cubic2(z0l,l1,l2,tol,imax,store=%F)
                   zl=vm2(1,2)
                   
                   lz=list(zv,zl,bet,q,sig,epsi)
               
               end                           
    
             else //unicamente trata del metodo de sustitución sucesiva
                fracv=(z0v-bet)/((z0v+epsi*bet)*(z0v+sig*bet))
                zv=1+bet-q*bet*fracv

                dif=abs(zv-z0v)
                
                itermax=100; it1=0
                while(dif>0.00001)
                    z0v=zv
                    fracv=(z0v-bet)/((z0v+epsi*bet)*(z0v+sig*bet))
                    zv=1+bet-q*bet*fracv
                    dif=abs(zv-z0v)
                    
                    //disp(z0v)
                    it1=it1+1
                    if it1>itermax
                        break
                    end
                    
                end
                
                fracl=(1+bet-z0l)/(q*bet)            
                zl=bet+(z0l+epsi*bet)*(z0l+sig*bet)*fracl

                dif=abs(zl-z0l)
                
                it2=0
                while(dif>0.00001)
                    z0l=zl
                    fracl=(1+bet-z0l)/(q*bet)            
                    zl=bet+(z0l+epsi*bet)*(z0l+sig*bet)*fracl                                
                    dif=abs(zl-z0l)
                    
                    //disp(z0v)
                    it2=it2+1
                    if it2>itermax
                        break
                    end
                end
                     
                if it1<itermax & it2<itermax
                    lz=list(zv,zl,bet,q,sig,epsi)
                else
                    lz=0
                    
                end
             end
        
        else //en el caso de que no se desee obtener el factor de compresibilidad y volumen de liquido saturado
            if op==1 | op==3 then //controla las opciones de los metodos de Regula Falsi y de Newton
               fact1=epsi*bet+sig*bet-1-bet
               fact2=epsi*sig*bet^2-epsi*bet-sig*bet-epsi*bet^2-sig*bet^2+q*bet
               fact3=-epsi*sig*bet^2-epsi*sig*bet^3-q*bet^2
               cof=[fact1,fact2,fact3]
               l1=list(ffz,cof)
               l2=list(dffz,cof)
           
               if op==1  
                   cd(r_prin)
                   r4=fullpath("..\..\Metodos numericos\rootRegulaFA2p2.sci"); exec(r4, -1)
//                   r5=fullpath("..\..\Metodos numericos\rootBracket_3p3.sci"); exec(r5, -1)

                   h=0.0005;
                   regBracket=fullpath("..\..\..\Scilab")
                   vm=rootRegulaFA2(z0,h,l1,tol,imax,store=%F,regBracket)
                   lz=vm(1,2)  
               else          
                   cd(r_prin)
                   r3=fullpath("..\..\Metodos numericos\rootNewton_cubic2.sci"); exec(r3, -1)
                   
                   vm=rootNewton_cubic2(z0,l1,l2,tol,imax,store=%F)
                   lz=vm(1,2)
               end      
    
             else //unicamente trata del metodo de sustitución sucesiva
                frac=(z0-bet)/((z0+epsi*bet)*(z0+sig*bet))
                z=1+bet-q*bet*frac

                dif=abs(z-z0)
                
                itermax=100; it=0    
                while(dif>0.00001)
                    z0=z
                    frac=(z0-bet)/((z0+epsi*bet)*(z0+sig*bet))
                    z=1+bet-q*bet*frac
                    dif=abs(z-z0)
                    
                    it=it+1
                    if it>itermax
                        break
                    end

                end
                            
                if it>itermax                        
                    lz=0
                
                else
                    lz=z
                end
                  
            end
        end
                    
    end //termina if donde se restringe a las opl
endfunction

