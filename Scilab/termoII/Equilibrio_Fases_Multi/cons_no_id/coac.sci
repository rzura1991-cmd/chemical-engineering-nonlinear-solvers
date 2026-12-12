
function cof=coac(opa,prop,Tsis,x,n,pathDir)
    if opa~=0 then      
        if opa==1 then
            l1=pathDir+"cons_no_id\Wcomp.sci"; exec(l1,-1)  
            //disp(l1)      
        
            v=prop(1); aij=prop(2); 
            cof=Wcomp(v,aij,Tsis,x,n)
        
        elseif opa==2 then
            l1=pathDir+"cons_no_id\NRTLcomp.sci"; exec(l1,-1)
            //disp(l1)
        
            alf=prop(1); bij=prop(2);
            cof=NRTLcomp(alf,bij,Tsis,x,n)
            
        elseif opa==3 then
            
            if n==2
                l1=pathDir+"cons_no_id\UNIFAC2.sci"; exec(l1,-1)
                coft=UNIFAC2(Tsis,x); cof=coft'
                                
            elseif n==3
                l1=pathDir+"cons_no_id\UNIFAC3.sci"; exec(l1,-1)             
                coft=UNIFAC3(Tsis,x); cof=coft'

            elseif n==4
                l1=pathDir+"cons_no_id\UNIFAC4.sci"; exec(l1,-1)
                coft=UNIFAC4(Tsis,x); cof=coft'
            end
            
        end
    end
endfunction

function prop=in_dat_cof(opa,n)  
                
        if opa==1    
            printf("\nIngrese el vector de los volúmenes molares de los compuestos en la mezcla en el orden indicado.")    
            printf("\n")
            st2=""
            for i=1:n      
            
                if i~=n
                    s2="v"; s3=string(i); s6=", "
                    st(i)=s2+s3+s6

                elseif i==n
                    s2="v"; s3=string(i); s6=": "; 
                    st(i)=s2+s3+s6
                end  
                //disp(st(i))
                st2=st2+st(i)               
           end
             
           v_st=input(st2,"string");
           vtem=evstr(strsplit(v_st,", ")); vtem2=vtem'; s1=size(vtem2); vs1=s1(1,2)
           //disp(aijtem)
                
           cdc=(type(vtem2)~=1 | vs1~=n)
                      
           while cdc              
               sf_aux="\nEl vector debe tener "+string(n)+" columnas.\n"
               printf(sf_aux);
               printf("\nIngrese el vector de los volúmenes molares de los compuestos en la mezcla en el orden indicado.")
               
               v_st=input(st2,"string");
               vtem=evstr(strsplit(v_st,", ")); vtem2=vtem'; s1=size(vtem2); vs1=s1(1,2)
                        
               cdc=(type(vtem2)~=1 | vs1~=n) 
           end
           clear vs1; clear s1; clear st2, clear sf_aux
           
            v=zeros(1,n)
            v(:)=vtem2(:); clear xtem2
            
            //disp("Este es v")
            //disp(v)
                
            printf("\nIngrese la matriz de los parámetros de la ecuación de Wilson en el orden indicado") 
            
            for i=1:n
                st2(i)=""
            
                for j=1:n
                    if j==i
                        if j~=n
                            st(j)="0, "
                            //printf(st(j))
                            //disp(j)
                        elseif j==n
                            st(j)="0"
                            //disp(j)
                        end 
                
                    elseif j~=i
                        if j~=n
                            s2="a"; s3=string(i); s5=string(j); s6=", "
                            st(j)=s2+s3+s5+s6
                            //printf(st(j)) 
                            //disp(j)
                
                        elseif j==n
                            s2="a"; s3=string(i); s5=string(j);
                            st(j)=s2+s3+s5
                            //printf(st(j)) 
                            //disp(j)
                        end  
                    end
          
                    st2(i)=st2(i)+st(j) 
                end
                //disp(st2(i))    
            end

            aij=zeros(n,n)
            
            for i=1:n    
                printf("\n")
                sf(i)=st2(i)+" (incluya el cero en la columna "+string(i)+"): "
                aij_st=input(sf(i),"string");
                aijtem=evstr(strsplit(aij_st,", ")); aijtem2=aijtem'; s1=size(aijtem2); vs1=s1(1,2)
                //disp(aijtem)
                     
                cdc=((type(aijtem2)~=1 | vs1~=n) | aijtem2(1,i)~=0)
        
                while cdc
                  sf_aux="\nEl vector debe tener"+string(n)+" valores, incluyendo al cero"
                  printf(sf_aux);
                  aij_st=input(sf(i),"string");
                  aijtem=evstr(strsplit(aij_st,", ")); aijtem2=aijtem'; s1=size(aijtem2); vs1=s1(1,2)
                        
                  cdc=((type(aijtem2)~=1 | vs1~=n) | aijtem2(1,i)~=0)
                end 
                clear vs1; clear s1;      

                aij(i,:)=aijtem2                
            end
            clear st2; clear st; clear sf, clear sf_aux
                        
            //disp("Este es aij")
            //disp(aij)
         
            prop=list(v,aij)    
            //disp(prop)
            //disp(opa)
             
        elseif opa==2
            printf("\n")
            
            printf("\nIngrese el parámetro (n=2) o los parámetros (n>2) alfa\n ") 
            printf("\nEl parámetro alfa es el mismo para un juego de 2 componentes\n")
            printf("\nAsí que por ejemplo alfa(1,2) es igual a alfa(2,1)\n")
              
            alf=zeros(n,n)
            for i=1:n
                for j=i:n
                    if j>i
                        printf("\nIngrese alfa(%d,%d): ",i,j)
                        alf_st=input("?: ","string");
                        alftem=evstr(alf_st); s1=size(alftem); vs1=s1(1,2)
                
                        cdc=(type(alftem)~=1 | vs1~=1)
        
                        while cdc
                            printf("\nIngrese una vez el parámetro alfa para un juego de 2 componentes\n")
                            printf("\nalfa(%d,%d): ",i,j)  
                            alf_st=input("?: ","string");
                            alftem=evstr(alf_st); s1=size(alftem); vs1=s1(1,2)
                
                            cdc=(type(alftem)~=1 | vs1~=1)
                        end
                        clear vs1; clear s1;                 
                        alf(i,j)=alftem; 
                        alf(j,i)=alf(i,j)                        
                    end
                end   
            end   
            //disp("Este es alf")
            //disp(alf)   
            
            printf("\nIngrese la matriz de los parámetros de la ecuación NRTL en el orden indicado")
            
            for i=1:n
                st2(i)=""
                for j=1:n
                    if j==i
                        if j~=n
                            st(j)="0, "
                            //printf(st(j))
                            //disp(j)
                        elseif j==n
                            st(j)="0 (incluya el cero en la columna "+string(i)+"): "
                            //disp(j)
                        end 
                
                    elseif j~=i
                        if j~=n
                            s2="b"; s3=string(i); s5=string(j); s6=", "
                            st(j)=s2+s3+s5+s6
                            //printf(st(j)) 
                            //disp(j)
                
                        elseif j==n
                            s2="b"; s3=string(i); s5=string(j); s6=" (incluya el cero en la columna "+string(i)+"): "
                            st(j)=s2+s3+s5+s6
                            //printf(st(j)) 
                            //disp(j)
                        end
            
                    end
          
                    st2(i)=st2(i)+st(j)         
                end
                //disp(st2(i))    
            end 

            bij=zeros(n,n)
            for i=1:n    
                printf("\n")
                bij_st=input(st2(i),"string");
                bijtem=evstr(strsplit(bij_st,", ")); bijtem2=bijtem'; s1=size(bijtem2); vs1=s1(1,2)
                //disp(aijtem)
                     
                cdc=((type(bijtem2)~=1 | vs1~=n) | bijtem2(1,i)~=0)
        
                while cdc
                  sf_aux="\nEl vector debe tener "+string(n)+" valores, incluyendo al cero.\n"
                  printf(sf_aux);
                  bij_st=input(st2(i),"string");
                  bijtem=evstr(strsplit(bij_st,", ")); bijtem2=bijtem'; s1=size(bijtem2); vs1=s1(1,2)
                        
                  cdc=((type(bijtem2)~=1 | vs1~=n) | bijtem2(1,i)~=0)
                end
                clear vs1; clear s1;      

                bij(i,:)=bijtem2    
            end   
            
            //disp("Este es bij")
            //disp(bij)   
         
             prop=list(alf,bij)    
             //disp(prop)
             //disp(opa) 
        end
        
endfunction

//opa=1; n=2
//prop=in_dat_cof(opa,n)
//disp(prop)
