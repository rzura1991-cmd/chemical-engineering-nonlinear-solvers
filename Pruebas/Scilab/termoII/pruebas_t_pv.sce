
pathDir="C:\\Users\RAZZ\\Desktop\\tesis\\version12\\Scilab\\termoII\\Equilibrio_Fases_Multi\\"
dir1=pathDir+"tsat_cal\fpres_vap.sci"; exec(dir1,-1)

//1-propanol
p=101.325; Tsis=60+273.15
ed=2; eco="C"; bec=list(ed,eco)
cpre=[-8.53706,1.96214,-7.6918, 2.945,536.78,51.68]; //Tmin = -, Tmax = 536.78 //Wagner mod

//1-propanol
p=101.325; Tsis=61+273.15
ed=2; eco="B"; bec=list(ed,eco)
cpre3=[4.18199,1295.43,238.39,-741.05,2.70504,43373,80,532.79]  
cpre=[-8.53706,1.96214,-7.6918, 2.945,536.78,51.68]; //Tmin = -, Tmax = 536.78 //Wagner mod

catg1=list(p,Tsis,bec,cpre,pathDir)
t=t_pv(p,catg1)

disp("Este es la temperatura")
disp(t)
