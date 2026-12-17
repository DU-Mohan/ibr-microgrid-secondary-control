function y = traj(t, parm, A, dc, n)
%TRAJ Generate sine or step trajectories with the requested peak deviation.
% Sines share a fixed frequency grid, scaled by parm.w/(50*2*pi).
% parm.N selects up to 60 tones from that grid; phases use the caller's rng.

switch parm.type
    case 'sin'
        t = reshape(t, 1, []);
        % Reference frequencies in Hz when parm.w=50*2*pi.
        f = [.2,.3,.4,.5,.6,.7,.8,.9,1,1.2, ...
             1.4,1.6,1.8,2,2.3,2.6,3,3.4,3.8,4.2, ...
             4.6,5,5.5,6,6.5,7,7.5,8,8.5,9, ...
             9.5,10,11,12,13,14,15,16,17,18, ...
             19,20,21,22,23,24,25,26,27,28, ...
             29,30,32,34,36,38,40,43,46,50];
        validateattributes(parm.N,{'numeric'},{'scalar','integer','>=',1,'<=',numel(f)});
        f = f(round(linspace(1,numel(f),parm.N)));
        w = f(:)/50*parm.w;
        coeff = 20 + 10*rand(parm.N, n); % Comparable tone magnitudes: 20 to 30.
        phi   = 2*pi * rand(parm.N, n);

        y = zeros(length(t), n);
        for i = 1:n
            y(:,i) = sin(w.*t + phi(:,i)).' * coeff(:,i);
        end

    case 'step'
        t = reshape(t, [], 1);
        t_new = (t(1):parm.dt:t(end)).';
        y_new = rand(length(t_new), n) - 0.5;
        y = interp1(t_new, y_new, t, 'previous');

    otherwise
        error('Unrecognized trajectory type.');
end

% Scale each trajectory so that its maximum is 1
ymax = max(abs(y), [], 1);
ymax(ymax == 0) = 1;
y = y ./ ymax;

% Add the DC offset and apply the amplitude
y = y.* A + dc ;

end
