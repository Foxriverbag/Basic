clear,clc;

folderList=dir('RawData\*');
cd('RawData');
for i=1:length(folderList)
    
    folderName = folderList(i).name;
    
    % 跳过处理 '.' 和 '..'这两个特殊的文件夹，'.' 表示当前目录，'..'表示上一级目录
    if strcmp(folderName, '.') || strcmp(folderName, '..')
        continue;
    end
        
    cd(folderName);    
    h5File=dir('processed*.h5');
    if ~isempty(h5File)
        oldFileName =h5File.name;
        newFileName = strrep(oldFileName, 'processed_', ''); % 使用strrep函数删除'processed_'字符串
        
        % 使用movefile函数重命名文件
        movefile(oldFileName, newFileName);
        disp(['数据已重命名为：', newFileName]);
    else
        disp(['文件夹 ', folderName, ' 中未找到 processed*.h5 文件']);
    end
    cd('..');
end
cd('..');







%% 旧版
% Files=dir('processed*.h5');
%
% FileNum=length(Files);
% if FileNum==0
%     disp('Message：文件已全部重命名！');
% end
%
% for i=1:FileNum
%     oldFileName =Files(i).name;
%
%     newFileName = strrep(oldFileName, 'processed_', ''); % 使用strrep函数删除'processed_'字符串
%
%     % 使用movefile函数重命名文件
%     movefile(oldFileName, newFileName);
%     disp(['文件已重命名为：', newFileName]);
% end



