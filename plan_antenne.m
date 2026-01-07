 % Constants
lambda = 3 * 10^8 / (3.6 * 10^9);
k = 2 * pi / lambda;
dx = 0.064441;
dy = 0.0055589;
M=4;
N=5;
matrix = [6 9 4 1 2;
          9 4 8 9 7;
          7 11 6 1 7;
          6 1 4 1 3;
          4 10 5 2 8];
% Theta and Phi arrays
[theta, phi] = meshgrid(linspace(-pi/2, pi/2, 400), linspace(-pi, pi, 400));

% Compute the array factor
AF = zeros(size(theta));
% Compute the array factor
for m = 1:M
    inner_sum = 0;
    for n = 1:N
        inner_sum = inner_sum + matrix(m, n) * exp(1i * k * n * dy * sin(theta) * sin(phi));
    end
    AF = AF + 0.06 * exp(1i * k * m * dx * sin(theta) * cos(phi)) * inner_sum;
end




% Normalize the amplitude of the array factor by its value at (0,0)
max_AF = M * N;  % Maximum value at (theta=0, phi=0)
AF_normalized = abs(AF) / max_AF;

% Plot
figure;
surf(theta*180/pi, phi*180/pi, AF_normalized);
title('Normalized Amplitude of Array Factor');
xlabel('\theta (degrees)');
ylabel('\phi (degrees)');
zlabel('Normalized AF Amplitude');
colorbar;
shading interp;  % Smooth the color
axis tight;