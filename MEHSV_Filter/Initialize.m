clc;
% 对导入的utm_zuob数据进行初始化，导出zuob和Groundinformat，并绘制实验区图

zuob=utm_zuob(:,[5,6]);
Groundinformat=utm_zuob(:,[1,2]);

figure(1)
plot(zuob(:, 1), zuob(:, 2), 'k.', 'MarkerSize', 3); % 红色为噪声
xlabel('Along-track distance (m)');
ylabel('Elevation (m)');
