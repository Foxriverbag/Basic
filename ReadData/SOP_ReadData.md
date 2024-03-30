1. 打开NEON下载DTM的边界，在Google Earth中打开并读取经纬度范围
2. 将经纬度范围保存到RA.xlsx中，然后输入到NASA的rectangle里
3. 选择需要的条带并给Project命名，使用空间裁剪后下载数据
4. 将下载好的数据解压到RawData中
5. 对裁剪后的数据进行Rename
6. 使用ATL03.m读取ATL03数据
7. 使用DetermineScope.m确定ATL03的经纬度范围
8. 在ATL08Read.m中导入ATL03的经纬度范围，根据所需的数据类型（20m/100m），将提取的ATL08数据保存到ATL08Data中

