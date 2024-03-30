% 绘制滤波的实验结果

figure(2)
plot(zuob(:,1),zuob(:,2),'k.','MarkerSize', 3);
hold on
plot(signal(:,1),signal(:,2),'r.','MarkerSize', 3);

xlabel('Along-track distance (m)', 'FontWeight', 'bold');
ylabel('Elevation (m)', 'FontWeight', 'bold');
legend('Noise Photons','Signal Photons','FontSize',10);
