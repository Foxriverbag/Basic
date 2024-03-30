clear,clc;

% %由机载激光雷达DTM确定的经纬度范围
% lat_low=35.543175;
% lat_high=35.729672;
% lon_low=-83.569472;
% lon_high=-83.449367;

%由ATL03确定的经纬度范围
% load('RAScope1.mat')
% load('RAScope_cut.mat')
% load('RAScope3.mat')
% load('RAScope4.mat')
% load('RAScope5.mat')
% load('RAScope6.mat')


% load('ABBY1_Scope.mat')
% load('GRSM1_Scope.mat')
% load('GRSM2_Scope.mat')
% load('GRSM3_Scope.mat')
% load('Spain1_Scope.mat')
% load('Spain4_Scope.mat')
% load('Spain5_Scope.mat')
% load('TALL1_Scope.mat')
% load('WREF1_Scope.mat')
% load('WREF3_Scope.mat')
% load('GRSM4_Part1_Scope.mat')
load('GRSM4_Part2_Scope.mat')
% load('GRSM4_Scope.mat')


% lat_low=RAScope(1,1);
% lat_high=RAScope(1,2);
% lon_low=RAScope(1,3);
% lon_high=RAScope(1,4);


Files=dir('ATL08*.h5');


%% 100m数据
% % for ii=1:length(Files)
% %     
% %     file_idMabel= H5F.open(Files(ii).name, 'H5F_ACC_RDONLY', 'H5P_DEFAULT');
% %     file_info = h5info(Files(ii).name);
% %     
% %     for jj=1:3
% %         for kk=1:2
% %             strs='gt';
% %             if kk==1
% %                 lr='l';
% %             end
% %             if kk==2
% %                 lr='r';
% %             end
% %             
% %             strstr1=[strs,num2str(jj),lr,'/land_segments/terrain/h_te_best_fit'];
% %             strstr2=[strs,num2str(jj),lr,'/land_segments/latitude'];
% %             strstr3=[strs,num2str(jj),lr,'/land_segments/longitude'];
% %             
% %             try
% %                 h_te_best_fit_id = H5D.open(file_idMabel, strstr1);
% %                 latitude_id = H5D.open(file_idMabel, strstr2);
% %                 longitude_id = H5D.open(file_idMabel, strstr3);
% %                 
% %                 h_te_best_fit = H5D.read(h_te_best_fit_id);
% %                 latitude = H5D.read(latitude_id);
% %                 longitude = H5D.read(longitude_id);
% %                 
% %             catch ME
% %                 disp(['Error reading dataset: ', ME.message]);
% %                 continue;
% %             end
% %             
% %             
% %             Groundinformat=[latitude,longitude];
% %             rr=find( latitude<=lat_high & latitude>=lat_low & ...
% %                 longitude<=lon_high & longitude>=lon_low );
% %             
% %             if isempty(rr)~=1
% %                 strFile=strsplit(Files(ii).name,'.');
% %                 Strip_name=[strFile{1},'_',strs,num2str(jj),lr];
% %                 
% %                 TeEle=h_te_best_fit(rr,1);
% %                 Groundinformat=Groundinformat(rr,:);
% %                 zuob=[Groundinformat,TeEle];
% %                 Lat=zuob(:,1);Lon=zuob(:,2);
% %                 [x,y,~]=Latlon2utm(Lat,Lon); % 函数Latlon2utm
% %                 Along_track_distance=sqrt((x-x(1)).^2+(y-y(1)).^2);
% %                 utm_zuob=[zuob(:,1),zuob(:,2),x,y,Along_track_distance,zuob(:,3)];
% %                 
% %                 save(['Data\',Strip_name,'_alongtrack_100m', '.mat'],'utm_zuob');
% %             end
% %         end
% %     end
% % end


%% 20m数据
for ii=1:length(Files)
    
    file_idMabel= H5F.open(Files(ii).name, 'H5F_ACC_RDONLY', 'H5P_DEFAULT');
    file_info = h5info(Files(ii).name);
    
    InvalidRate=zeros(6,1);
    t=1;
    for jj=1:3
        for kk=1:2
            strs='gt';
            if kk==1
                lr='l';
            end
            if kk==2
                lr='r';
            end
            
            strstr1=[strs,num2str(jj),lr,'/land_segments/terrain/h_te_best_fit_20m'];
            strstr2=[strs,num2str(jj),lr,'/land_segments/latitude_20m'];
            strstr3=[strs,num2str(jj),lr,'/land_segments/longitude_20m'];
            
            try
                h_te_best_fit_20m_id = H5D.open(file_idMabel, strstr1);
                latitude_20m_id = H5D.open(file_idMabel, strstr2);
                longitude_20m_id = H5D.open(file_idMabel, strstr3);
                
                h_te_best_fit_20m = H5D.read(h_te_best_fit_20m_id);
                latitude_20m = H5D.read(latitude_20m_id);
                longitude_20m = H5D.read(longitude_20m_id);
                
            catch ME
                disp(['Error Message：', strs,num2str(jj),lr,'为空']);
                continue;
            end
            
            
            DataNum=numel(h_te_best_fit_20m);
            h_te_best_fit_20m = reshape(h_te_best_fit_20m, [DataNum,1]);
            latitude_20m = reshape(latitude_20m, [DataNum,1]);
            longitude_20m = reshape(longitude_20m, [DataNum,1]);
            
            Groundinformat=[latitude_20m,longitude_20m];
            rr=find( latitude_20m<=lat_high & latitude_20m>=lat_low & ...
                longitude_20m<=lon_high & longitude_20m>=lon_low );
                        
            if isempty(rr)~=1
                strFile=strsplit(Files(ii).name,'.');
                Strip_name=[strFile{1},'_',strs,num2str(jj),lr];
                
                TeEle=h_te_best_fit_20m(rr,:);
                Groundinformat=Groundinformat(rr,:);
                zuob=[Groundinformat,TeEle];
                Lat=zuob(:,1);Lon=zuob(:,2);
                [x,y,~]=Latlon2utm(Lat,Lon); % 函数Latlon2utm
                Along_track_distance=sqrt((x-x(1)).^2+(y-y(1)).^2);
                utm_zuob=[zuob(:,1),zuob(:,2),x,y,Along_track_distance,TeEle];
                
                utm_zuob(utm_zuob(:, 6) ==max(utm_zuob(:, 6)), :) = [];
                figure('Name',Strip_name)
                plot(utm_zuob(:,5),utm_zuob(:,6),'k.','MarkerSize', 3);
                xlabel('Along-track distance (m)');
                ylabel('Elevation (m)');
                
                InvalidRate=1-length(utm_zuob)/(max(rr)-min(rr)+1);
                disp([strs,num2str(jj),lr,'的无效率为：',InvalidRate]);
                
                save(['ATL08Data\',Strip_name,'_alongtrack_20m', '.mat'],'utm_zuob');
            end
        end
    end
end

