// Circular Convolution using Scilab

clc;
clear;
close;

// Get input sequences
x = input("Enter the first sequence x(n): ");
h = input("Enter the second sequence h(n): ");

// Lengths
N = max(length(x), length(h));

// Zero padding
x = [x zeros(1, N-length(x))];
h = [h zeros(1, N-length(h))];

// Circular Convolution
y = zeros(1, N);

for n = 1:N
    for k = 1:N
        index = modulo(n-k, N);
        if index == 0 then
            index = N;
        end
        y(n) = y(n) + x(k) * h(index);
    end
end

// Index
n = 0:N-1;

// Plot
figure;

subplot(3,1,1);
plot2d3(n, x);
title("Input Sequence x(n)");
xlabel("n");
ylabel("Amplitude");

subplot(3,1,2);
plot2d3(n, h);
title("Input Sequence h(n)");
xlabel("n");
ylabel("Amplitude");

subplot(3,1,3);
plot2d3(n, y);
title("Circular Convolution Output y(n)");
xlabel("n");
ylabel("Amplitude");

