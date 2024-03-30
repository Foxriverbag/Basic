clear,clc;
% 批量可视化ATL03数据
% Author: WuYang
% Created_Time: 2024-03-25 19:58
% LastEdit_Time: 2024-03-25 19:59


FileList=dir('*ATL03*');
for i=1:length(FileList)
    
    FileName=FileList(i).name;
    load(FileName);
    
    figure('Name',FileName)
    plot(utm_zuob(:,5),utm_zuob(:,6),'k.','MarkerSize', 3);
    xlabel('Along-track distance (m)');
    ylabel('Elevation (m)');
    
end
