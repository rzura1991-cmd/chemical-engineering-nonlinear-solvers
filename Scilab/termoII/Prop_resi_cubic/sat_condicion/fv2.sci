

function fun=ffz(z,cof) //funcion que se ocupara para la obtencion del factor de compresibilidad con las ede
    fact1=cof(1,1); fact2=cof(1,2); fact3=cof(1,3);
    fun=z^3+fact1*z^2+fact2*z+fact3
endfunction


function fun=dffz(z,cof) //en el metodo de newton, funcion que servira como la derivada de ffz(z)
    fact1=cof(1,1); fact2=cof(1,2);
    fun=3*z^2+2*fact1*z+fact2
endfunction       


function lz=fv2(t,tc,p,pc,opn,r_prin,varargin)
    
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
    end 

    tol=0.00001
    imax=100;

    bet=ome*pr/tr
    q=psi*alf/(ome*tr)
            
    fact1=epsi*bet+sig*bet-1-bet
    fact2=epsi*sig*bet^2-epsi*bet-sig*bet-epsi*bet^2-sig*bet^2+q*bet
    fact3=-epsi*sig*bet^2-epsi*sig*bet^3-q*bet^2
    cof=[fact1,fact2,fact3]; //printf("linea 95 cof"); disp(cof)
    l1=list(ffz,cof)
    l2=list(dffz,cof)
              
    cd(r_prin)      
    r3=fullpath("..\..\Metodos numericos\rootNewton_cubic2.sci"); exec(r3, -1)
    
    if t<tc            
        z0v=1; z0l=bet
       
        vm1=rootNewton_cubic2(z0v,l1,l2,tol,imax,store=%F)
        zv=vm1(1,2)
               
        vm2=rootNewton_cubic2(z0l,l1,l2,tol,imax,store=%F)
        zl=vm2(1,2)
        
        lz=list(zv,zl,bet,q,sig,epsi)
        
    else      
        z0v=1;
        vm1=rootNewton_cubic2(z0v,l1,l2,tol,imax,store=%F)
        zv=vm1(1,2)
                   
        lz=list(zv,bet,q,sig,epsi)
    end
    
endfunction

