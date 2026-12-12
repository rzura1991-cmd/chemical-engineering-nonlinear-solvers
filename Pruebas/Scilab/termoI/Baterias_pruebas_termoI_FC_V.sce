
function bat(est,ec,met)
    
    r_prin="C:\Users\RAZZ\Desktop\tesis\version12\Scilab\termoI\prop_volumetricas_fluidos_puros\" 
    r2=r_prin+"sub_file\prueba_sat.sce"; exec(r2,-1)
        
    tc=425.1; pc=37.96
    
    if est==1
        consat=1; t=350; p=9.4573; 
    
    elseif est==2
        consat=2; t=350; p=25;
    
    elseif est==3
        consat=2; t=350; p=8; tc=425.1; pc=37.96
    
    elseif est==4
        consat=2; t=510; p=25; tc=425.1; pc=37.96    
    end
    
    desc_region(t,tc,p,pc,met,ec,consat,r_prin)
endfunction

est=4; ec="B"; met=3
bat(est,ec,met)
