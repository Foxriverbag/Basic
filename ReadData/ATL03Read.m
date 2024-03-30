clear,clc;
% 批量读取ATL03数据
% Author: WuYang
% Created_Time: 2024-03-25 19:58
% LastEdit_Time: 2024-03-25 19:59


%% Data
% 由机载激光雷达DTM确定的经纬度范围
% lat_low=38.958;
% lat_high=39.084;
% lon_low=-95.255;
% lon_high=-95.13;


SW=[32.867,-87.475];
NE=[32.987,-87.359];

lat_low=SW(1,1);
lat_high=NE(1,1);
lon_low=SW(1,2);
lon_high=NE(1,2);


% load('GRSM1_Scope.mat')



%% 新版
currentFolder = pwd;
SaveFolder = fullfile(currentFolder, 'ATL03Data');
folderList=dir('RawData\*');
cd('RawData');
for i=1:length(folderList)
    
    folderName = folderList(i).name;
    
    % 跳过处理 '.' 和 '..'这两个特殊的文件夹，'.' 表示当前目录，'..'表示上一级目录
    if strcmp(folderName, '.') || strcmp(folderName, '..')
        continue;
    end
    
    cd(folderName);
    addpath(currentFolder);
    h5File=dir('ATL03*.h5');
    
    if isempty(h5File)
        disp(['文件夹 ', folderName, ' 中未找到 ATL03*.h5 文件']);
    else
        
        file_idMabel= H5F.open(h5File.name, 'H5F_ACC_RDONLY', 'H5P_DEFAULT');
        file_info = h5info(h5File.name);
        
        for jj=1:3
            for kk=1:2
                strs='gt';
                if kk==1
                    lr='l';
                end
                if kk==2
                    lr='r';
                end
                strstr1=[strs,num2str(jj),lr,'/heights/h_ph'];
                strstr2=[strs,num2str(jj),lr,'/heights/lat_ph'];
                strstr3=[strs,num2str(jj),lr,'/heights/lon_ph'];
                
                
                try
                    h_ph_id = H5D.open(file_idMabel, strstr1);
                    lat_ph_id = H5D.open(file_idMabel, strstr2);
                    lon_ph_id = H5D.open(file_idMabel, strstr3);
                    
                    h_ph = H5D.read(h_ph_id);
                    lat_ph = H5D.read(lat_ph_id);
                    lon_ph = H5D.read(lon_ph_id);
                    
                catch ME
                    disp(['Error Message：', strs,num2str(jj),lr,'为空']);
                    continue;
                end
                
                
                Groundinformat=[lat_ph,lon_ph];
                rr=find( lat_ph<=lat_high & lat_ph>=lat_low & ...
                    lon_ph<=lon_high & lon_ph>=lon_low );
                
                if isempty(rr)~=1
                    strFile=strsplit(h5File.name,'.');
                    Strip_name=[strFile{1},'_',strs,num2str(jj),lr];
                    
                    PhEle=h_ph(rr,1);
                    Groundinformat=Groundinformat(rr,:);
                    zuob=[Groundinformat,PhEle];
                    Lat=zuob(:,1);Lon=zuob(:,2);
                    [x,y,~]=Latlon2utm(Lat,Lon); % 函数Latlon2utm
                    Along_track_distance=sqrt((x-x(1)).^2+(y-y(1)).^2);
                    utm_zuob=[zuob(:,1),zuob(:,2),x,y,Along_track_distance,zuob(:,3)];
                                       
                    save(fullfile(SaveFolder,[Strip_name, '_alongtrack', '.mat']), 'utm_zuob');
                end
            end
        end
    end
    cd('..');
end
cd('..');



%% 旧版
% Files=dir('ATL03*.h5');
% for ii=1:length(Files)
%
%     file_idMabel= H5F.open(Files(ii).name, 'H5F_ACC_RDONLY', 'H5P_DEFAULT');
%     file_info = h5info(Files(ii).name);
%
%     for jj=1:3
%         for kk=1:2
%             strs='gt';
%             if kk==1
%                 lr='l';
%             end
%             if kk==2
%                 lr='r';
%             end
%             strstr1=[strs,num2str(jj),lr,'/heights/h_ph'];
%             strstr2=[strs,num2str(jj),lr,'/heights/lat_ph'];
%             strstr3=[strs,num2str(jj),lr,'/heights/lon_ph'];
%
%
%             try
%                 h_ph_id = H5D.open(file_idMabel, strstr1);
%                 lat_ph_id = H5D.open(file_idMabel, strstr2);
%                 lon_ph_id = H5D.open(file_idMabel, strstr3);
%
%                 h_ph = H5D.read(h_ph_id);
%                 lat_ph = H5D.read(lat_ph_id);
%                 lon_ph = H5D.read(lon_ph_id);
%
%             catch ME
%                 disp(['Error Message：', strs,num2str(jj),lr,'为空']);
%                 continue;
%             end
%
%
%             Groundinformat=[lat_ph,lon_ph];
%             rr=find( lat_ph<=lat_high & lat_ph>=lat_low & ...
%                 lon_ph<=lon_high & lon_ph>=lon_low );
%
%             if isempty(rr)~=1
%                 strFile=strsplit(Files(ii).name,'.');
%                 Strip_name=[strFile{1},'_',strs,num2str(jj),lr];
%
%                 PhEle=h_ph(rr,1);
%                 Groundinformat=Groundinformat(rr,:);
%                 zuob=[Groundinformat,PhEle];
%                 Lat=zuob(:,1);Lon=zuob(:,2);
%                 [x,y,~]=Latlon2utm(Lat,Lon); % 函数Latlon2utm
%                 Along_track_distance=sqrt((x-x(1)).^2+(y-y(1)).^2);
%                 utm_zuob=[zuob(:,1),zuob(:,2),x,y,Along_track_distance,zuob(:,3)];
%
%                 figure('Name',Strip_name)
%                 plot(utm_zuob(:,5),utm_zuob(:,6),'k.','MarkerSize', 3);
%                 xlabel('Along-track distance (m)');
%                 ylabel('Elevation (m)');
%
%
%                 save(['ATL03Data\',Strip_name,'_alongtrack', '.mat'],'utm_zuob');
%             end
%         end
%     end
% end

