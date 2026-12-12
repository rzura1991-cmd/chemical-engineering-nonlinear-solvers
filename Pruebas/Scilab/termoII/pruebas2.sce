//t=333.15
t=300; p=1.01325
vpa=cpre(1); vpb=cpre(2); vpc=cpre(3); vpd=cpre(4); tc=cpre(5); pc=cpre(6);

cpre=[-8.53706,1.96214,-7.6918, 2.945,51.68,536.78]

fun=-log(p/pc)+(tc/t).*(vpa*(1-t/tc)+vpb*(1-t/tc).^1.5+vpc*(1-t/tc).^2.5+vpd*(1-t/tc).^5)

disp(fun)
