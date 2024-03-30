close all


% % 裁剪
% low=27000;
% up=40000;
% utm_zuob=utm_zuob(utm_zuob(:,5)>low&utm_zuob(:,5)<up,:);
% x=utm_zuob(:,3);
% y=utm_zuob(:,4);
% Along_track_distance=sqrt((x-x(1)).^2+(y-y(1)).^2);
% utm_zuob(:,5)=Along_track_distance;



figure
plot(utm_zuob(:,5),utm_zuob(:,6),'k.','MarkerSize', 3);
xlabel('Along-track distance (m)');
ylabel('Elevation (m)');
% axis([0,5000,50,300])
% axis([6500,12000,-100,450])



%% DTM范围
% 按顺时针输入各角点的经纬度

% % HARV
% lat = [42.576,42.575,42.56,42.56,42.427,42.427,42.373,42.375]; 
% lon = [-72.286,-72.141,-72.141,-72.105,-72.105,-72.141,-72.142,-72.287]; 

% DELA
lat = [32.604,32.604,32.498,32.498];
lon = [-87.897,-87.747,-87.747,-87.897]; 

% 绘制八边形
% figure
% geoplot(utm_zuob(:,1),utm_zuob(:,2),'r.','MarkerSize', 1)
% hold on
% geoplot([lat, lat(1)], [lon, lon(1)], 'b-'); 

% 设置地图底图
% geobasemap('topographic')

% 设置地图标签格式
% geotickformat -dd


