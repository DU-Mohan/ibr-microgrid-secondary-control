function [m,next] = pmu_measurement(vi,state,cfg)
%#codegen
Ts=cfg(1);kp=cfg(2);ki=cfg(3);w0=cfg(4);
v=vi(1:3);i=vi(4:6);
va=(2*v(1)-v(2)-v(3))/3;vb=(v(2)-v(3))/sqrt(3);
ia=(2*i(1)-i(2)-i(3))/3;ib=(i(2)-i(3))/sqrt(3);
V=hypot(va,vb);
valid=V>=cfg(5);
if state(4)==0
    theta=atan2(vb,va);integral=0;w=w0;
    initialized=double(valid);
else
    theta=mod(state(1)+Ts*state(3)+pi,2*pi)-pi;
    integral=state(2);w=state(3);initialized=1;
    if valid
        % Normalized q voltage: bounded phase detector, independent of V.
        e=(-va*sin(theta)+vb*cos(theta))/V;
        trial=integral+Ts*ki*e;
        proposed=w0+trial+kp*e;
        % Conditional integration prevents windup during large disturbances.
        if (proposed<=cfg(7) && proposed>=cfg(6)) || ...
                (proposed>cfg(7) && e<0) || (proposed<cfg(6) && e>0)
            integral=trial;
        end
        w=min(max(w0+integral+kp*e,cfg(6)),cfg(7));
    end
end
advance=cfg(8)*w/w0;c=cos(advance);s=sin(advance);
vaNew=c*va-s*vb;vbNew=s*va+c*vb;
iaNew=c*ia-s*ib;ibNew=s*ia+c*ib;
thetaNow=theta+advance;
id=iaNew*cos(thetaNow)+ibNew*sin(thetaNow);
iq=-iaNew*sin(thetaNow)+ibNew*cos(thetaNow);
p=1.5*(va*ia+vb*ib)+3*mean(v)*mean(i);
q=1.5*(vb*ia-va*ib);
wt=mod(thetaNow+pi/2,2*pi);
vNow=[vaNew;-.5*vaNew+sqrt(3)/2*vbNew;-.5*vaNew-sqrt(3)/2*vbNew]+mean(v);
iNow=[iaNew;-.5*iaNew+sqrt(3)/2*ibNew;-.5*iaNew-sqrt(3)/2*ibNew]+mean(i);
if numel(cfg)>=9 && cfg(9)~=0
    % The identification waveforms never depend on PLL state or output.
    vNow=v;iNow=i;
end
m=[p;w;q;V;wt;id;iq;vNow;iNow];
next=[theta;integral;w;initialized];
end
