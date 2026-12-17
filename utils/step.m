function y = step(t, T, dy)

y=zeros(size(t)); 
ind=get_ind(t,[T, inf]); 
y(ind)=dy; 

end

