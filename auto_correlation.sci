clc;
clear;

// -------------------------
// Input
// -------------------------
N = input("Enter number of samples: ");

x = zeros(1,N);

disp("Enter samples:");
for i = 1:N
    x(i) = input("x(" + string(i-1) + ") = ");
end


// -------------------------
// Autocorrelation
// -------------------------
R = zeros(1,N);

for k = 0:N-1
    s = 0;
    for n = 1:N-k
        s = s + x(n) * x(n+k);
    end
    R(k+1) = s;
end


// -------------------------
// Find period (ignore lag 0)
// -------------------------
[maxVal, idx] = max(R(2:$));
period = idx;

disp("Autocorrelation:");
disp(R);

disp("Estimated Period = ");
disp(period);


// -------------------------
// Plot (DISCRETE)
// -------------------------
k = 0:N-1;

subplot(2,1,1);
plot2d3(k, x);
xtitle("Input Signal","n","x(n)");

subplot(2,1,2);
plot2d3(k, R);
xtitle("Autocorrelation","Lag k","Rxx(k)");
