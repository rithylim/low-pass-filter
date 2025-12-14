R = 1e3;         % 1 kOhm
C = 1e-6;        % 1 uF
RC = R*C;
f = logspace(0, 5, 500);
omega = 2*pi*f;

H = 1 ./ (1 + 1j*omega*RC);

mag = abs(H);
phase = angle(H) * (180/pi);

% Cutoff frequency
fc = 1/(2*pi*RC);

figure('Position',[100 100 900 600]);  % enlarge figure window

% Magnitude plot
subplot(2,1,1);
semilogx(f, 20*log10(mag), 'LineWidth', 2); hold on;
yline(-3,'--r','LineWidth',1.5);                % –3 dB line
xline(fc,'--g',sprintf('f_c = %.2f Hz',fc),'LineWidth',1.5); % cutoff frequency
grid on;
xlabel('Frequency (Hz)', 'FontSize', 12);
ylabel('Magnitude (dB)', 'FontSize', 12);
title('RC Low-Pass Filter - Bode Magnitude Plot', 'FontSize', 14);
xlim([1 1e5]); ylim([-60 5]);

% Phase plot
subplot(2,1,2);
semilogx(f, phase, 'LineWidth', 2); hold on;
xline(fc,'--g','LineWidth',1.5);  % cutoff frequency
grid on;
xlabel('Frequency (Hz)', 'FontSize', 12);
ylabel('Phase (degrees)', 'FontSize', 12);
title('RC Low-Pass Filter - Phase Plot', 'FontSize', 14);
xlim([1 1e5]); ylim([-100 10]);
