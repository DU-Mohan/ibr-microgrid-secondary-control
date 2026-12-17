function pmu=update_pmu(pIBR)
pmu=pIBR.pmu; Ts=pIBR.Ts;
bandwidth=1/pmu.Ts;
[b,a]=butter(4,2*bandwidth*Ts);
impulse=zeros(ceil(max(.1,20/bandwidth)/Ts),1);impulse(1)=1;
pmu.bn=b/norm(filter(b,a,impulse));pmu.an=a;
stride=round(pmu.Ts/Ts);L=20*stride;
pmu.acq.Ts=Ts;pmu.acq.fc=.4/pmu.Ts;
pmu.acq.b=fir1(2*L,.8/stride,kaiser(2*L+1,8.6));pmu.acq.a=1;
pmu.acq.delay=L*Ts;
omega=pIBR.w_b*Ts;
response=freqz(pmu.acq.b,pmu.acq.a,[omega,omega]);
pmu.acq.phaseLead=-angle(response(1));
pmu.seed=ceil(1e4*rand);
end
