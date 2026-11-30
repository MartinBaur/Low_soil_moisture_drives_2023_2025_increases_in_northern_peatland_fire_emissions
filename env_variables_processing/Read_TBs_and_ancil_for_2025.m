%% MJB read SMAP v6 from Earthdata to extend data to 2025 for fire peat project
clear


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 

 cd('F:\MODIS\MCD_peat\processed')
% load('SMAP_col_9km_safe_array.mat')
% load('SMAP_row_9km_safe_array.mat')
% load('Burn_date_safe_array.mat')

load('SMAP_col_9km_safe_array_25.mat')
load('SMAP_row_9km_safe_array_25.mat')
load('Burn_date_safe_array_25.mat')

%%%%%%%%%%%%%%%% define the actual pixels we need %%%%%%%%%%%%%%%%%%%%%%%%
SMAP_rowcol_unique =  [SMAP_row_9km_safe_array, SMAP_col_9km_safe_array] ; 
SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 
size(SMAP_rowcol_unique,1)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


datetime_test = datetime('01-Apr-2025'):days(1):datetime('16-Dec-2025') ; 

cd('F:\SMAP_TBs\V6_from_earthdata\')


fileslist = string(ls('*SMAP*')) ; 
% fileslist = unique(fileslist) ; 
fileinfo = h5info('SMAP_L3_SM_P_E_20250401_R19240_002.h5') ; 


SMAP_TBV_v6_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ; 
SMAP_TBH_v6_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ; 
SMAP_SM_v6_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ; 
SMAP_v6_2024_2025_datetimes = NaT(260,1) ; 
SMAP_TS_v6_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ;
SMAP_FT_v6_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ;
counter = 1 ; 

for i = 1:length(fileslist)

     curfile = fileslist(i);

    filereadtbv = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/tb_v_corrected') ; 
    filereadtbv(filereadtbv <= 0) = NaN ; 
    filereadtbv = filereadtbv' ; 

    filereadtbh = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/tb_h_corrected') ; 
    filereadtbh(filereadtbh <= 0) = NaN ; 
    filereadtbh = filereadtbh' ; 

    filereadSM_SCA = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/soil_moisture') ; 
    filereadSM_SCA(filereadSM_SCA <= 0) = NaN ; 
    filereadSM_SCA = filereadSM_SCA' ;    

    filereadTS = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/surface_temperature') ; 
    filereadTS(filereadTS <= 0) = NaN ; 
    filereadTS = filereadTS' ;   

    filereadFT = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/freeze_thaw_fraction') ; 
    filereadFT(filereadFT <= 0) = NaN ; 
    filereadFT = filereadFT' ;   

    fileread_time =  char(curfile) ; 
    fileread_time = fileread_time(16:23) ; 
    fileread_time = datetime(string(fileread_time),"InputFormat","yyyyMMdd") ; 
    SMAP_v6_2024_2025_datetimes(i,:) = fileread_time ; 


    if i ~= 1       
        if fileread_time == SMAP_v6_2024_2025_datetimes(i-1,:)       
        continue
        end
    end
 

     location_indx = find(datetime_test == fileread_time) ; 
    % extract peatlands and get to 2D 
    for j = 1:size(SMAP_rowcol_unique,1)

    SMAP_TBV_v6_2024_2025(j,location_indx) =  filereadtbv(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    SMAP_TBH_v6_2024_2025(j,location_indx) =  filereadtbh(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    SMAP_SM_v6_2024_2025(j,location_indx) =  filereadSM_SCA(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;   
    SMAP_TS_v6_2024_2025(j,location_indx) =  filereadTS(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;   
    SMAP_FT_v6_2024_2025(j,location_indx) =  filereadFT(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 


    end

    counter = counter + 1  
    % i

end

SMAP_v6_2024_2025_datetimes = datetime_test ; 


save('F:\SMAP_TBs\2D_peat\SMAP_TBV_v6_2024_2025','SMAP_TBV_v6_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_TBH_v6_2024_2025','SMAP_TBH_v6_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_SM_v6_2024_2025','SMAP_SM_v6_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_TS_v6_2024_2025','SMAP_TS_v6_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_FT_v6_2024_2025','SMAP_FT_v6_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_v6_2024_2025_datetimes','SMAP_v6_2024_2025_datetimes') ; 







%% same here but for all peatlands
clear


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 

 cd('F:\MODIS\MCD_peat\processed')
% load('SMAP_col_9km_safe_array.mat')
% load('SMAP_row_9km_safe_array.mat')
% load('Burn_date_safe_array.mat')

load('SMAP_col_9km_peat50_array.mat')
load('SMAP_row_9km_peat50_array.mat')
load('Burn_date_safe_array_25.mat')




%%%%%%%%%%%%%%%% define the actual pixels we need %%%%%%%%%%%%%%%%%%%%%%%%
% SMAP_rowcol_unique =  [SMAP_row_9km_safe_array, SMAP_col_9km_safe_array] ; 
% SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 
% size(SMAP_rowcol_unique,1)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
SMAP_rowcol_unique = [SMAP_row_9km_peat50_array, SMAP_col_9km_peat50_array] ; 

datetime_test = datetime('01-Apr-2025'):days(1):datetime('16-Dec-2025') ; 

cd('F:\SMAP_TBs\V6_from_earthdata\')


fileslist = string(ls('*SMAP*')) ; 
% fileslist = unique(fileslist) ; 
fileinfo = h5info('SMAP_L3_SM_P_E_20250401_R19240_002.h5') ; 


SMAP_TBV_v6_allpeat_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ; 
SMAP_TBH_v6_allpeat_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ; 
SMAP_SM_v6_allpeat_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ; 
SMAP_v6_allpeat_2024_2025_datetimes = NaT(260,1) ; 
SMAP_TS_v6_allpeat_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ;
SMAP_FT_v6_allpeat_2024_2025 = NaN(size(SMAP_rowcol_unique,1),260) ;
counter = 1 ; 

for i = 1:length(fileslist)

     curfile = fileslist(i);

    filereadtbv = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/tb_v_corrected') ; 
    filereadtbv(filereadtbv <= 0) = NaN ; 
    filereadtbv = filereadtbv' ; 

    filereadtbh = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/tb_h_corrected') ; 
    filereadtbh(filereadtbh <= 0) = NaN ; 
    filereadtbh = filereadtbh' ; 

    filereadSM_SCA = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/soil_moisture') ; 
    filereadSM_SCA(filereadSM_SCA <= 0) = NaN ; 
    filereadSM_SCA = filereadSM_SCA' ;    

    filereadTS = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/surface_temperature') ; 
    filereadTS(filereadTS <= 0) = NaN ; 
    filereadTS = filereadTS' ;   

    filereadFT = h5read(curfile,'/Soil_Moisture_Retrieval_Data_AM/freeze_thaw_fraction') ; 
    filereadFT(filereadFT <= 0) = NaN ; 
    filereadFT = filereadFT' ;   

    fileread_time =  char(curfile) ; 
    fileread_time = fileread_time(16:23) ; 
    fileread_time = datetime(string(fileread_time),"InputFormat","yyyyMMdd") ; 
    SMAP_v6_allpeat_2024_2025_datetimes(i,:) = fileread_time ; 


    if i ~= 1       
        if fileread_time == SMAP_v6_allpeat_2024_2025_datetimes(i-1,:)       
        continue
        end
    end
 

     location_indx = find(datetime_test == fileread_time) ; 
    % extract peatlands and get to 2D 
    for j = 1:size(SMAP_rowcol_unique,1)

    SMAP_TBV_v6_allpeat_2024_2025(j,location_indx) =  filereadtbv(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    SMAP_TBH_v6_allpeat_2024_2025(j,location_indx) =  filereadtbh(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    SMAP_SM_v6_allpeat_2024_2025(j,location_indx) =  filereadSM_SCA(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;   
    SMAP_TS_v6_allpeat_2024_2025(j,location_indx) =  filereadTS(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;   
    SMAP_FT_v6_allpeat_2024_2025(j,location_indx) =  filereadFT(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 


    end

    counter = counter + 1  
    % i

end



SMAP_v6_allpeat_2024_2025_datetimes = datetime_test ; 


save('F:\SMAP_TBs\2D_peat\SMAP_TBV_v6_allpeat_2024_2025','SMAP_TBV_v6_allpeat_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_TBH_v6_allpeat_2024_2025','SMAP_TBH_v6_allpeat_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_SM_v6_allpeat_2024_2025','SMAP_SM_v6_allpeat_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_TS_v6_allpeat_2024_2025','SMAP_TS_v6_allpeat_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_FT_v6_allpeat_2024_2025','SMAP_FT_v6_allpeat_2024_2025') ; 
save('F:\SMAP_TBs\2D_peat\SMAP_v6_allpeat_2024_2025_datetimes','SMAP_v6_allpeat_2024_2025_datetimes') ; 












