function m=curtail(m,t)
%CURTAIL Resample logged timeseries, including nested measurement buses.
names=fieldnames(m);
for k=1:numel(names)
    x=m.(names{k});
    if isstruct(x)
        m.(names{k})=curtail(x,t);
    else
        if x.IsTimeFirst
            data=reshape(x.Data,numel(x.Time),[]);
        else
            data=reshape(x.Data,[],numel(x.Time)).';
        end
        m.(names{k})=interp1(round(x.Time,10),data,round(t,10),'previous','extrap');
    end
end
end
