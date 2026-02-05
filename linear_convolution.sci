clc;
clear;
close;

// Get input sequences
x = input("Enter the first sequence x(n): ");
h = input("Enter the second sequence h(n): ");

// Lengths
Lx = length(x);
Lh = length(h);

// Linear Convolution
y = convol(x, h);

// Index
n1 = 0:Lx-1;
n2 = 0:Lh-1;
n3 = 0:length(y)-1;

// Plot
figure;

subplot(3,1,1);
plot2d3(n1, x);
title("Input Sequence x(n)");
xlabel("n");
ylabel("Amplitude");

subplot(3,1,2);
plot2d3(n2, h);
title("Input Sequence h(n)");
xlabel("n");
ylabel("Amplitude");

subplot(3,1,3);
plot2d3(n3, y);
title("Linear Convolution Output y(n)");
xlabel("n");
ylabel("Amplitude");
