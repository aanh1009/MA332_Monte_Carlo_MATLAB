function [T,S,m] = grid_rules(cfg,d)
% Apply the 1D weights along every axis of the full tensor grid.
m = round(cfg.N^(1/d));
assert(m^d == cfg.N && m >= 3 && mod(m,2)==1, ...
    'Use an odd number of nodes per axis with m^d = N.');
h = 1/(m-1);
x = linspace(0,1,m)';

% Trapezoid weights h/2 * [1 2 2 ... 2 1]
t = 2*ones(m,1);
t([1 end]) = 1;
t = (h/2)*t;

% Simpson weights h/3 * [1 4 2 4 ... 2 4 1]
s = ones(m,1);
s(2:2:m-1) = 4;
s(3:2:m-2) = 2;
s = (h/3)*s;

% Base-m digits give the node indices of all m^d points.
% For example, with m=3 and d=2, the first axis cycles 1,2,3
% while the second axis repeats each of 1,2,3 three times.
index = (0:cfg.N-1)';
X = zeros(cfg.N,d);
wt = ones(cfg.N,1);
ws = ones(cfg.N,1);
for axis = 1:d
    k = mod(index,m)+1;
    X(:,axis) = x(k);
    wt = wt .* t(k);
    ws = ws .* s(k);
    index = floor(index/m);
end
values = cfg.f(X);
T = wt' * values;
S = ws' * values;

% Independent checks using exact 1D quadrature errors for this quartic.
assert(abs(T - (1 + 5*h^2/6 - h^4/12)^d) < 1e-10);
assert(abs(S - (1 + h^4/3)^d) < 1e-10);
end
