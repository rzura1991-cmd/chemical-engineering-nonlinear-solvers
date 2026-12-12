function [st3,st4]=phitab_imp(n,car1,car3)    
    st3=""
    for i=1:n+2
       if i==1
           st1(i)="\n      N iter"

       elseif i==2
           st1(i)="        "+car1
       
       elseif i==3
           st1(i)="         phi"+string(i-2)
           
       elseif i~=1 | i~=2 |i~=3
           st1(i)="        phi"+string(i-2)
       end   
    
       st3=st3+st1(i)    
    end    //disp(st3)    
            
    st4="\n       "+car3
    
endfunction


function [st3,st4]=coactab_imp(n,car1,car3)  
    st3=""
    for i=1:n+2
       if i==1
           st1(i)="\n      N iter"

       elseif i==2
           st1(i)="        "+car1
       
       elseif i==3
           st1(i)="       cof act"+string(i-2)
           
       elseif i~=1 | i~=2 | i~=3
           st1(i)="    cof act"+string(i-2)
       end   
    
       st3=st3+st1(i)    
    end    //disp(st3)    
    
    st4="\n       "+car3
    
endfunction

function [st3,st4]=pstab_imp(n,car1,car3)    
    st3=""
    for i=1:n+2
       if i==1
           st1(i)="\n      N iter"

       elseif i==2
           st1(i)="        "+car1

       elseif i==3
           st1(i)="         p"+string(i-2)+"s"
           
       elseif i~=1 | i~=2 | i~=3
           st1(i)="         p"+string(i-2)+"s"
       end   
    
       st3=st3+st1(i)    
    end    //disp(st3)    
        
    st4="\n       "+car3
    
endfunction

function [st3,st4]=comptab_imp(n,car1,car2,car3)    
    st3=""
    for i=1:n+2
       if i==1
           st1(i)="\n      N iter"

       elseif i==2
           st1(i)="          "+car1

       elseif i==3
           st1(i)="        "+car2+string(i-2)

       elseif i~=1 | i~=2 | i~=3
           st1(i)="          "+car2+string(i-2)
       end   
    
       st3=st3+st1(i)    
    end    //disp(st3)    
        
    st4="\n       "+car3
    //printf(car3)
endfunction

function [st3,st4]=comptab_impK(n,car1,car2,car3)    
    st3=""
    for i=1:n+2
       if i==1
           st1(i)="\n   N iter"

       elseif i==2
           st1(i)="      "+car1

       elseif i==3
           st1(i)="            "+car2+string(i-2)

       elseif i~=1 | i~=2 | i~=3
           st1(i)="           "+car2+string(i-2)
       end   
    
       st3=st3+st1(i)    
    end    //disp(st3)    
        
    st4="\n    "+car3
    //printf(car3)
endfunction

//printf("\n\n")
//n=6;
//coetf1A1=zeros(2,n+2); coetf1A1(:)=1.000001
//car1="T"; car2="x"; car3="Tem"

//[st3,st4]=comptab_imp(n,car1,car2)   
//printf(st3); printf(st4)
//disp(coetf1A1)

// open a file as text with write property
//path="C:\Users\RAZZ\Desktop\tesis\version12\Scilab\opuIII\DestilacionInstantanea_valoresK\opcionesK"

//[st3,st4]=pstab_imp(n,car1)   
//printf(st3); printf(st4)
//disp(coetf1A1)

//[st3,st4]=coactab_imp(n,car1) 
//printf(st3); printf(st4)
//disp(coetf1A1)

//[st3,st4]=phitab_imp(n,car1) 
//printf(st3); printf(st4)
//disp(coetf1A1)
