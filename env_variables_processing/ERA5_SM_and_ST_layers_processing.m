%% prcoessing chain for ERA5 soil temp and soil moisture
% Same process as for SMAP, but lower resolution, so just pick pixel with
% best overlap to fire.
clear




%%
%%%%%%%%%%%%%%%%%%%%%%%%%% Same for soiltemp %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
cd('F:\MODIS\MCD_peat\processed')
load('SMAP_rowcol_unique_25.mat')
% load('SMAP_latlon_unique_25.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')

cd('F:\MODIS\MCD_peat\processed')
load('SMAP_col_9km_safe_array_25.mat')
load('SMAP_row_9km_safe_array_25.mat')
load('Burn_date_safe_array_25.mat')
load('SMAP_rowcol_unique_25') ; 

load("E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat")
load("E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat")

%%%%%%%% pre process get the row and cols in ERA5 grid we want to extract
cd('F:\ERA5_soil')

folderlist_SM = string(ls('*SM*')) ; 
folderlist_ST = string(ls('*soiltemp*')) ; 

i = 1 ; 
cd('F:\ERA5_soil\SM1')
fileslist_SM = string(ls('*volumetric*') );
testinfo = ncinfo('volumetric_soil_water_layer_1_2015.nc') ; 
testlatERA = ncread(fileslist_SM(i),'latitude') ; 
testlonERA = ncread(fileslist_SM(i),'longitude') ;
testlonERA = testlonERA - 180 ; 

ERA_5_025d_latlon_SMAP_map = NaN(2746,2) ; 
ERA_5_025d_rowcol_SMAP_map = NaN(2746,2) ; 
SMAP_latlon_unique = NaN(size(SMAP_rowcol_unique)) ; 

for i = 1:length(SMAP_latlon_unique)

    % all centroids
    dummy_row = SMAP_rowcol_unique(i,1) ; 
    dummy_col = SMAP_rowcol_unique(i,2) ; 


    SMAP_latlon_unique(i,1) =  EASE_2_0_lat_9km(dummy_row, dummy_col) ; 
    SMAP_latlon_unique(i,2) =  EASE_2_0_lon_9km(dummy_row, dummy_col) ;  


    dummy_lat = SMAP_latlon_unique(i,1) ; 
    dummy_lon = SMAP_latlon_unique(i,2) ; 

    % find best ERA5 centroid. it will fully cover anyways cause 9km vs
    % like 40 

   [Minval, Minindex_lat] = min(abs(testlatERA - dummy_lat)) ; 
   [Minval, Minindex_lon] = min(abs(testlonERA - dummy_lon)) ; 

   ERA_5_025d_latlon_SMAP_map(i,:) = [testlatERA(Minindex_lat) testlonERA(Minindex_lon)] ; 
   ERA_5_025d_rowcol_SMAP_map(i,:) = [(Minindex_lat) (Minindex_lon)] ; 


i
end

save('F:\MODIS\MCD_peat\processed\SMAP_latlon_unique_25','SMAP_latlon_unique') ; 

% figure
% for i = 1:2746
% plot(SMAP_latlon_unique(i,2),SMAP_latlon_unique(i,1),'o')
% xlim([-180 180])
% ylim([-90 90])
% hold on
% plot(ERA_5_025d_latlon_SMAP_map(i,2),ERA_5_025d_latlon_SMAP_map(i,1),'ro')
% pause(0.1)
% 
% end


save('F:\MODIS\MCD_peat\processed\ERA_5_025d_latlon_SMAP_map','ERA_5_025d_latlon_SMAP_map') ; 
save('F:\MODIS\MCD_peat\processed\ERA_5_025d_rowcol_SMAP_map','ERA_5_025d_rowcol_SMAP_map') ; 


% length(unique(ERA_5_025d_rowcol_SMAP_map,'rows')) 
% 1173 unique rowcols seems fine


% hold on
% plot(Minindex_lon,Minindex_lat,'ro')




load('F:\MODIS\MCD_peat\processed\ERA_5_025d_latlon_SMAP_map') ; 
load('F:\MODIS\MCD_peat\processed\ERA_5_025d_rowcol_SMAP_map') ; 



% maybe do all processing only relative to unique SMAP pixels in peat
% burns. dont even process any other pixels to matfiles.



for folder = 1:length(folderlist_ST)


    
    cd(strcat('F:\ERA5_soil\',folderlist_ST(folder)))
    fileslist_SM = string(ls('*soil_temp*')) ;
    ERA_5_soiltemp_array = NaN(2746,3655) ;


    for i = 1:length(fileslist_SM) 

        filename_cur = char(fileslist_SM(i)) ;
        cur_ST_variable_name = strcat('stl',num2str(folder)) ; 
        dummy_st_1_read = ncread(fileslist_SM(i),cur_ST_variable_name) ;
        dummy_st_1_read = permute(dummy_st_1_read,[2 1 3]) ;
        dummy_st_1_read = cat(2,dummy_st_1_read(:,721:1440,:),dummy_st_1_read(:,1:720,:)) ; 

        dummy_time_read = ncread(fileslist_SM(i),'valid_time') ;
        dummy_time_read = datetime(str2double(filename_cur(18:21)),1,dummy_time_read) ; 

        % read SMAP match rowcols and put at right datetime indices
        for j = 1:length(ERA_5_025d_rowcol_SMAP_map)

            cur_rowcol = ERA_5_025d_rowcol_SMAP_map(j,:) ; 
            dummy_read = squeeze(dummy_st_1_read(cur_rowcol(1),cur_rowcol(2),:)) ;
           [Lia, Locb] = ismember(dummy_time_read,datetime_SMAP_11y) ; 
           ERA_5_soiltemp_array(j,Locb(Lia)) = dummy_read(Lia) ; 

        end

        i
    end


    save(strcat('F:\ERA5_soil\processed_peatfire_SMAP_match\',filename_cur(1:15),'_',filename_cur(16), ...
        '_unique'),'ERA_5_soiltemp_array')



end



test = (mean(dummy_st_1_read,3,'omitnan')) ; 

histogram(ERA_5_soiltemp_array - 273.15)


plot(test(1,:))
hold on
plot(test(721,:))







%%
%%%%%%%%%%%%%%%%%%% here for ERA5 SM %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


cd('F:\MODIS\MCD_peat\processed')
load('SMAP_rowcol_unique.mat')
load('SMAP_latlon_unique.mat')
load('datetime_SMAP_10y.mat')


%%%%%%%% pre process get the row and cols in ERA5 grid we want to extract
cd('F:\ERA5_soil')

folderlist_SM = string(ls('*SM*')) ; 
folderlist_SM = folderlist_SM(1:4) ; 
folderlist_ST = string(ls('*soiltemp*')) ; 



cd('F:\ERA5_soil\SM1')
testinfo = ncinfo('volumetric_soil_water_layer_1_2015.nc') ; 
fileslist_SM = string(ls('*volumetric_soil_water*')) ;
testlatERA = ncread(fileslist_SM(1),'latitude') ; 
testlonERA = ncread(fileslist_SM(1),'longitude') ;
testlonERA = testlonERA - 180 ; 

ERA_5_025d_latlon_SMAP_map = NaN(2746,2) ; 
ERA_5_025d_rowcol_SMAP_map = NaN(2746,2) ; 

load('F:\MODIS\MCD_peat\processed\ERA_5_025d_latlon_SMAP_map') ; 
load('F:\MODIS\MCD_peat\processed\ERA_5_025d_rowcol_SMAP_map') ; 





for folder = 1:length(folderlist_SM)


    
    cd(strcat('F:\ERA5_soil\',folderlist_SM(folder)))
    fileslist_SM = string(ls('*volumetric_soil_water*')) ;
    ERA_5_SM_array = NaN(2746,3655) ;


    for i = 1:length(fileslist_SM) 

        filename_cur = char(fileslist_SM(i)) ;
        cur_ST_variable_name = strcat('swvl',num2str(folder)) ; 
        dummy_st_1_read = ncread(fileslist_SM(i),cur_ST_variable_name) ;
        dummy_st_1_read = permute(dummy_st_1_read,[2 1 3]) ;
        dummy_st_1_read = cat(2,dummy_st_1_read(:,721:1440,:),dummy_st_1_read(:,1:720,:)) ; 

        dummy_time_read = ncread(fileslist_SM(i),'valid_time') ;
        dummy_time_read = datetime(str2double(filename_cur(31:34)),1,dummy_time_read) ; 

        % read SMAP match rowcols and put at right datetime indices
        for j = 1:length(ERA_5_025d_rowcol_SMAP_map)

            cur_rowcol = ERA_5_025d_rowcol_SMAP_map(j,:) ; 
            dummy_read = squeeze(dummy_st_1_read(cur_rowcol(1),cur_rowcol(2),:)) ;
           [Lia, Locb] = ismember(dummy_time_read,datetime_SMAP_11y) ; 
           ERA_5_SM_array(j,Locb(Lia)) = dummy_read(Lia) ; 

        end

        i
    end



    save(strcat('F:\ERA5_soil\processed_peatfire_SMAP_match\',filename_cur(1:21),'_',filename_cur(29), ...
        '_unique'),'ERA_5_SM_array')



end



test = (mean(dummy_st_1_read,3,'omitnan')) ; 

histogram(ERA_5_soiltemp_array - 273.15)


plot(ERA_5_SM_array(1,:))
hold on
plot(ERA_5_SM_array(721,:))




% The four ERA5 soil layers are: 
% 
%     Layer 1: 0–7 cm
%     Layer 2: 7–28 cm
%     Layer 3: 28–100 cm
%     Layer 4: 100–289 cm





%%



% If you use ERA5 data in a regular lat/lon grid, think of the data as point values,
% with a regular spacing, as shown in (a): here global ERA5 data was interpolated to
% a regular lat/lon grid with resolution r = 0.25 deg. The 'top left' ERA5 data point 
% is always at Longitude=0 ; Latitude=90, with further grid points spaced by r, and the 'bottom right'
% grid point at Longitude=360-r ; Latitude=-90.
% 
% 
% Many software applications by default visualise regularly spaced data as a continuous tiled surface,
% as in (b). If you use this visualisation, think of coordinates as referencing the centroids of the tiles.
% However, the ECMWF interpolation software does not conserve area integrals, so this visualisation can be misleading. 
% We recommend you conceptualise ERA5 data as in (a).







%% MJB match ERA with individual burns for indivudal emissions calculation
clear

cd('F:\ERA5_soil\processed_peatfire_SMAP_match')

% soil_temp_level_1_unique = matfile('soil_temp_level_1_unique.mat') ;
% soil_temp_level_2_unique = matfile('soil_temp_level_2_unique.mat') ;
% soil_temp_level_3_unique = matfile('soil_temp_level_3_unique.mat') ;
% soil_temp_level_4_unique = matfile('soil_temp_level_4_unique.mat') ;
volumetric_soil_water_1_unique = matfile('volumetric_soil_water_1_unique.mat') ;
volumetric_soil_water_2_unique = matfile('volumetric_soil_water_2_unique.mat') ;
volumetric_soil_water_3_unique = matfile('volumetric_soil_water_3_unique.mat') ;
volumetric_soil_water_4_unique = matfile('volumetric_soil_water_4_unique.mat') ;


% soil_temp_level_1_unique = soil_temp_level_1_unique.ERA_5_soiltemp_array ; 
% soil_temp_level_2_unique = soil_temp_level_2_unique.ERA_5_soiltemp_array ;
% soil_temp_level_3_unique = soil_temp_level_3_unique.ERA_5_soiltemp_array ;
% soil_temp_level_4_unique = soil_temp_level_4_unique.ERA_5_soiltemp_array ;

volumetric_soil_water_1_unique = volumetric_soil_water_1_unique.ERA_5_SM_array ; 
volumetric_soil_water_2_unique = volumetric_soil_water_2_unique.ERA_5_SM_array ; 
volumetric_soil_water_3_unique = volumetric_soil_water_3_unique.ERA_5_SM_array ; 
volumetric_soil_water_4_unique = volumetric_soil_water_4_unique.ERA_5_SM_array ; 



% do zscore calc already? Could also add later



% load ancil
cd('F:\MODIS\MCD_peat\processed')
load('SMAP_col_9km_safe_array_25.mat')
load('SMAP_row_9km_safe_array_25.mat')
load('Burn_date_safe_array_25.mat')
SMAP_rowcol_unique =  [SMAP_row_9km_safe_array, SMAP_col_9km_safe_array] ; 
SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 
datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
 load("F:\SMAP_TBs\2D_peat\SMAP_v6_2024_2025_datetimes.mat")
 datetime_SMAP_11y = cat(2,datetime_SMAP_10y,SMAP_v6_2024_2025_datetimes(2:end)) ; 

% % output arrays
% soil_temp_level_1_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 
% soil_temp_level_2_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 
% soil_temp_level_3_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 
% soil_temp_level_4_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 

volumetric_soil_water_1_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 
volumetric_soil_water_2_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 
volumetric_soil_water_3_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 
volumetric_soil_water_4_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 

volumetric_soil_water_1_zscore_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 


volumetric_soil_water_1_unique_zscore = (volumetric_soil_water_1_unique - mean(volumetric_soil_water_1_unique,2,'omitnan')) ./ std(volumetric_soil_water_1_unique,1,2,'omitnan') ; 
volumetric_soil_water_1_unique_zscore(volumetric_soil_water_1_unique_zscore < -5 | volumetric_soil_water_1_unique_zscore > 5) = NaN ; 

for i = 1:length(SMAP_col_9km_safe_array)

    dummy_row = SMAP_row_9km_safe_array(i,:) ; 
    dummy_col = SMAP_col_9km_safe_array(i,:) ; 
    dummy_time = Burn_date_safe_array(i,:) ; 
    time_find = find(dummy_time == datetime_SMAP_11y) ; 

    SM_row_extract = find(dummy_row ==SMAP_rowcol_unique(:,1) &  dummy_col ==SMAP_rowcol_unique(:,2)) ;


        % soil_temp_level_1_fire_safe(i,:) = soil_temp_level_1_unique(SM_row_extract,time_find) ; 
        % soil_temp_level_2_fire_safe(i,:) = soil_temp_level_2_unique(SM_row_extract,time_find) ;   
        % soil_temp_level_3_fire_safe(i,:) = soil_temp_level_3_unique(SM_row_extract,time_find) ; 
        % soil_temp_level_4_fire_safe(i,:) = soil_temp_level_4_unique(SM_row_extract,time_find) ; 


        volumetric_soil_water_1_fire_safe(i,:) = volumetric_soil_water_1_unique(SM_row_extract,time_find) ;        
        volumetric_soil_water_2_fire_safe(i,:) = volumetric_soil_water_2_unique(SM_row_extract,time_find) ;   
        volumetric_soil_water_3_fire_safe(i,:) = volumetric_soil_water_3_unique(SM_row_extract,time_find) ;   
        volumetric_soil_water_4_fire_safe(i,:) = volumetric_soil_water_4_unique(SM_row_extract,time_find) ;  

        volumetric_soil_water_1_zscore_fire_safe(i,:) = volumetric_soil_water_1_unique_zscore(SM_row_extract,time_find) ;  

    i

end




%%%%%%%%%%%%%%%%%%%%%% relative to monthly zscores %%%%%%%%%%%%%%%%%%%%%%%%

[yall mall dall] = ymd(datetime_SMAP_11y) ; 
volumetric_soil_water_1_unique_zscore = NaN(2906,3655) ; 

for i = 1:size(volumetric_soil_water_1_unique_zscore,1)

    for j = 1:size(volumetric_soil_water_1_unique_zscore,2)

    % MODIS fire detection center lat
    dummy_time = datetime_SMAP_11y(j) ; 
    [ycur mcur dcur] = ymd(dummy_time) ; 

    % calculate anomaly relative to month. Detrend before?
    [Lia Locb] = find(mall == mcur) ; 

    mvr3_orgcorrect_mean = mean(volumetric_soil_water_1_unique(i,Locb),2,'omitnan') ;
    mvr3_orgcorrect_std =  std(volumetric_soil_water_1_unique(i,Locb),1,2,'omitnan') ;

    volumetric_soil_water_1_unique_zscore(i,j) = (volumetric_soil_water_1_unique(i,j) - mvr3_orgcorrect_mean) ./ mvr3_orgcorrect_std ; 

    end
i

end


test = volumetric_soil_water_1_unique_zscore ; 


volumetric_soil_water_1_unique_zscore == test

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%















sum(isnan(soil_temp_level_1_fire_safe))
sum(isnan(volumetric_soil_water_4_fire_safe))


save('F:\projects\peat_fire_emissions\data\SM_retrieval\soil_temp_level_1_fire_safe','soil_temp_level_1_fire_safe','-v7.3')
save('F:\projects\peat_fire_emissions\data\SM_retrieval\soil_temp_level_2_fire_safe','soil_temp_level_2_fire_safe','-v7.3')
save('F:\projects\peat_fire_emissions\data\SM_retrieval\soil_temp_level_3_fire_safe','soil_temp_level_3_fire_safe','-v7.3')
save('F:\projects\peat_fire_emissions\data\SM_retrieval\soil_temp_level_4_fire_safe','soil_temp_level_4_fire_safe','-v7.3')

save('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_1_fire_safe','volumetric_soil_water_1_fire_safe','-v7.3')
save('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_2_fire_safe','volumetric_soil_water_2_fire_safe','-v7.3')
save('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_3_fire_safe','volumetric_soil_water_3_fire_safe','-v7.3')
save('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_4_fire_safe','volumetric_soil_water_4_fire_safe','-v7.3')

save('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_1_zscore_fire_safe','volumetric_soil_water_1_zscore_fire_safe','-v7.3')


 volumetric_soil_water_1_zscore_fire_safe = volumetric_soil_water_1_unique_zscore ; 


histogram(volumetric_soil_water_1_zscore_fire_safe)







%% Setup ERA for all peatlands
clear

%%%%%%%%%%%%%%%%%%%%%%%%%% Same for soiltemp %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
cd('F:\MODIS\MCD_peat\processed')
load('SMAP_rowcol_unique.mat')
load('SMAP_latlon_unique.mat')
load('datetime_SMAP_10y.mat')
load('F:\MODIS\MCD_peat\processed\SMAP_row_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_col_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lat_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lon_9km_peat50_array') ; 



%%%%%%%% pre process get the row and cols in ERA5 grid we want to extract
cd('F:\ERA5_soil')

folderlist_SM = string(ls('*SM*')) ; 
folderlist_ST = string(ls('*soiltemp*')) ; 

i = 1 ;
cd('F:\ERA5_soil\SM1')
fileslist_SM = string(ls('*volumetric*') );
% testinfo = ncinfo('soil_temp_level1_2015.nc') ; 
testlatERA = ncread(fileslist_SM(i),'latitude') ; 
testlonERA = ncread(fileslist_SM(i),'longitude') ;
testlonERA = testlonERA - 180 ; 

ERA_5_025d_latlon_SMAP_map_50p = NaN(14792,2) ; 
ERA_5_025d_rowcol_SMAP_map_50p = NaN(14792,2) ; 


for i = 1:length(ERA_5_025d_latlon_SMAP_map_50p)

    % all centroids
    dummy_lat = SMAP_lat_9km_peat50_array(i) ; 
    dummy_lon = SMAP_lon_9km_peat50_array(i) ; 

    % find best ERA5 centroid. it will fully cover anyways cause 9km vs
    % like 40 

   [Minval, Minindex_lat] = min(abs(testlatERA - dummy_lat)) ; 
   [Minval, Minindex_lon] = min(abs(testlonERA - dummy_lon)) ; 

   ERA_5_025d_latlon_SMAP_map_50p(i,:) = [testlatERA(Minindex_lat) testlonERA(Minindex_lon)] ; 
   ERA_5_025d_rowcol_SMAP_map_50p(i,:) = [(Minindex_lat) (Minindex_lon)] ; 


i
end

% figure
% for i = 1:2746
% plot(SMAP_latlon_unique(i,2),SMAP_latlon_unique(i,1),'o')
% xlim([-180 180])
% ylim([-90 90])
% hold on
% plot(ERA_5_025d_latlon_SMAP_map(i,2),ERA_5_025d_latlon_SMAP_map(i,1),'ro')
% pause(0.1)
% 
% end


save('F:\MODIS\MCD_peat\processed\ERA_5_025d_latlon_SMAP_map_50p','ERA_5_025d_latlon_SMAP_map_50p') ; 
save('F:\MODIS\MCD_peat\processed\ERA_5_025d_rowcol_SMAP_map_50p','ERA_5_025d_rowcol_SMAP_map_50p') ; 












%% Do ERA5 for all peatlands


clear


cd('F:\MODIS\MCD_peat\processed')
load('SMAP_rowcol_unique.mat')
load('SMAP_latlon_unique.mat')
load('datetime_SMAP_10y.mat')
load('datetime_SMAP_11y.mat')

%%%%%%%% pre process get the row and cols in ERA5 grid we want to extract
cd('F:\ERA5_soil')

folderlist_SM = string(ls('*SM*')) ; 
folderlist_SM = folderlist_SM(1:4) ; 
folderlist_ST = string(ls('*soiltemp*')) ; 



cd('F:\ERA5_soil\SM1')
testinfo = ncinfo('volumetric_soil_water_layer_1_2015.nc') ; 
fileslist_SM = string(ls('*volumetric_soil_water*')) ;
testlatERA = ncread(fileslist_SM(1),'latitude') ; 
testlonERA = ncread(fileslist_SM(1),'longitude') ;
testlonERA = testlonERA - 180 ; 

ERA_5_025d_latlon_SMAP_map = NaN(2746,2) ; 
ERA_5_025d_rowcol_SMAP_map = NaN(2746,2) ; 

load('F:\MODIS\MCD_peat\processed\ERA_5_025d_latlon_SMAP_map_50p') ; 
load('F:\MODIS\MCD_peat\processed\ERA_5_025d_rowcol_SMAP_map_50p') ; 



load('F:\MODIS\MCD_peat\processed\SMAP_row_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_col_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lat_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lon_9km_peat50_array') ; 




for folder = 1:length(folderlist_SM)


    
    cd(strcat('F:\ERA5_soil\',folderlist_SM(folder)))
    fileslist_SM = string(ls('*volumetric_soil_water*')) ;
    ERA_5_SM_array = NaN(14792,3914) ;


    for i = 1:length(fileslist_SM) 

        filename_cur = char(fileslist_SM(i)) ;
        cur_ST_variable_name = strcat('swvl',num2str(folder)) ; 
        dummy_st_1_read = ncread(fileslist_SM(i),cur_ST_variable_name) ;
        dummy_st_1_read = permute(dummy_st_1_read,[2 1 3]) ;
        dummy_st_1_read = cat(2,dummy_st_1_read(:,721:1440,:),dummy_st_1_read(:,1:720,:)) ; 

        dummy_time_read = ncread(fileslist_SM(i),'valid_time') ;
        dummy_time_read = datetime(str2double(filename_cur(31:34)),1,dummy_time_read) ; 

        % read SMAP match rowcols and put at right datetime indices
        for j = 1:length(ERA_5_025d_rowcol_SMAP_map_50p)

            cur_rowcol = ERA_5_025d_rowcol_SMAP_map_50p(j,:) ; 
            dummy_read = squeeze(dummy_st_1_read(cur_rowcol(1),cur_rowcol(2),:)) ;
           [Lia, Locb] = ismember(dummy_time_read,datetime_SMAP_11y) ; 
           ERA_5_SM_array(j,Locb(Lia)) = dummy_read(Lia) ; 

        end

        i
    end



    save(strcat('F:\ERA5_soil\processed_peatfire_SMAP_match\',filename_cur(1:21),'_',filename_cur(29), ...
        '_unique_allp50'),'ERA_5_SM_array')



end






%% now calculate ERA5SM zscores



Locb_array_safe = NaN(1000,3914) ; 


    for j = 1:size(ERA_5_SM_array,2)

    % MODIS fire detection center lat
    dummy_time = datetime_SMAP_11y(j) ; 
    [ycur mcur dcur] = ymd(dummy_time) ; 
    [Lia Locb] = find(mall == mcur) ; 
    Locb_array_safe(1:length(Locb),j) = Locb; 

j
    end




[yall mall dall] = ymd(datetime_SMAP_11y) ; 
ERA_5_SM_monthly_zscore = NaN(14792,3914) ; 



for i = 1:size(ERA_5_SM_array,1)

    for j = 1:size(ERA_5_SM_array,2)

    Locb = Locb_array_safe(:,j) ; 
    Locb(isnan(Locb)) = [] ; 

    mvr3_orgcorrect_mean = mean(ERA_5_SM_array(i,Locb),2,'omitnan') ;
    mvr3_orgcorrect_std =  std(ERA_5_SM_array(i,Locb),1,2,'omitnan') ;

    ERA_5_SM_monthly_zscore(i,j) = (ERA_5_SM_array(i,j) - mvr3_orgcorrect_mean) ./ mvr3_orgcorrect_std ; 

    end
i

end


ERA_5_SM_monthly_zscore(ERA_5_SM_monthly_zscore < -5 | ERA_5_SM_monthly_zscore > 5) = NaN ; 
save('F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands\ERA_5_SM_monthly_zscore','ERA_5_SM_monthly_zscore') ; 














