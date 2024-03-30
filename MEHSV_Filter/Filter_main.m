clc;
tic
length=2;  %% 层长度
Distanceblock=30; %%窗口大小
UN=sortrows(zuob,1);%%zuob：坐标系转换后的光子点云，第一列沿轨距离，第二列高程
INt=fix((UN(end,1)-UN(1,1))/Distanceblock);
INt=INt(1);

%% 移动窗口
TRRAIN1=[];
for ij=1:INt %%余项未管
      DistanceXushu=find(UN(1,1)+Distanceblock*(ij-1)<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij));
      datacorrection=UN(DistanceXushu,:);
      trrainsingal=findsignal(datacorrection,length);
      TRRAIN1=[TRRAIN1;trrainsingal];
end
TRRAIN2=[];
for ij=1:INt %%余项未管
      DistanceXushu1=find(UN(1,1)+Distanceblock*(ij-1)+3<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+3);
      datacorrection1=UN(DistanceXushu1,:);
      trrainsingal1=findsignal(datacorrection1,length);
      TRRAIN2=[TRRAIN2;trrainsingal1];
end
TRRAIN3=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+6<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+6);
      datacorrection2=UN(DistanceXushu2,:);
      trrainsingal2=findsignal(datacorrection2,length);
      TRRAIN3=[TRRAIN3;trrainsingal2];
end
TRRAIN4=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+9<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+9);
      datacorrection3=UN(DistanceXushu2,:);
      trrainsingal3=findsignal(datacorrection3,length);
      TRRAIN4=[TRRAIN4;trrainsingal3];
end
TRRAIN5=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+12<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+12);
      datacorrection4=UN(DistanceXushu2,:);
      trrainsingal4=findsignal(datacorrection4,length);
      TRRAIN5=[TRRAIN5;trrainsingal4];
end
TRRAIN6=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+15<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+15);
      datacorrection5=UN(DistanceXushu2,:);
      trrainsingal5=findsignal(datacorrection5,length);
      TRRAIN6=[TRRAIN6;trrainsingal5];
end
TRRAIN7=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+18<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+18);
      datacorrection6=UN(DistanceXushu2,:);
      trrainsingal6=findsignal(datacorrection6,length);
      TRRAIN7=[TRRAIN7;trrainsingal6];
end
TRRAIN8=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+21<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+21);
      datacorrection7=UN(DistanceXushu2,:);
      trrainsingal7=findsignal(datacorrection7,length);
      TRRAIN8=[TRRAIN8;trrainsingal7];
end
TRRAIN9=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+24<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+24);
      datacorrection8=UN(DistanceXushu2,:);
      trrainsingal8=findsignal(datacorrection8,length);
      TRRAIN9=[TRRAIN9;trrainsingal8];
end
TRRAIN10=[];
for ij=1:INt %%余项未管
      DistanceXushu2=find(UN(1,1)+Distanceblock*(ij-1)+27<=UN(:,1) & UN(:,1)<UN(1,1)+Distanceblock*(ij)+27);
      datacorrection9=UN(DistanceXushu2,:);
      trrainsingal9=findsignal(datacorrection9,length);
      TRRAIN10=[TRRAIN10;trrainsingal9];
end
signals0=union(TRRAIN1,TRRAIN2,'rows');signals1=union(signals0,TRRAIN3,'rows');signals2=union(signals1,TRRAIN4,'rows');
signals3=union(signals2,TRRAIN5,'rows');signals4=union(signals3,TRRAIN6,'rows');signals5=union(signals4,TRRAIN7,'rows');
signals6=union(signals5,TRRAIN8,'rows');signals7=union(signals6,TRRAIN9,'rows');signal=union(signals7,TRRAIN10,'rows');
toc


