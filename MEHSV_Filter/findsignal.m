function singal=findsignal(datacorrection,length)

PAIxu=sortrows(datacorrection,2);
aMthod=length;
limtmax=ceil((PAIxu(end,2)-PAIxu(1,2))/aMthod);
STatics=zeros(limtmax,1);
PAIxu1=datacorrection;
A0=PAIxu(1,2);
jjj=1;
while A0<PAIxu(end,2)
    iiiii=find(PAIxu1(:,2)>=A0 & PAIxu1(:,2)<A0+aMthod);
    iiiii1=size(iiiii);num=iiiii1(1);
    A0=A0+aMthod;
    STatics(jjj,1)=num;
    jjj=jjj+1;
end

if size(STatics, 1) < 7
    STatics(end+1:6, 1) = 0;
end

ST=find(STatics>0);
SST=STatics(ST,:);NS=zeros(limtmax,1);
for ii=1:size(STatics,1)
    if ii==1
        N_STatics=STatics(1:4);
        ih=find(N_STatics>mode(SST));
        N_STatics=N_STatics(ih,:);
        dealt_N=abs(N_STatics-STatics(ii));
        ig=find(dealt_N>STatics(ii));
        N_STatics(ig)=0;
        N_STatics1=unique(N_STatics);%N_STatics;%unique(N_STatics);
        N_STatics=N_STatics1;
        L=(sum(N_STatics))/(7-size(N_STatics,1));
        NS(ii,1)=L;
    end
    if ii==2
        N_STatics=STatics(1:5);
        ih=find(N_STatics>mode(SST));
        N_STatics=N_STatics(ih,:);
        dealt_N=abs(N_STatics-STatics(ii));
        ig=find(dealt_N>STatics(ii));
        N_STatics(ig)=0;
        N_STatics1=unique(N_STatics);%N_STatics;%unique(N_STatics);
        N_STatics=N_STatics1;
        L=(sum(N_STatics))/(7-size(N_STatics,1));
        NS(ii,1)=L;
    end
    if ii==3
        N_STatics=STatics(1:6);
        ih=find(N_STatics>mode(SST));
        N_STatics=N_STatics(ih,:);
        dealt_N=abs(N_STatics-STatics(ii));
        ig=find(dealt_N>STatics(ii));
        N_STatics(ig)=0;
        N_STatics1=unique(N_STatics);%N_STatics;%unique(N_STatics);
        N_STatics=N_STatics1;
        L=(sum(N_STatics))/(7-size(N_STatics,1));
        NS(ii,1)=L;
    end
    if ii==size(STatics,1)-2
        N_STatics=STatics(end-5:end);
        ih=find(N_STatics>mode(SST));
        N_STatics=N_STatics(ih,:);
        dealt_N=abs(N_STatics-STatics(ii));
        ig=find(dealt_N>STatics(ii));
        N_STatics(ig)=0;
        N_STatics1=unique(N_STatics);%N_STatics;%unique(N_STatics);
        N_STatics=N_STatics1;
        L=(sum(N_STatics))/(7-size(N_STatics,1));
        NS(ii,1)=L;
    end
    if ii==size(STatics,1)-1
        N_STatics=STatics(end-4:end);
        ih=find(N_STatics>mode(SST));
        N_STatics=N_STatics(ih,:);
        dealt_N=abs(N_STatics-STatics(ii));
        ig=find(dealt_N>STatics(ii));
        N_STatics(ig)=0;
        N_STatics1=unique(N_STatics);%N_STatics;%unique(N_STatics);
        N_STatics=N_STatics1;
        L=(sum(N_STatics))/(7-size(N_STatics,1));
        NS(ii,1)=L;
    end
    if ii==size(STatics,1)
        N_STatics=STatics(end-3:end);
        ih=find(N_STatics>mode(SST));
        N_STatics=N_STatics(ih,:);
        dealt_N=abs(N_STatics-STatics(ii));
        ig=find(dealt_N>STatics(ii));
        N_STatics(ig)=0;
        N_STatics1=unique(N_STatics);%N_STatics;%unique(N_STatics);
        N_STatics=N_STatics1;
        L=(sum(N_STatics))/(7-size(N_STatics,1));
        NS(ii,1)=L;
    end
    if ii>=4 && ii<=size(STatics,1)-3
        N_STatics=[STatics(ii-3:ii);STatics(ii+1:ii+3)];
        ih=find(N_STatics>mode(SST));
        N_STatics=N_STatics(ih,:);
        dealt_N=abs(N_STatics-STatics(ii));
        ig=find(dealt_N>STatics(ii));
        N_STatics(ig)=0;
        N_STatics1=unique(N_STatics);%N_STatics;%unique(N_STatics);%
        N_STatics=N_STatics1;
        L=(sum(N_STatics))/(7-size(N_STatics,1));
        NS(ii,1)=L;
    end
end
NS=[0;0;0;0;0;0;NS;0;0;0;0;0;0;0;0];
[~,positionMAX]=max(NS);
a=positionMAX-floor(55/aMthod);     % 注意这个地方可以自己设置值,原来为55
b=positionMAX+floor(55/aMthod);
if a<1
    SSD=[NS(1:a);zeros(size(NS,1)-a,1)];
end
if b>size(NS,1)
    SSD=[NS(b:end);zeros(b-1,1)];
end
if a>=1 && b<=size(NS,1)
    SSD=[NS(1:a);zeros(b-a-1,1);NS(b:end)];
end
posionnoisenumber=max(SSD);
ige=find(NS<=posionnoisenumber);
NS(ige,1)=0;

%%
peak_NS=findpeaks(NS);
v=peak_NS-posionnoisenumber;
vi=find(v<=1);vi1=find(v>1);
if size(vi,1)~=0
    if size(vi1,1)>1
        idd=find(NS>max(peak_NS(vi)));
        io=max(idd);
        while 1==1
            QQ=[NS(io+1);NS(io+2);NS(io+3);NS(io+4);NS(io+5)];
            t1=find(QQ==0);
            if size(t1,1)>=4
                break;
            else
                io=io+1;
            end
        end
        ip=min(idd);
        while 1==1
            QQ=[NS(ip-1);NS(ip-2);NS(ip-3);NS(ip-4);NS(ip-5)];
            t1=find(QQ==0);
            if size(t1,1)>=4
                break;
            else
                ip=ip-1;
            end
        end
        noisepeak21=findpeaks(NS(1:ip-1,1));noisepeak22=findpeaks(NS(io+1:end,1));
        if size(noisepeak21,1)==0
            noisefind1=0;
        else
            noisefind1=max(noisepeak21);
        end
        if size(noisepeak22,1)==0
            noisefind2=0;
        else
            noisefind2=max(noisepeak22);
        end
        igr=find(NS<=max([noisefind1,noisefind2]));
        NS(igr,1)=0;
    else
        idd=find(NS==max(NS));
        io=max(idd);
        while 1==1
            QQ=[NS(io+1);NS(io+2);NS(io+3);NS(io+4);NS(io+5)];
            t1=find(QQ==0);
            if size(t1,1)>=4
                break;
            else
                io=io+1;
            end
        end
        ip=min(idd);
        while 1==1
            QQ=[NS(ip-1);NS(ip-2);NS(ip-3);NS(ip-4);NS(ip-5)];
            t1=find(QQ==0);
            if size(t1,1)>=4
                break;
            else
                ip=ip-1;
            end
        end
        noisepeak21=findpeaks(NS(1:ip-1,1));noisepeak22=findpeaks(NS(io+1:end,1));
        if size(noisepeak21,1)==0
            noisefind1=0;
        else
            noisefind1=max(noisepeak21);
        end
        if size(noisepeak22,1)==0
            noisefind2=0;
        else
            noisefind2=max(noisepeak22);
        end
        igr=find(NS<=max([noisefind1,noisefind2]));
        NS(igr,1)=0;
    end
end
%%
didian=PAIxu(1,2);
Rough_signal=[];
for iii=1:size(NS,1)
    if NS(iii,1)~=0
        low=didian+length*((iii)-2-1-3-1);
        high=didian+length*((iii)-2-1-3);
        sr=find(datacorrection(:,2)>=low & datacorrection(:,2)<=high);
        ss=datacorrection(sr,:);
        Rough_signal=[Rough_signal;ss];
    end
end
singal=Rough_signal;

end