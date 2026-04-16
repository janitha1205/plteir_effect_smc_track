function [Q_net,Qh,Pin,COP,Tc]=forwdpe(I,Tc,Th,dt)
  alpha=0.05;
  R=2.4;
  K=0.5;
  cp=3.0;
  Q_p=alpha*I*Tc;
  Q_j=0.5*(I^2)*R;
  Q_c=K*(Th-Tc);
  Q_net=Q_p-Q_j-Q_c;
  Pin=(alpha*I*(Th-Tc))+((I^2)*R);
  Qh=Q_net+Pin;
  dTc=(-Q_net/cp)*dt;
  Tc+=dTc;
  COP=0;
  if Pin>0
    COP=Q_net/Pin;
  endif


endfunction
