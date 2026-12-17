function p=update_pIBR(p)
if p.type=="gfm" && p.gfm_type=="vsg"
    p.FPdroop=p.S_b/(p.w_b^2*p.Dp);
    p.wc=p.Dp/p.J;
end
p.kfp=p.FPdroop*p.w_b/p.S_b;
p.kvq=p.VQdroop*p.V_m/p.S_b;
p.Kpi.i=p.RLC([2,1])/p.tau;
p.pmu=update_pmu(p); 
end
