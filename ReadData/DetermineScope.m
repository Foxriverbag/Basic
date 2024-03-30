clear,clc
% 根据ATL03数据确定经纬度范围


% load('WREF3_ATL03_20190821083817_08290402_006_02_gt3l_alongtrack.mat')
% load('WREF1_ATL03_20190821083817_08290402_006_02_gt1l_alongtrack.mat')
% load('TALL1_ATL03_20200930110252_00960902_003_01_gt1l_alongtrack.mat')
% load('Spain5_ATL03_20190719021857_03210402_006_02_gt3l_alongtrack_cut.mat')
% load('Spain4_ATL03_20190719021857_03210402_006_02_gt2l_alongtrack_cut.mat')
% load('Spain1_ATL03_20190618155854_12430306_002_01.mat')
% load('GRSM3_ATL03_20191110021732_06750502_003_01_gt1r_alongtrack.mat')
% load('GRSM2_ATL03_20190506232207_05910306_003_01_gt1l_alongtrack.mat')
% load('GRSM1_ATL03_20190506232207_05910306_003_01_gt2l_alongtrack_cut.mat')
% load('ABBY1_ATL03_20200720164127_03870802_003_01_gt1l_alongtrack.mat')
% load('GRSM4_ATL03_20201101212050_05910906_003_01_gt2l_alongtrack_Part1.mat')
% load('GRSM4_ATL03_20201101212050_05910906_003_01_gt2l_alongtrack_Part2.mat')
% load('ATL03_20201101212050_05910906_003_01_gt2l_alongtrack.mat')


lat_low=min(utm_zuob(:,1));
lat_high=max(utm_zuob(:,1));
lon_low=min(utm_zuob(:,2));
lon_high=max(utm_zuob(:,2));

RAScope=[lat_low,lat_high,lon_low,lon_high];

% save('RAScope1');
% save('RAScope_cut');
% save('RAScope3');
% save('RAScope4');
% save('RAScope5');
% save('RAScope6');


% save('WREF3_Scope')
% save('WREF1_Scope')
% save('TALL1_Scope')
% save('Spain5_Scope')
% save('Spain4_Scope')
% save('Spain1_Scope')
% save('GRSM3_Scope')
% save('GRSM2_Scope')
% save('GRSM1_Scope')
% save('GRSM4_Part1_Scope')
% save('GRSM4_Part2_Scope')
save('GRSM4_Scope');

