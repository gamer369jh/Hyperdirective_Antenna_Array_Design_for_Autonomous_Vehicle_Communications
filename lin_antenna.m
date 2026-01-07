% Define the value of N
N=100; % You can change this value as needed

% Define a range of theta values from -90 to 90 degrees
theta_degrees = linspace(-90, 90, 1000); % You can adjust the number of points as needed

% Convert theta to radians
theta_radians = deg2rad(theta_degrees);

% Calculate the function
function_result = 30*abs((1 ./ N) * (sin((N*pi/2) * sin(theta_radians)) ./ (sin(sin(theta_radians) * pi/2))));

% Plot the function
figure;
plot(theta_degrees, function_result);
xlabel('Theta (degrees)');
ylabel('Network Factor in dB');
title(['Plot of Network Factor']);
grid on;

% Optionally, you can save the plot as an image file
% saveas(gcf, 'function_plot.png'); % Uncomment this line to save the plot

% Display the plot
