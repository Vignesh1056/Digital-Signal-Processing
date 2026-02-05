clc; clear; clf();

// 1. Define two signals of DIFFERENT lengths
x = [1, 2, 3, 4, 5];
y = [0, 1, 2]; // Shorter signal

// 2. Perform Cross-Correlation using convolution
// We flip 'y' using y($:-1:1) to turn convolution into correlation
z = convol(x, y($:-1:1));

// 3. Display results
disp("Signal x:", x);
disp("Signal y:", y);
disp("Cross-correlation result:", z);

// 4. Plot
plot(z, 'o-');
title("Cross-Correlation via Convol");
xlabel("Lag index");
ylabel("Amplitude");
