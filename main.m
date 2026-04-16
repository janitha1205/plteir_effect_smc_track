#dT=(Vin-I*r)/alpha



dt=0.001;
I=0;
di=0.001;



ddt=[];
Idd=[];
Tc=37.2+273.15;
Th=37.2+273.15;
err=0.0;
errl=0.0;
Tset=273.15;
i=0;
erri1=0;
erri2=0;
while(I<30)
  kp=0.093;
  kd=0.1;
  ki=2.4;
  err=Tset-Tc;

  errd=(err-errl)/dt;
  mag=abs(errd+kp*err);
  if (errd+kp*err)>0
    erri1+=err;
    i=i-kd*mag-erri1*ki;
    erri2=0;
  else
    erri2+=err;
    i=i+kd*mag+erri2*ki;
    erri1=0;
  endif
  errl=err;
  if i>10
    i=10;
  endif
  if i<-10
    i=-10;
  endif

  [Qc,Qh,Pin,COP,Tc]=forwdpe(i,Tc,Th,dt);


  ddt=[ddt,Tc];
  Idd=[Idd,I];
  I+=di;
endwhile
plot(Idd,ddt)







