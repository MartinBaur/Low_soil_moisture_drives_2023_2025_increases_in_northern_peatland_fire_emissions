%% 17.04.2026 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% FUll pipeline for varying peat map percentage into emissions pipeline and
% anomalies
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


clear


%% load peat ML map

cd('F:\peat_fraction')
peat_info = ncinfo('Peat-ML_global_peatland_extent.nc') ; 

peat_lat = ncread('Peat-ML_global_peatland_extent.nc','lat') ;
peat_lon = ncread('Peat-ML_global_peatland_extent.nc','lon') ;
arcmin5_lat = (-90 + 1/24) : (1/12) :  (90- (1/24)) ; 
arcmin5_lon = (-180 + 1/24) : (1/12) :  (180- (1/24)) ; 

% based on 5arcmin grid => total grid is 180*12 X 360*12 
peat_lat_grid = repmat(flipud(arcmin5_lat'),[1 4320])  ;
peat_lon_grid = repmat(arcmin5_lon,[2160 1])  ;


peat_percentage = ncread('Peat-ML_global_peatland_extent.nc','PEATLAND_P') ; 
peat_percentage = flipud(peat_percentage') ; 
peat_percentage_full_grid = NaN(2160,4320) ; 
peat_percentage_full_grid(1:1802,:) = peat_percentage ; 

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')

% 
% peat_percentage_full_grid(peat_percentage_full_grid < 20) = NaN ; 
% figure
% h = pcolor(peat_lon_grid, peat_lat_grid, peat_percentage_full_grid); 
% set(h,'LineStyle','none')
% set(h, 'AlphaData', ~isnan(peat_percentage_full_grid), 'FaceAlpha','flat');
% 
% 


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percentage_full_grid','peat_percentage_full_grid')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lon_grid','peat_lon_grid')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lat_grid','peat_lat_grid')



%% now use the individual files to check which tiles overlap with peat
clear

load('F:\MODIS\MCD_peat\ancil\fileslist_all_h_all_v') ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percentage_full_grid','peat_percentage_full_grid')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lon_grid','peat_lon_grid')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lat_grid','peat_lat_grid')
peat_percentage_full_grid(peat_percentage_full_grid < 10) = NaN ; 




cd('F:\MODIS\MCD64A1_v061_BA_monthly')
testinfo = hdfinfo(fileslist_all_h_all_v(1)) ; 


cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 

tiles_list_peat_ML_10 = string() ; 

counter = 1 ; 

for i = 1:length(fileslist_all_h_all_v)

dummy_filename = char(fileslist_all_h_all_v(i)) ; 
dummy_filename = dummy_filename(18:23) ;
horz_tile_number = dummy_filename(2:3) ; 
vert_tile_number = dummy_filename(5:6) ; 


extract = MODIS_tiles_coordinates.iv == str2double(vert_tile_number) & ...
    MODIS_tiles_coordinates.ih == str2double(horz_tile_number) ; 


lon_min_dummy = MODIS_tiles_coordinates.lon_min(extract) ; 
lon_max_dummy = MODIS_tiles_coordinates.lon_max(extract) ; 
lat_min_dummy = MODIS_tiles_coordinates.lat_min(extract) ; 
lat_max_dummy = MODIS_tiles_coordinates.lat_max(extract) ; 


% now find SMAP Ease pixels within these boundaries
extract = peat_lat_grid > lat_min_dummy & peat_lat_grid < lat_max_dummy & ...
    peat_lon_grid > lon_min_dummy & peat_lon_grid < lon_max_dummy ; 


% now extract peat percentage in this area keep 2 D so we can see
peat_percent_extract = peat_percentage_full_grid(:, any(extract, 1));  % Keep only columns with any non-zero value
peat_percent_extract = peat_percent_extract(any(extract, 2), :);  % Keep only rows with any non-zero value


% discuss threshold for analysis
if (max(peat_percent_extract(:))) > 10

    tiles_list_peat_ML_10(counter,1) = string(strcat('h',horz_tile_number,'v',vert_tile_number)) ; 
    counter = counter + 1 ;
else

end


i
end



save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\tiles_list_peat_ML_10','tiles_list_peat_ML_10') ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percent_extract','peat_percent_extract') ;
% load('F:\MODIS\MCD_peat\ancil\tiles_list_peat_50') ;





%% match MODIS burned area with peatlands
clear

R = 6371007.181 ; 
T = 1111950 ; 
xmin = -20015109  ; 
ymax = 10007555 ;
w = T /2400 ;



load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\tiles_list_peat_ML_10') ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percent_extract') ;


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percentage_full_grid','peat_percentage_full_grid')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lon_grid','peat_lon_grid')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lat_grid','peat_lat_grid')

peat_row_grid_index = repmat((1:2160)',[1 4320]) ; 
peat_col_grid_index = repmat((1:4320),[2160 1]) ; 



cd('F:\MODIS\MCD_peat\ancil')
load('fileslist_all_h_all_v.mat')
cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 


% probably add SMAP coords as well so we mathc bot SMAP and Peat to BA
load('F:\peat_fraction\peat_percent_EASE_9km','peat_percent_EASE_9km') ; 
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
EASE_SMAP_9km_row_index = repmat((1:1624)',[1 3856]) ; 
EASE_SMAP_9km_col_index = repmat((1:3856),[1624 1]) ; 


% load Koeppen Geiger as well for reclassify 
load('F:\koeppen_geiger\processed\Koeppen_G_01deg')   ;
load('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lat')   ;
load('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lon')   ;




SMAP_row_safe_array = NaN(25000000,1) ;
SMAP_col_safe_array = NaN(25000000,1) ;
EASE_lat_safe_array = NaN(25000000,1) ; 
EASE_lon_safe_array = NaN(25000000,1) ;

Burn_date_safe_array = NaN(25000000,3) ; 

SMAP_row_9km_safe_array = NaN(25000000,1) ; 
SMAP_col_9km_safe_array = NaN(25000000,1) ; 
MOD_lat_safe_array = NaN(25000000,1) ; 
MOD_lon_safe_array = NaN(25000000,1) ;
MOD_peat_burn_peat_perc_array = NaN(25000000,1) ;
MOD_fire_Gfed500_BA_array = NaN(25000000,1) ; 
MOD_fire_Gfed500_Burn_peat_perc_array = NaN(25000000,1) ; 
MOD_fire_Gfed500_AG_ToT_array = NaN(25000000,1) ; 
MOD_fire_Gfed500_BG_ToT_array = NaN(25000000,1) ; 



Peat_ML_peat_burn_peat_perc_array = NaN(25000000,1) ;
Peat_ML_row_safe_array = NaN(25000000,1) ;
Peat_ML_col_full_safe_array = NaN(25000000,1) ; 
Peat_ML_row_full_safe_array = NaN(25000000,1) ;
Peat_ML_col_safe_array = NaN(25000000,1) ; 
Peat_ML_lat_safe_array = NaN(25000000,1) ;
Peat_ML_lon_safe_array = NaN(25000000,1) ; 

Peat_ML_Burn_date_safe_array =  NaN(25000000,3) ; 

Peat_ML_MOD_lat_safe_array = NaN(25000000,1) ; 
Peat_ML_MOD_lon_safe_array = NaN(25000000,1) ; 

Peat_ML_SMAP_row_9kmfull_safe_array = NaN(25000000,1) ; 
Peat_ML_SMAP_col_9kmfull_safe_array = NaN(25000000,1) ; 

Peat_ML_MODIS_landcover_array = NaN(25000000,1) ; 
Peat_ML_Koepp_G_landcover_array = NaN(25000000,1) ; 

MODIS_landcover_array = NaN(25000000,1) ; 
Koepp_G_landcover_array = NaN(25000000,1) ; 

loop_tracker = NaN(25000000,3) ; 
loop_tracker_PeatML = NaN(25000000,3) ; 




cd('F:\GFED_500m')
folderlist_Gfed = string(ls('*500m*')) ; 
folderlist_Gfed(contains(folderlist_Gfed,".zip")) = [] ; 
% remove everyting before 2014
folderlist_Gfed = folderlist_Gfed(13:21); 

counter = 1 ; 






cd('F:\GFED_500m')
folderlist_Gfed = string(ls('*500m*')) ; 
folderlist_Gfed(contains(folderlist_Gfed,".zip")) = [] ; 
% remove everyting before 2014
folderlist_Gfed = folderlist_Gfed(13:21); 

counter = 1 ; 
counter_peat_ML = 1 ; 


% loop through all tiles with more than 50% peat. I guess we read per tile
% and then extract all 
for i = 1:length(tiles_list_peat_ML_10)


curent_tile = tiles_list_peat_ML_10(i) ; 
curent_tile_char = char(curent_tile) ; 

cd('F:\MODIS_landcover')
file_LC =  string(ls(strcat('*',curent_tile,'*'))) ; 
current_file_LC = single(hdfread(file_LC,'LC_Type1')) ; 


BA_array = NaN(2400,2400,12*9) ; 
AG_TOT_array = NaN(2400,2400,12*9) ; 
BG_TOT_array = NaN(2400,2400,12*9) ; 


counter1 = 1 ; 
for j = 1:length(folderlist_Gfed)
 
    cd('F:\GFED_500m')
    cd(folderlist_Gfed(j))
    fileslist_Gfed = ls(strcat('*',curent_tile_char,'*')) ; 
    % read BA
    BA_dummy = ncread(fileslist_Gfed,'/MOD_Grid/burned_area/BA_TOT') ; 
    BA_array(:,:,counter1:counter1+size(BA_dummy,3)-1) = BA_dummy ; 


    % Total biomass burning carbon emissions from aboveground g C m^-2 month^-1
    AG_TOT_dummy = ncread(fileslist_Gfed,'/MOD_Grid/emissions/C_AG_TOT') ; 
    AG_TOT_array(:,:,counter1:counter1+size(AG_TOT_dummy,3)-1) = AG_TOT_dummy ; 

    % Total biomass burning carbon emissions from belowground g C m^-2 month^-1
    BG_TOT_dummy = ncread(fileslist_Gfed,'/MOD_Grid/emissions/C_BG_TOT') ; 
    BG_TOT_array(:,:,counter1:counter1+size(BG_TOT_dummy,3)-1) = BG_TOT_dummy ; 


    counter1 = counter1 + size(BA_dummy,3) ;
    
end



% go to folder and find all files with that h and v.
cd('F:\MODIS\MCD64A1_v061_BA_monthly')
fileslist_tile = string(ls(strcat('*',curent_tile,'*'))) ; 


extract = MODIS_tiles_coordinates.iv == str2double(curent_tile_char(5:6)) & ...
    MODIS_tiles_coordinates.ih == str2double(curent_tile_char(2:3)) ; 

V_tile_number = str2double(curent_tile_char(5:6)) ; 
H_tile_number = str2double(curent_tile_char(2:3)) ; 

lon_min_dummy = MODIS_tiles_coordinates.lon_min(extract) ; 
lon_max_dummy = MODIS_tiles_coordinates.lon_max(extract) ; 
lat_min_dummy = MODIS_tiles_coordinates.lat_min(extract) ; 
lat_max_dummy = MODIS_tiles_coordinates.lat_max(extract) ; 



% now find SMAP Ease pixels within these boundaries
extract_EASE = EASE_2_0_lat_9km > lat_min_dummy & EASE_2_0_lat_9km < lat_max_dummy & ...
    EASE_2_0_lon_9km > lon_min_dummy & EASE_2_0_lon_9km < lon_max_dummy ; 

extract_peat_ML = peat_lat_grid > lat_min_dummy & peat_lat_grid < lat_max_dummy & ...
    peat_lon_grid > lon_min_dummy & peat_lon_grid < lon_max_dummy ; 




% now extract peat percentage in this area keep 2 D so we can see
peat_percent_extract = peat_percent_EASE_9km(:, any(extract_EASE, 1));  % Keep only columns with any non-zero value
peat_percent_extract = peat_percent_extract(any(extract_EASE, 2), :);  % Keep only rows with any non-zero value

EASE_lat_extract = EASE_2_0_lat_9km(:, any(extract_EASE, 1)); 
EASE_lat_extract = EASE_lat_extract(any(extract_EASE, 2), :);

EASE_lon_extract = EASE_2_0_lon_9km(:, any(extract_EASE, 1)); 
EASE_lon_extract = EASE_lon_extract(any(extract_EASE, 2), :);

EASE_9km_row_extract = EASE_SMAP_9km_row_index(:, any(extract_EASE, 1)); 
EASE_9km_row_extract = EASE_9km_row_extract(any(extract_EASE, 2), :);

EASE_9km_col_extract = EASE_SMAP_9km_col_index(:, any(extract_EASE, 1)); 
EASE_9km_col_extract = EASE_9km_col_extract(any(extract_EASE, 2), :);


% now extract info at resolution of peat ML
peat_percent_extract_Peat_ML_10 = peat_percentage_full_grid(:, any(extract_peat_ML, 1));  % Keep only columns with any non-zero value
peat_percent_extract_Peat_ML_10 = peat_percent_extract_Peat_ML_10(any(extract_peat_ML, 2), :);  % Keep only rows with any non-zero value

PeatML_10_lat_extract = peat_lat_grid(:, any(extract_peat_ML, 1)); 
PeatML_10_lat_extract = PeatML_10_lat_extract(any(extract_peat_ML, 2), :);

PeatML_10_lon_extract = peat_lon_grid(:, any(extract_peat_ML, 1)); 
PeatML_10_lon_extract = PeatML_10_lon_extract(any(extract_peat_ML, 2), :);

PeatML_10_row_extract = peat_row_grid_index(:, any(extract_peat_ML, 1)); 
PeatML_10_row_extract = PeatML_10_row_extract(any(extract_peat_ML, 2), :);

PeatML_10_col_extract = peat_col_grid_index(:, any(extract_peat_ML, 1)); 
PeatML_10_col_extract = PeatML_10_col_extract(any(extract_peat_ML, 2), :);




BurnedCells_Atr_sum = 1 ; 


% loop over all files for that tile
for j = 1:length(fileslist_tile)

    current_file = fileslist_tile(j) ; 

    % read number burned pixels
    BurnedCells_Atr = cell2mat(hdfread(current_file,'BurnedCells')) ; 
    Year_Atr = cell2mat(hdfread(current_file,'year')) ;   
    Year_Atr = single(Year_Atr) ; 

    if datetime(Year_Atr,1,1)  < datetime('01-Jan-2014') 
        continue
    end

    BurnedCells_Atr_sum = BurnedCells_Atr_sum + BurnedCells_Atr ; 

    if BurnedCells_Atr == 0
        continue
    end


     Burned_Date = single(hdfread(current_file,'Burn Date')) ; 
     % FirstDay = hdfread(current_file,'First Day') ; 
     % LastDay = hdfread(current_file,'Last Day') ; 
     % Burn_Date_Uncertainty = hdfread(current_file,'Burn Date Uncertainty') ;

     Burned_Date(Burned_Date <= 0) = NaN ; 

     % find and isolate burned MODIS pixels
     [MODtile_row, MODtile_col] = find(~isnan(Burned_Date))  ; 


     % now calc exact lat and lon for each
     x = (MODtile_col + 0.5).*w + H_tile_number.*T + xmin ;
     y = ymax - (MODtile_row + 0.5).*w - V_tile_number.*T ;

     latcalc = y./R ; 
     loncalc = x ./(R.*cos(latcalc)) ;

     MOD_tile_burned_lat = rad2deg(latcalc) ; 
     MOD_tile_burned_lon = rad2deg(loncalc) ;



     % now we need to find matching SMAP pixel and then build vectors of
     % SMAP row col SMAP lat lon and burn dates

     for burn_count = 1:length(MOD_tile_burned_lat)


  
         burn_lat_cur = MOD_tile_burned_lat(burn_count) ;
         burn_lon_cur = MOD_tile_burned_lon(burn_count) ;


         % find row and col of distance to SMAP pixel
         distance_array = abs(EASE_lat_extract - burn_lat_cur) +  abs(EASE_lon_extract - burn_lon_cur) ; 
         [min_dist min_index_9km]= min(distance_array,[],'all') ; 

         distance_array_Peat_ML_10 = abs(PeatML_10_lat_extract - burn_lat_cur) +  abs(PeatML_10_lon_extract - burn_lon_cur) ; 
         [min_dist_peat_ML_10 min_index_peatML] = min(distance_array_Peat_ML_10,[],'all') ; 


                        
         [SMAP_row, SMAP_col] = ind2sub(size(distance_array), min_index_9km);

         [Peat_ML_row, Peat_ML_col] =  ind2sub(size(distance_array_Peat_ML_10), min_index_peatML);       


         % dummy_plot = pcolor(EASE_lon_extract,EASE_lat_extract,peat_percent_extract) ; 
         % set(dummy_plot,'LineStyle','none')
         % shading flat
         % hold on
         % plot(burn_lon_cur,burn_lat_cur,'or')
         % 
         % dummy_plot = pcolor(PeatML_10_lon_extract,PeatML_10_lat_extract,peat_percent_extract_Peat_ML_10) ; 
         % set(dummy_plot,'LineStyle','none')
         % shading flat
         % hold on
         % plot(burn_lon_cur,burn_lat_cur,'or')


          %%%%%%%%%%%%%%%%%%%% for SMAP peat 9km %%%%%%%%%%%%%%%%%
         if  peat_percent_extract(SMAP_row, SMAP_col) < 10 || isnan(peat_percent_extract(SMAP_row, SMAP_col))

         else

              % find row and col distance to Koep G classsifciation
             % distance_array_KG = abs(Geogrid_Koeppen_G_lat(:,1) - burn_lat_cur) +  abs(Geogrid_Koeppen_G_lon(1,:) - burn_lon_cur) ; 
             % min_dist_KG = min(distance_array_KG,[],'all') ;                         
             % [KoepG_row, KoepG_col] = find(distance_array_KG == min_dist_KG) ; 

             % only now extract burn date
             Burned_Date_keep = Burned_Date(MODtile_row(burn_count),MODtile_col(burn_count)) ; 
             % coversion
             Burned_Datetime_keep = [Year_Atr,1,Burned_Date_keep] ; 

             % get MODIS landcover
             MODIS_landcover_keep = current_file_LC(MODtile_row(burn_count),MODtile_col(burn_count)) ; 

             % get SMAP row and col relative to whole grid not sub tile

             EASE_9km_row_extract_find = EASE_9km_row_extract(SMAP_row,SMAP_col) ; 
             EASE_9km_col_extract_find = EASE_9km_col_extract(SMAP_row,SMAP_col) ;             


             SMAP_row_safe_array(counter,1) = SMAP_row ;
             SMAP_col_safe_array(counter,1) = SMAP_col ; 
             SMAP_row_9km_safe_array(counter,1) = EASE_9km_row_extract_find ;
             SMAP_col_9km_safe_array(counter,1) = EASE_9km_col_extract_find ; 
             EASE_lat_safe_array(counter,1) = EASE_lat_extract(SMAP_row,SMAP_col) ; 
             EASE_lon_safe_array(counter,1) = EASE_lon_extract(SMAP_row,SMAP_col) ; 
             Burn_date_safe_array(counter,1:3) = Burned_Datetime_keep ; 

             % keep MOD latlon for match wit GFED emissions inputs
             MOD_lat_safe_array(counter,1) = burn_lat_cur ; 
             MOD_lon_safe_array(counter,1) = burn_lon_cur ; 

             % keep peat percentage for safe
             MOD_peat_burn_peat_perc_array(counter,1) = peat_percent_extract(SMAP_row, SMAP_col) ; 

             % save landcover 
             MODIS_landcover_array(counter,1) = MODIS_landcover_keep ; 
             % Koepp_G_landcover_array(counter,1) = Koeppen_G_01deg(KoepG_row,KoepG_col) ; 




             % tileslist
             loop_tracker(counter,1) = i ; 
             % fileslist
             loop_tracker(counter,2) = j ;   
             % burn count
             loop_tracker(counter,3) = burn_count ;   
             return



              counter = counter +1 

             if counter == 25000000
                 return
             end

         end


        %%%%%%%%%%%%%%%%%%%% for peat ML %%%%%%%%%%%%%%%%%
        if  peat_percent_extract_Peat_ML_10(Peat_ML_row, Peat_ML_col) < 10 || isnan(peat_percent_extract_Peat_ML_10(Peat_ML_row, Peat_ML_col))
             
        else
         
           
            % find row and col distance to Koep G classsifciation
             % distance_array_KG = abs(Geogrid_Koeppen_G_lat(:,1) - burn_lat_cur) +  abs(Geogrid_Koeppen_G_lon(1,:) - burn_lon_cur) ; 
             % min_dist_KG = min(distance_array_KG,[],'all') ;                         
             % [KoepG_row, KoepG_col] = find(distance_array_KG == min_dist_KG) ; 


             % only now extract burn date
             Burned_Date_keep_PML = Burned_Date(MODtile_row(burn_count),MODtile_col(burn_count)) ; 
             % coversion
             Burned_Datetime_keep_PML = [Year_Atr,1,Burned_Date_keep_PML] ; 

             % get MODIS landcover
             MODIS_landcover_keep = current_file_LC(MODtile_row(burn_count),MODtile_col(burn_count)) ; 

             % get SMAP row and col relative to whole grid not sub tile
          
             Peat_ML_row_extract_find = PeatML_10_row_extract(Peat_ML_row,Peat_ML_col) ; 
             Peat_ML_col_extract_find = PeatML_10_col_extract(Peat_ML_row,Peat_ML_col) ;   

             EASE_9km_row_extract_find = EASE_9km_row_extract(SMAP_row,SMAP_col) ; 
             EASE_9km_col_extract_find = EASE_9km_col_extract(SMAP_row,SMAP_col) ;      

             % 
             % Peat_ML_SMAP_row_full_9kmsafe_array(1,:)
             % Peat_ML_SMAP_col_full_9kmsafe_array(1,:)

             Peat_ML_row_safe_array(counter_peat_ML,1) = Peat_ML_row ;
             Peat_ML_col_safe_array(counter_peat_ML,1) = Peat_ML_col ;             
             Peat_ML_row_full_safe_array(counter_peat_ML,1) = Peat_ML_row_extract_find ;
             Peat_ML_col_full_safe_array(counter_peat_ML,1) = Peat_ML_col_extract_find ; 
             Peat_ML_lat_safe_array(counter_peat_ML,1) = PeatML_10_lat_extract(Peat_ML_row,Peat_ML_col) ; 
             Peat_ML_lon_safe_array(counter_peat_ML,1) = PeatML_10_lon_extract(Peat_ML_row,Peat_ML_col) ; 
             Peat_ML_Burn_date_safe_array(counter_peat_ML,1:3) = Burned_Datetime_keep_PML ; 

             % keep MOD latlon for match wit GFED emissions inputs
             Peat_ML_MOD_lat_safe_array(counter_peat_ML,1) = burn_lat_cur ; 
             Peat_ML_MOD_lon_safe_array(counter_peat_ML,1) = burn_lon_cur ; 

             % keep peat percentage for safe
             Peat_ML_peat_burn_peat_perc_array(counter_peat_ML,1) = peat_percent_extract_Peat_ML_10(Peat_ML_row, Peat_ML_col) ; 

             % keep SMAP rowcol for SM retrieval 
             Peat_ML_SMAP_row_9kmfull_safe_array(counter_peat_ML,1) = EASE_9km_row_extract_find ; 
             Peat_ML_SMAP_col_9kmfull_safe_array(counter_peat_ML,1) = EASE_9km_col_extract_find ;

             % EASE_2_0_lat_9km(EASE_9km_row_extract_find,EASE_9km_col_extract_find) ; 
             % EASE_2_0_lon_9km(EASE_9km_row_extract_find,EASE_9km_col_extract_find) ; 


             % save landcover 
             Peat_ML_MODIS_landcover_array(counter,1) = MODIS_landcover_keep ; 
             % Peat_ML_Koepp_G_landcover_array(counter,1) = Koeppen_G_01deg(KoepG_row,KoepG_col) ; 



             % tileslist
             loop_tracker_PeatML(counter_peat_ML,1) = i ; 
             % fileslist
             loop_tracker_PeatML(counter_peat_ML,2) = j ;   
             % burn count
             loop_tracker_PeatML(counter_peat_ML,3) = burn_count ;   


              counter_peat_ML = counter_peat_ML +1 
              

             if counter_peat_ML == 25000000
                 return
             end

         end



     end


end
 i
end




% cut all to current counter value. Or maybe even shorter to the end of
% last tile

mask_safe_Peat =  isnan(loop_tracker(:,1)) |  loop_tracker(:,1) > 170 ; 
mask_safe_Peat_ML = isnan(loop_tracker_PeatML(:,1)) |  loop_tracker_PeatML(:,1) > 170 ; 


% mask_safe_Peat =  isnan(loop_tracker(:,1)) ; 
% mask_safe_Peat_ML = isnan(loop_tracker_PeatML(:,1))  ; 




SMAP_row_safe_array(mask_safe_Peat,:) = [] ; 
SMAP_col_safe_array(mask_safe_Peat,:) = [] ; 
SMAP_row_9km_safe_array(mask_safe_Peat,:) = [] ; 
SMAP_col_9km_safe_array(mask_safe_Peat,:) = [] ; 
EASE_lon_safe_array(mask_safe_Peat,:) = [] ; 
EASE_lat_safe_array(mask_safe_Peat,:) = [] ; 
Burn_date_safe_array(mask_safe_Peat,:) = [] ; 
MOD_lat_safe_array(mask_safe_Peat,:) = [] ; 
MOD_lon_safe_array(mask_safe_Peat,:) = [] ; 
MOD_peat_burn_peat_perc_array(mask_safe_Peat,:) = [] ; 
loop_tracker(mask_safe_Peat,:) = [] ; 
MODIS_landcover_array(mask_safe_Peat,:) = [] ; 


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_safe_array_final','SMAP_row_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_safe_array_final','SMAP_col_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_9km_safe_array_final','SMAP_row_9km_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_9km_safe_array_final','SMAP_col_9km_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\EASE_lat_safe_array_final','EASE_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\EASE_lon_safe_array_final','EASE_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_final','Burn_date_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final','MOD_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final','MOD_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_peat_burn_peat_perc_array_final','MOD_peat_burn_peat_perc_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\loop_tracker_final','loop_tracker','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MODIS_landcover_array','MODIS_landcover_array','-v7.3')




Peat_ML_row_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_col_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_row_full_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_col_full_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_lat_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_lon_safe_array(mask_safe_Peat_ML,:) = [] ;
Peat_ML_Burn_date_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_MOD_lat_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_MOD_lon_safe_array(mask_safe_Peat_ML,:) = [] ;
Peart_ML_peat_burn_peat_perc_array(mask_safe_Peat_ML,:) = [] ; 
loop_tracker_PeatML(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_MODIS_landcover_array(mask_safe_Peat_ML,:) = [] ; 


Peat_ML_SMAP_row_9kmfull_safe_array(mask_safe_Peat_ML,:) = [] ; 
Peat_ML_SMAP_col_9kmfull_safe_array(mask_safe_Peat_ML,:) = [] ; 

save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_safe_array_final','Peat_ML_row_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_safe_array_final','Peat_ML_col_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_full_safe_array_final','Peat_ML_row_full_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_full_safe_array_final','Peat_ML_col_full_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lat_safe_array_final','Peat_ML_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lon_safe_array_final','Peat_ML_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final','Peat_ML_Burn_date_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final','Peat_ML_MOD_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final','Peat_ML_MOD_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peart_ML_peat_burn_peat_perc_array_final','Peart_ML_peat_burn_peat_perc_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\loop_tracker_PeatML_final','loop_tracker_PeatML','-v7.3')

save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_row_9kmfull_safe_array','Peat_ML_SMAP_row_9kmfull_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_col_9kmfull_safe_array','Peat_ML_SMAP_col_9kmfull_safe_array','-v7.3')

save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MODIS_landcover_array','Peat_ML_MODIS_landcover_array','-v7.3')



% imagesc(peat_percent_EASE_9km) ; hold on
% plot(Peat_ML_SMAP_col_9kmfull_safe_array(1:10000),Peat_ML_SMAP_row_9kmfull_safe_array(1:10000),'or')





load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\loop_tracker_PeatML_03')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\loop_tracker_03')


loop_tracker_PeatML(end,:)
loop_tracker(end,:)



%% stitch together the data from the previous step
clear

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')




SMAP_row_safe_array_01 = matfile('SMAP_row_safe_array') ; 
SMAP_col_safe_array_01 = matfile('SMAP_col_safe_array');
SMAP_row_9km_safe_array_01 = matfile('SMAP_row_9km_safe_array') ;
SMAP_col_9km_safe_array_01 = matfile('SMAP_col_9km_safe_array') ;
EASE_lat_safe_array_01 = matfile('EASE_lat_safe_array') ;
EASE_lon_safe_array_01 = matfile('EASE_lon_safe_array') ;
Burn_date_safe_array_01 = matfile('Burn_date_safe_array') ;
MOD_lat_safe_array_01 = matfile('MOD_lat_safe_array') ;
MOD_lon_safe_array_01 = matfile('MOD_lon_safe_array') ;
MOD_peat_burn_peat_perc_array_01 = matfile('MOD_peat_burn_peat_perc_array') ;
loop_tracker_01 = matfile('loop_tracker') ;


SMAP_row_safe_array_02 = matfile('SMAP_row_safe_array_02') ; 
SMAP_col_safe_array_02 = matfile('SMAP_col_safe_array_02');
SMAP_row_9km_safe_array_02 = matfile('SMAP_row_9km_safe_array_02') ;
SMAP_col_9km_safe_array_02 = matfile('SMAP_col_9km_safe_array_02') ;
EASE_lat_safe_array_02 = matfile('EASE_lat_safe_array_02') ;
EASE_lon_safe_array_02 = matfile('EASE_lon_safe_array_02') ;
Burn_date_safe_array_02 = matfile('Burn_date_safe_array_02') ;
MOD_lat_safe_array_02 = matfile('MOD_lat_safe_array_02') ;
MOD_lon_safe_array_02 = matfile('MOD_lon_safe_array_02') ;
MOD_peat_burn_peat_perc_array_02 = matfile('MOD_peat_burn_peat_perc_array_02') ;
loop_tracker_02 = matfile('loop_tracker_02') ;

SMAP_row_safe_array_03 = matfile('SMAP_row_safe_array_03') ; 
SMAP_col_safe_array_03 = matfile('SMAP_col_safe_array_03');
SMAP_row_9km_safe_array_03 = matfile('SMAP_row_9km_safe_array_03') ;
SMAP_col_9km_safe_array_03 = matfile('SMAP_col_9km_safe_array_03') ;
EASE_lat_safe_array_03 = matfile('EASE_lat_safe_array_03') ;
EASE_lon_safe_array_03 = matfile('EASE_lon_safe_array_03') ;
Burn_date_safe_array_03 = matfile('Burn_date_safe_array_03') ;
MOD_lat_safe_array_03 = matfile('MOD_lat_safe_array_03') ;
MOD_lon_safe_array_03 = matfile('MOD_lon_safe_array_03') ;
MOD_peat_burn_peat_perc_array_03 = matfile('MOD_peat_burn_peat_perc_array_03') ;
loop_tracker_03 = matfile('loop_tracker_03') ;

SMAP_row_safe_array_04 = matfile('SMAP_row_safe_array_04') ; 
SMAP_col_safe_array_04 = matfile('SMAP_col_safe_array_04');
SMAP_row_9km_safe_array_04 = matfile('SMAP_row_9km_safe_array_04') ;
SMAP_col_9km_safe_array_04 = matfile('SMAP_col_9km_safe_array_04') ;
EASE_lat_safe_array_04 = matfile('EASE_lat_safe_array_04') ;
EASE_lon_safe_array_04 = matfile('EASE_lon_safe_array_04') ;
Burn_date_safe_array_04 = matfile('Burn_date_safe_array_04') ;
MOD_lat_safe_array_04 = matfile('MOD_lat_safe_array_04') ;
MOD_lon_safe_array_04 = matfile('MOD_lon_safe_array_04') ;
MOD_peat_burn_peat_perc_array_04 = matfile('MOD_peat_burn_peat_perc_array_04') ;
loop_tracker_04 = matfile('loop_tracker_04') ;


% vertcat into one file 

SMAP_row_safe_array = vertcat(SMAP_row_safe_array_01.SMAP_row_safe_array,...
    SMAP_row_safe_array_02.SMAP_row_safe_array,SMAP_row_safe_array_03.SMAP_row_safe_array, ...
    SMAP_row_safe_array_04.SMAP_row_safe_array) ; 

SMAP_col_safe_array = vertcat(SMAP_col_safe_array_01.SMAP_col_safe_array,...
    SMAP_col_safe_array_02.SMAP_col_safe_array,SMAP_col_safe_array_03.SMAP_col_safe_array, ...
    SMAP_col_safe_array_04.SMAP_col_safe_array) ; 

SMAP_row_9km_safe_array = vertcat(SMAP_row_9km_safe_array_01.SMAP_row_9km_safe_array,...
    SMAP_row_9km_safe_array_02.SMAP_row_9km_safe_array,SMAP_row_9km_safe_array_03.SMAP_row_9km_safe_array, ...
    SMAP_row_9km_safe_array_04.SMAP_row_9km_safe_array) ; 

SMAP_col_9km_safe_array = vertcat(SMAP_col_9km_safe_array_01.SMAP_col_9km_safe_array,...
    SMAP_col_9km_safe_array_02.SMAP_col_9km_safe_array,SMAP_col_9km_safe_array_03.SMAP_col_9km_safe_array, ...
    SMAP_col_9km_safe_array_04.SMAP_col_9km_safe_array) ; 


EASE_lat_safe_array = vertcat(EASE_lat_safe_array_01.EASE_lat_safe_array,...
    EASE_lat_safe_array_02.EASE_lat_safe_array,EASE_lat_safe_array_03.EASE_lat_safe_array, ...
    EASE_lat_safe_array_04.EASE_lat_safe_array) ; 

EASE_lon_safe_array = vertcat(EASE_lon_safe_array_01.EASE_lon_safe_array,...
    EASE_lon_safe_array_02.EASE_lon_safe_array,EASE_lon_safe_array_03.EASE_lon_safe_array, ...
    EASE_lon_safe_array_04.EASE_lon_safe_array) ; 


Burn_date_safe_array = vertcat(Burn_date_safe_array_01.Burn_date_safe_array,...
    Burn_date_safe_array_02.Burn_date_safe_array,Burn_date_safe_array_03.Burn_date_safe_array, ...
    Burn_date_safe_array_04.Burn_date_safe_array) ; 


MOD_lat_safe_array = vertcat(MOD_lat_safe_array_01.MOD_lat_safe_array,...
    MOD_lat_safe_array_02.MOD_lat_safe_array,MOD_lat_safe_array_03.MOD_lat_safe_array, ...
    MOD_lat_safe_array_04.MOD_lat_safe_array) ; 

MOD_lon_safe_array = vertcat(MOD_lon_safe_array_01.MOD_lon_safe_array,...
    MOD_lon_safe_array_02.MOD_lon_safe_array,MOD_lon_safe_array_03.MOD_lon_safe_array, ...
    MOD_lon_safe_array_04.MOD_lon_safe_array) ; 

MOD_peat_burn_peat_perc_array = vertcat(MOD_peat_burn_peat_perc_array_01.MOD_peat_burn_peat_perc_array,...
    MOD_peat_burn_peat_perc_array_02.MOD_peat_burn_peat_perc_array,MOD_peat_burn_peat_perc_array_03.MOD_peat_burn_peat_perc_array, ...
    MOD_peat_burn_peat_perc_array_04.MOD_peat_burn_peat_perc_array) ; 


loop_tracker = vertcat(loop_tracker_01.loop_tracker,...
    loop_tracker_02.loop_tracker,loop_tracker_03.loop_tracker, ...
    loop_tracker_04.loop_tracker) ; 


Burn_date_safe_array = datetime(Burn_date_safe_array) ; 


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_safe_array','SMAP_row_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_safe_array','SMAP_col_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_9km_safe_array','SMAP_row_9km_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_9km_safe_array','SMAP_col_9km_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\EASE_lat_safe_array','EASE_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\EASE_lon_safe_array','EASE_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_full','Burn_date_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_full','MOD_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_full','MOD_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_peat_burn_peat_perc_array_full','MOD_peat_burn_peat_perc_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\loop_tracker_full','loop_tracker','-v7.3')



%% stitch together peat ML


% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_safe_array_04','Peat_ML_row_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_safe_array_04','Peat_ML_col_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_full_safe_array_04','Peat_ML_row_full_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_full_safe_array_04','Peat_ML_col_full_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lat_safe_array_04','Peat_ML_lat_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lon_safe_array_04','Peat_ML_lon_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_04','Peat_ML_Burn_date_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_04','Peat_ML_MOD_lat_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_04','Peat_ML_MOD_lon_safe_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peart_ML_peat_burn_peat_perc_array_04','Peart_ML_peat_burn_peat_perc_array','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\loop_tracker_PeatML_04','loop_tracker_PeatML','-v7.3')


clear

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')


SMAP_row_safe_array_01 = matfile('Peat_ML_row_safe_array') ; 
SMAP_col_safe_array_01 = matfile('Peat_ML_col_safe_array');
EASE_lat_safe_array_01 = matfile('Peat_ML_lat_safe_array') ;
EASE_lon_safe_array_01 = matfile('Peat_ML_lon_safe_array') ;
SMAP_row_full_safe_array_01 = matfile('Peat_ML_row_full_safe_array') ; 
SMAP_col_full_safe_array_01 = matfile('Peat_ML_col_full_safe_array');
Burn_date_safe_array_01 = matfile('Peat_ML_Burn_date_safe_array') ;
MOD_lat_safe_array_01 = matfile('Peat_ML_MOD_lat_safe_array') ;
MOD_lon_safe_array_01 = matfile('Peat_ML_MOD_lon_safe_array') ;
MOD_peat_burn_peat_perc_array_01 = matfile('Peart_ML_peat_burn_peat_perc_array') ;
loop_tracker_01 = matfile('loop_tracker_PeatML') ;

SMAP_row_safe_array_02 = matfile('Peat_ML_row_safe_array_02') ; 
SMAP_col_safe_array_02 = matfile('Peat_ML_col_safe_array_02');
EASE_lat_safe_array_02 = matfile('Peat_ML_lat_safe_array_02') ;
EASE_lon_safe_array_02 = matfile('Peat_ML_lon_safe_array_02') ;
SMAP_row_full_safe_array_02 = matfile('Peat_ML_row_full_safe_array_02') ; 
SMAP_col_full_safe_array_02 = matfile('Peat_ML_col_full_safe_array_02');
Burn_date_safe_array_02 = matfile('Peat_ML_Burn_date_safe_array_02') ;
MOD_lat_safe_array_02 = matfile('Peat_ML_MOD_lat_safe_array_02') ;
MOD_lon_safe_array_02 = matfile('Peat_ML_MOD_lon_safe_array_02') ;
MOD_peat_burn_peat_perc_array_02 = matfile('Peart_ML_peat_burn_peat_perc_array_02') ;
loop_tracker_02 = matfile('loop_tracker_PeatML_02') ;

SMAP_row_safe_array_03 = matfile('Peat_ML_row_safe_array_03') ; 
SMAP_col_safe_array_03 = matfile('Peat_ML_col_safe_array_03');
EASE_lat_safe_array_03 = matfile('Peat_ML_lat_safe_array_03') ;
EASE_lon_safe_array_03 = matfile('Peat_ML_lon_safe_array_03') ;
SMAP_row_full_safe_array_03 = matfile('Peat_ML_row_full_safe_array_03') ; 
SMAP_col_full_safe_array_03 = matfile('Peat_ML_col_full_safe_array_03');
Burn_date_safe_array_03 = matfile('Peat_ML_Burn_date_safe_array_03') ;                                
MOD_lat_safe_array_03 = matfile('Peat_ML_MOD_lat_safe_array_03') ;
MOD_lon_safe_array_03 = matfile('Peat_ML_MOD_lon_safe_array_03') ;
MOD_peat_burn_peat_perc_array_03 = matfile('Peart_ML_peat_burn_peat_perc_array_03') ;
loop_tracker_03 = matfile('loop_tracker_PeatML_03') ;

SMAP_row_safe_array_04 = matfile('Peat_ML_row_safe_array_04') ; 
SMAP_col_safe_array_04 = matfile('Peat_ML_col_safe_array_04');
EASE_lat_safe_array_04 = matfile('Peat_ML_lat_safe_array_04') ;
EASE_lon_safe_array_04 = matfile('Peat_ML_lon_safe_array_04') ;
SMAP_row_full_safe_array_04 = matfile('Peat_ML_row_full_safe_array_04') ; 
SMAP_col_full_safe_array_04 = matfile('Peat_ML_col_full_safe_array_04');
Burn_date_safe_array_04 = matfile('Peat_ML_Burn_date_safe_array_04') ;
MOD_lat_safe_array_04 = matfile('Peat_ML_MOD_lat_safe_array_04') ;
MOD_lon_safe_array_04 = matfile('Peat_ML_MOD_lon_safe_array_04') ;
MOD_peat_burn_peat_perc_array_04 = matfile('Peart_ML_peat_burn_peat_perc_array_04') ;
loop_tracker_04 = matfile('loop_tracker_PeatML_04') ;




Peat_ML_row_safe_array = vertcat(SMAP_row_safe_array_01.Peat_ML_row_safe_array,...
    SMAP_row_safe_array_02.Peat_ML_row_safe_array,SMAP_row_safe_array_03.Peat_ML_row_safe_array, ...
    SMAP_row_safe_array_04.Peat_ML_row_safe_array) ; 

Peat_ML_col_safe_array = vertcat(SMAP_col_safe_array_01.Peat_ML_col_safe_array,...
    SMAP_col_safe_array_02.Peat_ML_col_safe_array,SMAP_col_safe_array_03.Peat_ML_col_safe_array, ...
    SMAP_col_safe_array_04.Peat_ML_col_safe_array) ; 


SMAP_row_full_safe_array = vertcat(SMAP_row_full_safe_array_01.Peat_ML_row_full_safe_array,...
    SMAP_row_full_safe_array_02.Peat_ML_row_full_safe_array,SMAP_row_full_safe_array_03.Peat_ML_row_full_safe_array, ...
    SMAP_row_full_safe_array_04.Peat_ML_row_full_safe_array) ; 

SMAP_col_full_safe_array = vertcat(SMAP_col_full_safe_array_01.Peat_ML_col_full_safe_array,...
    SMAP_col_full_safe_array_02.Peat_ML_col_full_safe_array,SMAP_col_full_safe_array_03.Peat_ML_col_full_safe_array, ...
    SMAP_col_full_safe_array_04.Peat_ML_col_full_safe_array) ; 


Peat_ML_lat_safe_array = vertcat(EASE_lat_safe_array_01.Peat_ML_lat_safe_array,...
    EASE_lat_safe_array_02.Peat_ML_lat_safe_array,EASE_lat_safe_array_03.Peat_ML_lat_safe_array, ...
    EASE_lat_safe_array_04.Peat_ML_lat_safe_array) ; 

Peat_ML_lon_safe_array = vertcat(EASE_lon_safe_array_01.Peat_ML_lon_safe_array,...
    EASE_lon_safe_array_02.Peat_ML_lon_safe_array,EASE_lon_safe_array_03.Peat_ML_lon_safe_array, ...
    EASE_lon_safe_array_04.Peat_ML_lon_safe_array) ; 


Peat_ML_Burn_date_safe_array = vertcat(Burn_date_safe_array_01.Peat_ML_Burn_date_safe_array,...
    Burn_date_safe_array_02.Peat_ML_Burn_date_safe_array,Burn_date_safe_array_03.Peat_ML_Burn_date_safe_array, ...
    Burn_date_safe_array_04.Peat_ML_Burn_date_safe_array) ; 


Peat_ML_MOD_lat_safe_array = vertcat(MOD_lat_safe_array_01.Peat_ML_MOD_lat_safe_array,...
    MOD_lat_safe_array_02.Peat_ML_MOD_lat_safe_array,MOD_lat_safe_array_03.Peat_ML_MOD_lat_safe_array, ...
    MOD_lat_safe_array_04.Peat_ML_MOD_lat_safe_array) ; 

Peat_ML_MOD_lon_safe_array = vertcat(MOD_lon_safe_array_01.Peat_ML_MOD_lon_safe_array,...
    MOD_lon_safe_array_02.Peat_ML_MOD_lon_safe_array,MOD_lon_safe_array_03.Peat_ML_MOD_lon_safe_array, ...
    MOD_lon_safe_array_04.Peat_ML_MOD_lon_safe_array) ; 

Peat_ML_MOD_peat_burn_peat_perc_array = vertcat(MOD_peat_burn_peat_perc_array_01.Peart_ML_peat_burn_peat_perc_array,...
    MOD_peat_burn_peat_perc_array_02.Peart_ML_peat_burn_peat_perc_array,MOD_peat_burn_peat_perc_array_03.Peart_ML_peat_burn_peat_perc_array, ...
    MOD_peat_burn_peat_perc_array_04.Peart_ML_peat_burn_peat_perc_array) ; 


Peat_ML_loop_tracker = vertcat(loop_tracker_01.loop_tracker_PeatML,...
    loop_tracker_02.loop_tracker_PeatML,loop_tracker_03.loop_tracker_PeatML, ...
    loop_tracker_04.loop_tracker_PeatML) ; 



save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_safe_array','Peat_ML_row_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_safe_array','Peat_ML_col_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_full_safe_array','SMAP_row_full_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_full_safe_array','SMAP_col_full_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lat_safe_array','Peat_ML_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lon_safe_array','Peat_ML_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array','Peat_ML_Burn_date_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array','Peat_ML_MOD_lat_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array','Peat_ML_MOD_lon_safe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_peat_burn_peat_perc_array','Peat_ML_MOD_peat_burn_peat_perc_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_loop_tracker','Peat_ML_loop_tracker','-v7.3')

Burn_date_safe_array

Peat_ML_Burn_date_safe_array = datetime(Peat_ML_Burn_date_safe_array) ; 




% plot(Peat_ML_MOD_lon_safe_array,Peat_ML_MOD_lat_safe_array,'o')



load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_full')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_full')
% figure
% plot(MOD_lon_safe_array,MOD_lat_safe_array,'ro')








%% build an eventslist with temporal counting of fire events within individual SMAP pixels DO both for Peat ML and other product

clear

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_full_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_full_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lat_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lon_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_9km_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_9km_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\EASE_lat_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\EASE_lon_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_full')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_full')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_full')



% plot(EASE_lon_safe_array,EASE_lat_safe_array,'o')
% hold on
% plot(MOD_lon_safe_array,MOD_lat_safe_array,'o')
% 
% 
% plot(Peat_ML_lon_safe_array,Peat_ML_lat_safe_array,'o')
% hold on
% plot(Peat_ML_MOD_lon_safe_array,Peat_ML_MOD_lat_safe_array,'o')



% find unique SMAP row and col pixels wit burns
[SMAP_rowcol_9km_unique, ia, ib] = unique([SMAP_row_9km_safe_array SMAP_col_9km_safe_array],'rows') ; 
 SMAP_latlon_9km_unique = [EASE_lat_safe_array(ia) EASE_lon_safe_array(ia)] ; 

[PML_SMAP_rowcol_9km_unique, ia, ib] = unique([SMAP_row_full_safe_array SMAP_col_full_safe_array],'rows') ; 
 PML_SMAP_latlon_9km_unique = [Peat_ML_lat_safe_array(ia) Peat_ML_lon_safe_array(ia)] ; 


% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_rowcol_9km_unique','SMAP_rowcol_9km_unique','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_latlon_9km_unique','SMAP_latlon_9km_unique','-v7.3')
% 
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_rowcol_9km_unique','PML_SMAP_rowcol_9km_unique','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_latlon_9km_unique','PML_SMAP_latlon_9km_unique','-v7.3')




SMAP_peat_eventslist = cell(36053,1) ; 
SMAP_peat_events_distri = cell(36053,1) ; 
SMAP_peat_events_datetime_distri = cell(36053,1) ; 
SMAP_peat_events_rowcol = NaN(36053,2) ; 
SMAP_peat_events_latlon = NaN(36053,2) ; 
pixelcount = 1 ; 

% this is i = 90 with following ys and xs and fire end in repeat fires is
% wrong
% ys = 103 ; xs =   688 ; 

% find(SMAP_rowcol_9km_unique(:,1) == 103 & SMAP_rowcol_9km_unique(:,2) == 688)

% i = 308 for repeat burn
for i = 1:size(SMAP_rowcol_9km_unique,1)

    % find rowcol and latlon for each burned pixel
    SMAP_rowcol_9km_unique_cur = SMAP_rowcol_9km_unique(i,:) ; 
    SMAP_latlon_9km_unique_cur = SMAP_latlon_9km_unique(i,:) ; 

    % search in all data for all detections of this pixel

    cur_pixel_extract =  SMAP_row_9km_safe_array == SMAP_rowcol_9km_unique_cur(:,1) & ...
                         SMAP_col_9km_safe_array == SMAP_rowcol_9km_unique_cur(:,2) ; 




    Burn_date_safe_extract = Burn_date_safe_array(cur_pixel_extract) ; 
    Burn_date_safe_extract = sort(Burn_date_safe_extract) ; 
    Burn_date_safe_extract_diff = diff(Burn_date_safe_extract) ; 
    Burn_date_safe_extract_diff = days(Burn_date_safe_extract_diff) ; 




    % probably need to loop through sorted burn dates? Detect individual
    % fires
    event_count = 0 ; 
    event_count_dist = NaN(1,700) ; 
    event_count_datetime = NaT(1,700) ;        
    event_count_dist(:) = 0 ; 
    event_count_dist_col = 1 ; 

    eventslist = table() ;
    events_fire_distribution = table() ; 
    events_fire_datetimes = table() ; 
  
   




   for j = 1:length(Burn_date_safe_extract_diff)
       
       % if next fire day is <5 away and not end of fire detections
       if Burn_date_safe_extract_diff(j) < 5 && j < length(Burn_date_safe_extract_diff)
           
           % if not in an event already start new
           if event_count == 0
                 event_start = Burn_date_safe_extract(j)  ;
           end
           event_count = event_count + 1 ;
           event_count_dist(:,event_count_dist_col) = event_count_dist(:,event_count_dist_col) + 1 ;             
           event_count_datetime(:,event_count_dist_col) =  Burn_date_safe_extract(j) ; 
           event_count_dist_col = event_count_dist_col + Burn_date_safe_extract_diff(j) ; 

           continue
             
       else
           % event_count    
           event_end = Burn_date_safe_extract(j) ;
           % return
             
             
           if event_count > 50 
               
               event_end = Burn_date_safe_extract(j) ;
               eventslist = vertcat(eventslist,[table(event_start), table(event_end), table(event_count)]) ; 
               events_fire_distribution = vertcat(events_fire_distribution,table(event_count_dist));
               events_fire_datetimes = vertcat(events_fire_datetimes,table(event_count_datetime));            
           end
               % reset if evet is ended but did surpass threhsolds
               event_count = 0 ;
               event_count_dist_col = 1 ; 
               event_count_dist(:,:) = 0 ; 
               event_count_datetime(:,:) = NaT ;

       end 
   end

   % save outputs into array
   SMAP_peat_eventslist{pixelcount,1} = eventslist ; 
   SMAP_peat_events_distri{pixelcount,1} = events_fire_distribution ; 
   SMAP_peat_events_datetime_distri{pixelcount,1} = events_fire_datetimes ; 
   SMAP_peat_events_rowcol(pixelcount,:) = SMAP_rowcol_9km_unique_cur ;
   SMAP_peat_events_latlon(pixelcount,:) = SMAP_latlon_9km_unique_cur ;

   pixelcount = pixelcount +1 ; 



   i
end



logical_array = NaN(length(SMAP_peat_eventslist),1) ; 

for i = 1:length(SMAP_peat_eventslist)

    dummy = SMAP_peat_eventslist{i,1} ; 

    if size(dummy,2) > 0
        logical_array(i,1) = 1 ; 
    else
        logical_array(i,1) = 0 ;
    end

end


SMAP_peat_eventslist(~logical_array) = [] ; 
SMAP_peat_events_distri(~logical_array) = [] ; 
SMAP_peat_events_datetime_distri(~logical_array) = [] ; 
SMAP_peat_events_rowcol(~logical_array,:) = [] ; 
SMAP_peat_events_latlon(~logical_array,:) = [] ; 



save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_peat_eventslist','SMAP_peat_eventslist','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_peat_events_distri','SMAP_peat_events_distri','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_peat_events_datetime_distri','SMAP_peat_events_datetime_distri','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_peat_events_rowcol','SMAP_peat_events_rowcol','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_peat_events_latlon','SMAP_peat_events_latlon','-v7.3')   ;




%% Eventslist creation for PeatML


clear

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_full_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_full_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lat_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_lon_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array')




[PML_SMAP_rowcol_9km_unique, ia, ib] = unique([SMAP_row_full_safe_array SMAP_col_full_safe_array],'rows') ; 
 PML_SMAP_latlon_9km_unique = [Peat_ML_lat_safe_array(ia) Peat_ML_lon_safe_array(ia)] ; 


% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_rowcol_9km_unique','SMAP_rowcol_9km_unique','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_latlon_9km_unique','SMAP_latlon_9km_unique','-v7.3')
% 
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_rowcol_9km_unique','PML_SMAP_rowcol_9km_unique','-v7.3')
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_latlon_9km_unique','PML_SMAP_latlon_9km_unique','-v7.3')




PML_SMAP_peat_eventslist = cell(36053,1) ; 
PML_SMAP_peat_events_distri = cell(36053,1) ; 
PML_SMAP_peat_events_datetime_distri = cell(36053,1) ; 
PML_SMAP_peat_events_rowcol = NaN(36053,2) ; 
PML_SMAP_peat_events_latlon = NaN(36053,2) ; 
pixelcount = 1 ; 

% this is i = 90 with following ys and xs and fire end in repeat fires is
% wrong
% ys = 103 ; xs =   688 ; 

% find(SMAP_rowcol_9km_unique(:,1) == 103 & SMAP_rowcol_9km_unique(:,2) == 688)

% i = 308 for repeat burn
for i = 1:size(PML_SMAP_rowcol_9km_unique,1)

    % find rowcol and latlon for each burned pixel
    SMAP_rowcol_9km_unique_cur = PML_SMAP_rowcol_9km_unique(i,:) ; 
    SMAP_latlon_9km_unique_cur = PML_SMAP_latlon_9km_unique(i,:) ; 

    % search in all data for all detections of this pixel

    cur_pixel_extract =  SMAP_row_full_safe_array == SMAP_rowcol_9km_unique_cur(:,1) & ...
                         SMAP_col_full_safe_array == SMAP_rowcol_9km_unique_cur(:,2) ; 




    Burn_date_safe_extract = Peat_ML_Burn_date_safe_array(cur_pixel_extract) ; 
    Burn_date_safe_extract = sort(Burn_date_safe_extract) ; 
    Burn_date_safe_extract_diff = diff(Burn_date_safe_extract) ; 
    Burn_date_safe_extract_diff = days(Burn_date_safe_extract_diff) ; 




    % probably need to loop through sorted burn dates? Detect individual
    % fires
    event_count = 0 ; 
    event_count_dist = NaN(1,700) ; 
    event_count_datetime = NaT(1,700) ;        
    event_count_dist(:) = 0 ; 
    event_count_dist_col = 1 ; 

    eventslist = table() ;
    events_fire_distribution = table() ; 
    events_fire_datetimes = table() ; 
  
   




   for j = 1:length(Burn_date_safe_extract_diff)
       
       % if next fire day is <5 away and not end of fire detections
       if Burn_date_safe_extract_diff(j) < 5 && j < length(Burn_date_safe_extract_diff)
           
           % if not in an event already start new
           if event_count == 0
                 event_start = Burn_date_safe_extract(j)  ;
           end
           event_count = event_count + 1 ;
           event_count_dist(:,event_count_dist_col) = event_count_dist(:,event_count_dist_col) + 1 ;             
           event_count_datetime(:,event_count_dist_col) =  Burn_date_safe_extract(j) ; 
           event_count_dist_col = event_count_dist_col + Burn_date_safe_extract_diff(j) ; 

           continue
             
       else
           % event_count    
           event_end = Burn_date_safe_extract(j) ;
           % return
             
             
           if event_count > 50 
               
               event_end = Burn_date_safe_extract(j) ;
               eventslist = vertcat(eventslist,[table(event_start), table(event_end), table(event_count)]) ; 
               events_fire_distribution = vertcat(events_fire_distribution,table(event_count_dist));
               events_fire_datetimes = vertcat(events_fire_datetimes,table(event_count_datetime));            
           end
               % reset if evet is ended but did surpass threhsolds
               event_count = 0 ;
               event_count_dist_col = 1 ; 
               event_count_dist(:,:) = 0 ; 
               event_count_datetime(:,:) = NaT ;

       end 
   end

   % save outputs into array
   PML_SMAP_peat_eventslist{pixelcount,1} = eventslist ; 
   PML_SMAP_peat_events_distri{pixelcount,1} = events_fire_distribution ; 
   PML_SMAP_peat_events_datetime_distri{pixelcount,1} = events_fire_datetimes ; 
   PML_SMAP_peat_events_rowcol(pixelcount,:) = SMAP_rowcol_9km_unique_cur ;
   PML_SMAP_peat_events_latlon(pixelcount,:) = SMAP_latlon_9km_unique_cur ;

   pixelcount = pixelcount +1 ; 



   i
end



logical_array = NaN(length(PML_SMAP_peat_eventslist),1) ; 

for i = 1:length(PML_SMAP_peat_eventslist)

    dummy = PML_SMAP_peat_eventslist{i,1} ; 

    if size(dummy,2) > 0
        logical_array(i,1) = 1 ; 
    else
        logical_array(i,1) = 0 ;
    end

end


PML_SMAP_peat_eventslist(~logical_array) = [] ; 
PML_SMAP_peat_events_distri(~logical_array) = [] ; 
PML_SMAP_peat_events_datetime_distri(~logical_array) = [] ; 
PML_SMAP_peat_events_rowcol(~logical_array,:) = [] ; 
PML_SMAP_peat_events_latlon(~logical_array,:) = [] ; 



save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_peat_eventslist','PML_SMAP_peat_eventslist','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_peat_events_distri','PML_SMAP_peat_events_distri','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_peat_events_datetime_distri','PML_SMAP_peat_events_datetime_distri','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_peat_events_rowcol','PML_SMAP_peat_events_rowcol','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PML_SMAP_peat_events_latlon','PML_SMAP_peat_events_latlon','-v7.3')   ;





%% now match up ancil datasets like the GFED AG and BG TOT as well as landcover data
% do a new loop on the found burned pixels and then calculate distances.
% Maybe also with a match up table?
clear


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\tiles_list_peat_ML_10') ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percent_extract') ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percentage_full_grid','peat_percentage_full_grid')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lon_grid','peat_lon_grid')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lat_grid','peat_lat_grid')

peat_row_grid_index = repmat((1:2160)',[1 4320]) ; 
peat_col_grid_index = repmat((1:4320),[2160 1]) ; 


% load Koeppen Geiger as well for reclassify 
load('F:\koeppen_geiger\processed\Koeppen_G_01deg')   ;
load('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lat')   ;
load('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lon')   ;



% get found lats and lons .. use the final mod lat lons
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final')

% get found lats and lons .. use the final mod lat lons
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final')



% set lat lons NAN for ocean
% Geogrid_Koeppen_G_lat(isnan(Koeppen_G_01deg)) = NaN ; 
% Geogrid_Koeppen_G_lon(isnan(Koeppen_G_01deg)) = NaN ; 


Geogrid_Koeppen_G_lat(1500:end,:) = NaN ; 
Geogrid_Koeppen_G_lon(1500:end,:) = NaN ; 



Peat_ML_Koep_landcover_safe = NaN(size(Peat_ML_MOD_lat_safe_array));


% loop through all tiles with more than 50% peat. I guess we read per tile
% and then extract all 
for i = 1:length(Peat_ML_MOD_lat_safe_array)


    curlat = Peat_ML_MOD_lat_safe_array(i,:) ;
    curlon = Peat_ML_MOD_lon_safe_array(i,:) ;



    distance_lat_array = abs(Geogrid_Koeppen_G_lat(:,1) - curlat) ;
    distance_lon_array = abs(Geogrid_Koeppen_G_lon(1,:) - curlon) ;

    [min_distrow, minrow] = min(distance_lat_array,[],'all') ; 
    [min_distcol, mincol] = min(distance_lon_array,[],'all') ;      

    Peat_ML_Koep_landcover_safe(i,:) = Koeppen_G_01deg(minrow,mincol) ; 


i

end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Koep_landcover_safe','Peat_ML_Koep_landcover_safe','-v7.3')




% same but for non peatml

Koep_landcover_safe = NaN(size(MOD_lat_safe_array));


% loop through all tiles with more than 50% peat. I guess we read per tile
% and then extract all 
for i = 1:length(MOD_lat_safe_array)


    curlat = MOD_lat_safe_array(i,:) ;
    curlon = MOD_lon_safe_array(i,:) ;



    distance_lat_array = abs(Geogrid_Koeppen_G_lat(:,1) - curlat) ;
    distance_lon_array = abs(Geogrid_Koeppen_G_lon(1,:) - curlon) ;

    [min_distrow, minrow] = min(distance_lat_array,[],'all') ; 
    [min_distcol, mincol] = min(distance_lon_array,[],'all') ;      

    Koep_landcover_safe(i,:) = Koeppen_G_01deg(minrow,mincol) ; 


i

end




save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Koep_landcover_safe','Koep_landcover_safe','-v7.3')


% sum(isnan(Koep_landcover_safe))










%% Get SM and match it with fire time. include 14 pre fire fill condition


clear

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM')
load("F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\mvr3_Peat_ML.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\mvr3_noflag.mat")


load("F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Peat_ML_rowcol_unique.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SMAP_rowcol_unique.mat")


load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('SMAP_col_9km_safe_array_final.mat')
load('SMAP_row_9km_safe_array_final.mat')
load('Burn_date_safe_array_final.mat')
Burn_date_safe_array = datetime(Burn_date_safe_array) ; 



load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")




datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;


SM_MTDCA2_fire_safe_p10= NaN(size(SMAP_col_9km_safe_array)) ; 
SM_MTDCA2_fire_dist_to_SM_p10 = NaN(size(SMAP_col_9km_safe_array)) ; 

SM_MTDCA2_fire_safe_p10_PML= NaN(size(Peat_ML_SMAP_col_9kmfull_safe_array)) ; 
SM_MTDCA2_fire_dist_to_SM_p10_PML = NaN(size(Peat_ML_SMAP_col_9kmfull_safe_array)) ; 



SMAP_unique_safer_p10 = NaN(35748,1) ; 
SMAP_unique_safer_p10_PML = NaN(47974,1) ; 


SMAP_rowcol_unique =  [SMAP_row_9km_safe_array, SMAP_col_9km_safe_array] ; 
SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 


for i = 1:length(SMAP_col_9km_safe_array)

    dummy_row = SMAP_row_9km_safe_array(i,:) ; 
    dummy_col = SMAP_col_9km_safe_array(i,:) ; 
    dummy_time = Burn_date_safe_array(i,:) ; 
    time_find = find(dummy_time == datetime_SMAP_10y) ; 

    SM_row_extract = find(dummy_row ==SMAP_rowcol_unique(:,1) &  dummy_col ==SMAP_rowcol_unique(:,2)) ;

    SM_MTDCA2_fire_safe_p10(i,:) = mean(mvr3(SM_row_extract,max(time_find-14,1):time_find),2,'omitnan') ; 
    SM_MTDCA2_fire_dist_to_SM_p10(i,:) = 0 ; 
    SMAP_unique_safer_p10(SM_row_extract,:) = 1 ; 


    i

end



save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10','SM_MTDCA2_fire_safe_p10','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_dist_to_SM_p10','SM_MTDCA2_fire_dist_to_SM_p10','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SMAP_unique_safer_p10','SMAP_unique_safer_p10','-v7.3')   ;




Peat_ML_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
Peat_ML_rowcol_unique = unique(Peat_ML_rowcol_unique,'rows') ; 


for i = 1:length(Peat_ML_SMAP_col_9kmfull_safe_array)

    % Peat ML
    dummy_row = Peat_ML_SMAP_row_9kmfull_safe_array(i,:) ; 
    dummy_col = Peat_ML_SMAP_col_9kmfull_safe_array(i,:) ; 
    dummy_time = Peat_ML_Burn_date_safe_array_final(i,:) ; 
    time_find = find(dummy_time == datetime_SMAP_11y) ; 

    SM_row_extract = find(dummy_row ==Peat_ML_rowcol_unique(:,1) &  dummy_col ==Peat_ML_rowcol_unique(:,2)) ;

    SM_MTDCA2_fire_safe_p10_PML(i,:) = mean(mvr3_Peat_ML(SM_row_extract,max(time_find-14,1):time_find),2,'omitnan') ; 
    SM_MTDCA2_fire_dist_to_SM_p10_PML(i,:) = 0 ; 
    SMAP_unique_safer_p10_PML(SM_row_extract,:) = 1 ; 


    i

end




save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10_PML','SM_MTDCA2_fire_safe_p10_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_dist_to_SM_p10_PML','SM_MTDCA2_fire_dist_to_SM_p10_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SMAP_unique_safer_p10_PML','SMAP_unique_safer_p10_PML','-v7.3')   ;






%% process landcover types


clear


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Koep_landcover_safe')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Koep_landcover_safe')

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MODIS_landcover_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MODIS_landcover_array')


Gfed_500_biomes = NaN(size(MODIS_landcover_array,1),1) ; 
Peat_ML_Gfed_500_biomes = NaN(size(Peat_ML_MODIS_landcover_array,1),1) ; 


for i = 1:length(MODIS_landcover_array)

    dummy_MOD = MODIS_landcover_array(i,:) ; 
    dummy_KoepG = Koep_landcover_safe(i,:) ;  

    % forest boreal
    if ((dummy_MOD >= 1 && dummy_MOD <= 5) || dummy_MOD == 8) && (dummy_KoepG >= 17)
            Gfed_500_biomes(i,:) = 1 ; 
    end
    % sparse boreal forest
    if (dummy_MOD == 6 || dummy_MOD == 7 || dummy_MOD ==9) && (dummy_KoepG >= 17)
            Gfed_500_biomes(i,:) = 2 ; 
    end

    % Tundra 
    if (dummy_MOD == 10 || dummy_MOD == 51) && (dummy_KoepG >= 17)
            Gfed_500_biomes(i,:) = 3 ; 
    end

    % Tropical forest
    if (dummy_MOD >= 1 && dummy_MOD <= 5) && (dummy_KoepG <= 7)
            Gfed_500_biomes(i,:) = 4 ; 
    end

    % Temperate forest
    if (dummy_MOD >= 1 && dummy_MOD <= 5) && (dummy_KoepG >= 8 && dummy_KoepG <= 16)
            Gfed_500_biomes(i,:) = 5 ; 
    end

      % Temperate mosaic
    if (dummy_MOD == 8 || dummy_MOD == 9) && (dummy_KoepG >= 8 && dummy_KoepG <= 16)
            Gfed_500_biomes(i,:) = 6 ; 
    end  


    % Shrubland Tropical 
    if (dummy_MOD == 6 || dummy_MOD == 7) && (dummy_KoepG <= 7)
            Gfed_500_biomes(i,:) = 7 ; 
    end    

    % Shrubland temperate 
    if (dummy_MOD == 6 || dummy_MOD == 7) && (dummy_KoepG >= 8 && dummy_KoepG <= 16)
            Gfed_500_biomes(i,:) = 8 ; 
    end 

    % Grassland temperate 
    if (dummy_MOD == 10) && (dummy_KoepG >= 8 && dummy_KoepG <= 16)
            Gfed_500_biomes(i,:) = 9 ; 
    end  

    % Grassland tropical 
    if (dummy_MOD == 10) && (dummy_KoepG <= 7 )
            Gfed_500_biomes(i,:) = 10 ; 
    end  

    % Savanna woody  
    if (dummy_MOD == 8) && (dummy_KoepG <= 7 )
            Gfed_500_biomes(i,:) = 11 ; 
    end  

    % Savanna open  
    if (dummy_MOD == 9) && (dummy_KoepG <= 7 )
            Peat_ML_Gfed_500_biomes(i,:) = 12 ; 
    end 

    % Croplands tropical    
    if (dummy_MOD == 12 || dummy_MOD == 14) && (dummy_KoepG <= 7 )
            Gfed_500_biomes(i,:) = 13 ; 
    end 

    % Croplands temperate    
    if (dummy_MOD == 12 || dummy_MOD == 14) &&  (dummy_KoepG >= 8 && dummy_KoepG <= 16)
            Gfed_500_biomes(i,:) = 14 ; 
    end 

    % Croplands boreal    
    if (dummy_MOD == 12 || dummy_MOD == 14) &&  (dummy_KoepG >= 17)
            Peat_ML_Gfed_500_biomes(i,:) = 15 ; 
    end 

    % Wetlands
    if (dummy_MOD == 11) 
            Gfed_500_biomes(i,:) = 16 ; 
    end 

    % Urban
    if (dummy_MOD == 13) 
            Gfed_500_biomes(i,:) = 17 ; 
    end 

    % if still nan set to temperate mosaic a generic medium class
    if isnan(Gfed_500_biomes(i,:) )
             Gfed_500_biomes(i,:) = 6 ; 
    end


i
end


sum(isnan(Gfed_500_biomes))
sum(isnan(Peat_ML_Gfed_500_biomes))


save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Gfed_500_biomes','Gfed_500_biomes','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Peat_ML_Gfed_500_biomes','Peat_ML_Gfed_500_biomes','-v7.3')   ;


% Peat_ML_Gfed_500_biomes















%% Now fill NaNs by using GFED 500 mean ecosystem value ..
clear


load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Gfed_500_biomes')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Peat_ML_Gfed_500_biomes')   ;


cd('F:\projects\peat_fire_emissions\data\SM_retrieval')

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_dist_to_SM_p10')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SMAP_unique_safer_p10')   ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_dist_to_SM_p10_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SMAP_unique_safer_p10_PML')   ;


%%%%%%%% DO normal first %%%%%%%%%

classes_options  = unique(Gfed_500_biomes) ; 
classes_SM_means_list = NaN(size(classes_options)) ; 

for i = 1:length(classes_options)
        
    dummy_class = classes_options(i,:) ; 
    classes_SM_means_list(i,:) = mean(SM_MTDCA2_fire_safe_p10(Gfed_500_biomes == dummy_class),'omitnan') ; 

end



for i = 1:length(SM_MTDCA2_fire_safe_p10)

    dummy_class = Gfed_500_biomes(i,:) ; 
    dummy_SM = SM_MTDCA2_fire_safe_p10(i,:) ;

    if isnan(dummy_SM)

       
        SM_MTDCA2_fire_safe_p10(i,:)  = classes_SM_means_list(classes_options == dummy_class) ; 

    end

i

end




% sum(isnan(SM_MTDCA2_fire_safe_p10))


SM_MTDCA2_fire_safe_p10_Gfed_fill = SM_MTDCA2_fire_safe_p10 ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10_Gfed_fill','SM_MTDCA2_fire_safe_p10_Gfed_fill','-v7.3')   ;




%%%%%%%% Peat ML %%%%%%%%%


classes_options  = unique(Peat_ML_Gfed_500_biomes) ; 
classes_SM_means_list = NaN(size(classes_options)) ; 

for i = 1:length(classes_options)
        
    dummy_class = classes_options(i,:) ; 
    classes_SM_means_list(i,:) = mean(SM_MTDCA2_fire_safe_p10_PML(Peat_ML_Gfed_500_biomes == dummy_class),'omitnan') ; 

end



for i = 1:length(SM_MTDCA2_fire_safe_p10_PML)

    dummy_class = Peat_ML_Gfed_500_biomes(i,:) ; 
    dummy_SM = SM_MTDCA2_fire_safe_p10_PML(i,:) ;

    if isnan(dummy_SM)

       
        SM_MTDCA2_fire_safe_p10_PML(i,:)  = classes_SM_means_list(classes_options == dummy_class) ; 

    end

i

end



% sum(isnan(SM_MTDCA2_fire_safe_p10_PML))


SM_MTDCA2_fire_safe_p10_PML_Gfed_fill = SM_MTDCA2_fire_safe_p10_PML ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10_PML_Gfed_fill','SM_MTDCA2_fire_safe_p10_PML_Gfed_fill','-v7.3')   ;







%% AGB processing

clear



% get found lats and lons .. use the final mod lat lons
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final')



load("F:\ABGCD\ESA_CCI\processed\lat_ESA_CCI_AGB.mat")
load("F:\ABGCD\ESA_CCI\processed\lon_ESA_CCI_AGB.mat")


% ------------------------------------------------------------------------
%Load Spawn maps into memory
%------------------------------------------------------------------------

tmp = load( ...
'F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed\AGB_Spawn.mat');

AGB_Spawn = tmp.AGB_Spawn;

tmp = load( ...
'F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed\BGB_Spawn.mat');

BGB_Spawn = tmp.BGB_Spawn;

% ------------------------------------------------------------------------
% Precompute lat/lon indices
% ------------------------------------------------------------------------

lat0 = lat_ESA_CCI_AGB(1);
dlat = lat_ESA_CCI_AGB(2)-lat_ESA_CCI_AGB(1);

lon0 = lon_ESA_CCI_AGB(1);
dlon = lon_ESA_CCI_AGB(2)-lon_ESA_CCI_AGB(1);

lat_index_AGB = round((MOD_lat_safe_array-lat0)/dlat)+1;
lon_index_AGB = round((MOD_lon_safe_array-lon0)/dlon)+1;

lat_index_AGB = max(1,min(length(lat_ESA_CCI_AGB),lat_index_AGB));
lon_index_AGB = max(1,min(length(lon_ESA_CCI_AGB),lon_index_AGB));

% ------------------------------------------------------------------------
% Vectorized Spawn extraction
% ------------------------------------------------------------------------

indLinear = sub2ind(size(AGB_Spawn), ...
                    lat_index_AGB, ...
                    lon_index_AGB);

MOD_burn_AGB_Spawn_before_fire_array = AGB_Spawn(indLinear);

MOD_burn_BGB_Spawn_before_fire_array = BGB_Spawn(indLinear);

% ------------------------------------------------------------------------
% Open AGB files once
% ------------------------------------------------------------------------

nYears = length(list_AGB_files);

AGB_files = cell(nYears,1);
AGB_varnames = cell(nYears,1);

for k=1:nYears

    AGB_files{k} = matfile(list_AGB_files(k));

    vars = who(AGB_files{k});

    AGB_varnames{k} = vars{1};

end

% ------------------------------------------------------------------------
% Year indices
% ------------------------------------------------------------------------
AGB_ESA_CCI_times = 2015:2022 ; 
burn_years = year(Burn_date_safe_array);
agb_years = year(AGB_ESA_CCI_times);

year_index = knnsearch(agb_years(:),burn_years(:));

% ------------------------------------------------------------------------
% Output array
% ------------------------------------------------------------------------

N = length(Burn_date_safe_array);

MOD_burn_AGB_before_fire_array = nan(N,1);

% ------------------------------------------------------------------------
% Process one AGB map at a time
% ------------------------------------------------------------------------

for k=1:nYears

    fprintf('Year %d / %d\n',k,nYears)

    ind = find(year_index==k);

    if isempty(ind)
        continue
    end

    rows = lat_index_AGB(ind);
    cols = lon_index_AGB(ind);

    % Load one AGB map into memory
    tmp = load(list_AGB_files(k));

    fn = fieldnames(tmp);

    AGBmap = tmp.(fn{1});

    % Fill NaNs once for entire map
    AGBmap_fill = fillmissing2(AGBmap,'linear');

    linearInd = sub2ind(size(AGBmap),rows,cols);

    MOD_burn_AGB_before_fire_array(ind) = ...
        AGBmap_fill(linearInd);

end

% ------------------------------------------------------------------------
% Save
% ------------------------------------------------------------------------

save( ...
'F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_before_fire_array',...
'MOD_burn_AGB_before_fire_array','-v7.3')


% sum(isnan(MOD_burn_AGB_Spawn_before_fire_array))
% sum(isnan(MOD_burn_BGB_Spawn_before_fire_array))


% histogram(MOD_burn_AGB_Spawn_before_fire_array )


save( ...
'F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_Spawn_before_fire_array',...
'MOD_burn_AGB_Spawn_before_fire_array','-v7.3')

save( ...
'F:\ABGCD\ESA_CCI\processed\MOD_burn_BGB_Spawn_before_fire_array',...
'MOD_burn_BGB_Spawn_before_fire_array','-v7.3')




load('F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_before_fire_array')




%%%%%%%%%%%%%%%%%%%%%%%% hPeatML   %%%%%%%%%%%%%%%%%%%%%%%% 




clear



% get found lats and lons .. use the final mod lat lons
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final')


load("F:\ABGCD\ESA_CCI\processed\lat_ESA_CCI_AGB.mat")
load("F:\ABGCD\ESA_CCI\processed\lon_ESA_CCI_AGB.mat")


% ------------------------------------------------------------------------
%Load Spawn maps into memory
%------------------------------------------------------------------------

tmp = load( ...
'F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed\AGB_Spawn.mat');

AGB_Spawn = tmp.AGB_Spawn;

tmp = load( ...
'F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed\BGB_Spawn.mat');

BGB_Spawn = tmp.BGB_Spawn;

% ------------------------------------------------------------------------
% Precompute lat/lon indices
% ------------------------------------------------------------------------

lat0 = lat_ESA_CCI_AGB(1);
dlat = lat_ESA_CCI_AGB(2)-lat_ESA_CCI_AGB(1);

lon0 = lon_ESA_CCI_AGB(1);
dlon = lon_ESA_CCI_AGB(2)-lon_ESA_CCI_AGB(1);

lat_index_AGB = round((Peat_ML_MOD_lat_safe_array-lat0)/dlat)+1;
lon_index_AGB = round((Peat_ML_MOD_lon_safe_array-lon0)/dlon)+1;

lat_index_AGB = max(1,min(length(lat_ESA_CCI_AGB),lat_index_AGB));
lon_index_AGB = max(1,min(length(lon_ESA_CCI_AGB),lon_index_AGB));

% ------------------------------------------------------------------------
% Vectorized Spawn extraction
% ------------------------------------------------------------------------

indLinear = sub2ind(size(AGB_Spawn), ...
                    lat_index_AGB, ...
                    lon_index_AGB);

Peat_ML_MOD_burn_AGB_Spawn_before_fire_array = AGB_Spawn(indLinear);

Peat_ML_MOD_burn_BGB_Spawn_before_fire_array = BGB_Spawn(indLinear);

% ------------------------------------------------------------------------
% Open AGB files once
% ------------------------------------------------------------------------
list_AGB_files = string(ls('*AGB_ESA_CCI_100m*') ); 
nYears = length(list_AGB_files);

AGB_files = cell(nYears,1);
AGB_varnames = cell(nYears,1);

for k=1:nYears

    AGB_files{k} = matfile(list_AGB_files(k));

    vars = who(AGB_files{k});

    AGB_varnames{k} = vars{1};

end

% ------------------------------------------------------------------------
% Year indices
% ------------------------------------------------------------------------
AGB_ESA_CCI_times = 2015:2022 ; 
burn_years = year(Peat_ML_Burn_date_safe_array_final);
agb_years = year(AGB_ESA_CCI_times);

year_index = knnsearch(agb_years(:),burn_years(:));

% ------------------------------------------------------------------------
% Output array
% ------------------------------------------------------------------------

N = length(Peat_ML_Burn_date_safe_array_final);

Peat_ML_MOD_burn_AGB_before_fire_array = nan(N,1);

% ------------------------------------------------------------------------
% Process one AGB map at a time
% ------------------------------------------------------------------------

for k=1:nYears

    fprintf('Year %d / %d\n',k,nYears)

    ind = find(year_index==k);

    if isempty(ind)
        continue
    end

    rows = lat_index_AGB(ind);
    cols = lon_index_AGB(ind);

    % Load one AGB map into memory
    tmp = load(list_AGB_files(k));

    fn = fieldnames(tmp);

    AGBmap = tmp.(fn{1});

    % Fill NaNs once for entire map
    AGBmap_fill = fillmissing2(AGBmap,'linear');

    linearInd = sub2ind(size(AGBmap),rows,cols);

    Peat_ML_MOD_burn_AGB_before_fire_array(ind) = ...
        AGBmap_fill(linearInd);

end

% ------------------------------------------------------------------------
% Save
% ------------------------------------------------------------------------

save( ...
'F:\ABGCD\ESA_CCI\processed\Peat_ML_MOD_burn_AGB_before_fire_array',...
'Peat_ML_MOD_burn_AGB_before_fire_array','-v7.3')


save( ...
'F:\ABGCD\ESA_CCI\processed\Peat_ML_MOD_burn_AGB_Spawn_before_fire_array',...
'Peat_ML_MOD_burn_AGB_Spawn_before_fire_array','-v7.3')

save( ...
'F:\ABGCD\ESA_CCI\processed\Peat_ML_MOD_burn_BGB_Spawn_before_fire_array',...
'Peat_ML_MOD_burn_BGB_Spawn_before_fire_array','-v7.3')





% sum(isnan(Peat_ML_MOD_burn_AGB_before_fire_array))
% sum(isnan(Peat_ML_MOD_burn_AGB_Spawn_before_fire_array))
% sum(isnan(Peat_ML_MOD_burn_BGB_Spawn_before_fire_array))


% histogram(Peat_ML_MOD_burn_AGB_before_fire_array )
% histogram(Peat_ML_MOD_burn_AGB_Spawn_before_fire_array )
% histogram(Peat_ML_MOD_burn_BGB_Spawn_before_fire_array )








%% extract Hugelius data for fires

clear
cd('F:\peat_Hugelius\hugelius-2021-1\processed')

load('Histel_fraction.mat')
load('Histel_lat.mat')
load('Histel_lon.mat')
load('Peat_depthHug_cm.mat')
load('SOC_hg_per_m2_Hug.mat')



load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final')



load('F:\peat_stock\processed\Peatgrids_thickness_cm')  ;
load('F:\peat_stock\processed\Peatgrids_lat')     ;
load('F:\peat_stock\processed\Peatgrids_lon')   ;


% histogram(Peatgrids_thickness_cm) ; hold on
% histogram(Peat_depthHug_cm)

% load('F:\peat_stock\processed\MOD_burn_Peatgrids_C_stock_before_fire_array.mat')
% load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')
% load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')


Hugelius_Peatgrids_thickness_cm_before_fire_array = NaN(size(Peat_ML_MOD_lat_safe_array)) ; 
Hugelius_SOC_before_fire_array = NaN(size(Peat_ML_MOD_lat_safe_array)) ; 


for i = 1:length(Peat_ML_Burn_date_safe_array_final)

    dummy_date = Peat_ML_Burn_date_safe_array_final(i,:) ; 
    dummy_lat_MOD = Peat_ML_MOD_lat_safe_array(i,:) ; 
    dummy_lon_MOD = Peat_ML_MOD_lon_safe_array(i,:) ; 

    if dummy_lat_MOD < min(Histel_lat(:))
        continue
    end




    % hugelius
    [M_lat, lat_index_hugelius] = min(abs(dummy_lat_MOD - Histel_lat(:,1))) ; 
    [M_lon, lon_index_hugelius] = min(abs(dummy_lon_MOD - Histel_lon(1,:))) ; 

    % imagesc(Peat_depthHug_cm)
    % hold on ; 
    % plot(lon_index_hugelius,lat_index_hugelius,'ro')

   % hugelius dataset has 0.1° steps
    total_dist = M_lat + M_lon ; 

    if total_dist > 10 
        continue
    end

    SOC_val_Hug = SOC_hg_per_m2_Hug(lat_index_hugelius,lon_index_hugelius) ;  
    peat_thick_val = Peat_depthHug_cm(lat_index_hugelius,lon_index_hugelius) ; 
    thickness_val = peat_thick_val ; 


    if isnan(peat_thick_val)
        
        for j = 1:60


            indices1 = lat_index_hugelius-j:lat_index_hugelius+j ;
            indices2 = lon_index_hugelius-j:lon_index_hugelius+j ;

            indices1(indices1 > 813) = [] ; 
            indices2(indices2 > 3600) = [] ; 

            thickness_buffer = Peat_depthHug_cm(indices1,indices2) ;
            SOC_buffer =  SOC_hg_per_m2_Hug(indices1,indices2) ;

            if sum(~isnan(thickness_buffer(:))) >= 10

                thickness_val = mean(thickness_buffer(:),'omitnan') ; 
                SOC_val_Hug = mean(SOC_buffer(:),'omitnan') ;                 


                break
            end

        end       

    end


    Hugelius_Peatgrids_thickness_cm_before_fire_array(i,:) = thickness_val ;
    Hugelius_SOC_before_fire_array(i,:) = SOC_val_Hug ;    


i
end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Hugelius_Peatgrids_thickness_cm_before_fire_array','Hugelius_Peatgrids_thickness_cm_before_fire_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Hugelius_SOC_before_fire_array','Hugelius_SOC_before_fire_array','-v7.3')   ;



% sum(isnan(Hugelius_SOC_before_fire_array))
% sum(isnan(Hugelius_Peatgrids_thickness_cm_before_fire_array))


%%%%%%%%%%%%%%%%%%%% here for non peat ml %%%%%%%%%%%%%%%%%%%5555


clear
cd('F:\peat_Hugelius\hugelius-2021-1\processed')

load('Histel_fraction.mat')
load('Histel_lat.mat')
load('Histel_lon.mat')
load('Peat_depthHug_cm.mat')
load('SOC_hg_per_m2_Hug.mat')



load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_final')



load('F:\peat_stock\processed\Peatgrids_thickness_cm')  ;
load('F:\peat_stock\processed\Peatgrids_lat')     ;
load('F:\peat_stock\processed\Peatgrids_lon')   ;


% histogram(Peatgrids_thickness_cm) ; hold on
% histogram(Peat_depthHug_cm)

% load('F:\peat_stock\processed\MOD_burn_Peatgrids_C_stock_before_fire_array.mat')
% load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')
% load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')


Hugelius_Peatgrids_thickness_cm_before_fire_array = NaN(size(MOD_lat_safe_array)) ; 
Hugelius_SOC_before_fire_array = NaN(size(MOD_lat_safe_array)) ; 


for i = 1:length(Burn_date_safe_array)

    dummy_date = Burn_date_safe_array(i,:) ; 
    dummy_lat_MOD = MOD_lat_safe_array(i,:) ; 
    dummy_lon_MOD = MOD_lon_safe_array(i,:) ; 

    if dummy_lat_MOD < min(Histel_lat(:))
        continue
    end




    % hugelius
    [M_lat, lat_index_hugelius] = min(abs(dummy_lat_MOD - Histel_lat(:,1))) ; 
    [M_lon, lon_index_hugelius] = min(abs(dummy_lon_MOD - Histel_lon(1,:))) ; 

    % imagesc(Peat_depthHug_cm)
    % hold on ; 
    % plot(lon_index_hugelius,lat_index_hugelius,'ro')

   % hugelius dataset has 0.1° steps
    total_dist = M_lat + M_lon ; 

    if total_dist > 10 
        continue
    end

    SOC_val_Hug = SOC_hg_per_m2_Hug(lat_index_hugelius,lon_index_hugelius) ;  
    peat_thick_val = Peat_depthHug_cm(lat_index_hugelius,lon_index_hugelius) ; 
    thickness_val = peat_thick_val ; 


    if isnan(peat_thick_val)
        
        for j = 1:60


            indices1 = lat_index_hugelius-j:lat_index_hugelius+j ;
            indices2 = lon_index_hugelius-j:lon_index_hugelius+j ;

            indices1(indices1 > 813) = [] ; 
            indices2(indices2 > 3600) = [] ; 

            thickness_buffer = Peat_depthHug_cm(indices1,indices2) ;
            SOC_buffer =  SOC_hg_per_m2_Hug(indices1,indices2) ;

            if sum(~isnan(thickness_buffer(:))) >= 10

                thickness_val = mean(thickness_buffer(:),'omitnan') ; 
                SOC_val_Hug = mean(SOC_buffer(:),'omitnan') ;                 


                break
            end

        end       

    end


    Hugelius_Peatgrids_thickness_cm_before_fire_array(i,:) = thickness_val ;
    Hugelius_SOC_before_fire_array(i,:) = SOC_val_Hug ;    


i
end




save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Hugelius_Peatgrids_thickness_cm_before_fire_array','Hugelius_Peatgrids_thickness_cm_before_fire_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Hugelius_SOC_before_fire_array','Hugelius_SOC_before_fire_array','-v7.3')   ;



% sum(isnan(Hugelius_SOC_before_fire_array))
% sum(isnan(Hugelius_Peatgrids_thickness_cm_before_fire_array))













%% Before GFED get list of MODIS tiles with > 10% peat

clear


load('F:\MODIS\MCD_peat\ancil\fileslist_all_h_all_v','fileslist_all_h_all_v') ;
load('F:\peat_fraction\peat_percent_EASE_9km','peat_percent_EASE_9km') ; 
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')


cd('F:\MODIS\MCD64A1_v061_BA_monthly')
testinfo = hdfinfo(fileslist_all_h_all_v(1)) ; 


cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 
%MODIS_tiles_coordinates = table2array(MODIS_tiles_coordinates) ; 
%  iv,  ih,    lon_min,    lon_max,   lat_min,   lat_max

% MODIS_tiles_coordinates(MODIS_tiles_coordinates == -99) = NaN ; 
% MODIS_tiles_coordinates(MODIS_tiles_coordinates == -999) = NaN ; 


tiles_list_peat_10 = string() ; 

counter = 1 ; 
for i = 1:length(fileslist_all_h_all_v)

dummy_filename = char(fileslist_all_h_all_v(i)) ; 
dummy_filename = dummy_filename(18:23) ;
horz_tile_number = dummy_filename(2:3) ; 
vert_tile_number = dummy_filename(5:6) ; 


extract = MODIS_tiles_coordinates.iv == str2double(vert_tile_number) & ...
    MODIS_tiles_coordinates.ih == str2double(horz_tile_number) ; 


lon_min_dummy = MODIS_tiles_coordinates.lon_min(extract) ; 
lon_max_dummy = MODIS_tiles_coordinates.lon_max(extract) ; 
lat_min_dummy = MODIS_tiles_coordinates.lat_min(extract) ; 
lat_max_dummy = MODIS_tiles_coordinates.lat_max(extract) ; 


% now find SMAP Ease pixels within these boundaries
extract = EASE_2_0_lat_9km > lat_min_dummy & EASE_2_0_lat_9km < lat_max_dummy & ...
    EASE_2_0_lon_9km > lon_min_dummy & EASE_2_0_lon_9km < lon_max_dummy ; 


% now extract peat percentage in this area keep 2 D so we can see
peat_percent_extract = peat_percent_EASE_9km(:, any(extract, 1));  % Keep only columns with any non-zero value
peat_percent_extract = peat_percent_extract(any(extract, 2), :);  % Keep only rows with any non-zero value


% discuss threshold for analysis
if (max(peat_percent_extract(:))) >= 10

    tiles_list_peat_10(counter,1) = string(strcat('h',horz_tile_number,'v',vert_tile_number)) ; 
    counter = counter + 1 ;
else

end


i
end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\tiles_list_peat_10','tiles_list_peat_10','-v7.3')   ;





%% Extract GFED 500m for comparisons
clear 


cd('F:\MODIS\MCD_peat\ancil')

load('fileslist_all_h_all_v.mat')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\tiles_list_peat_10')   ;

cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 


EASE_SMAP_9km_row_index = repmat((1:1624)',[1 3856]) ; 
EASE_SMAP_9km_col_index = repmat((1:3856),[1624 1]) ; 


% pre allocate

Gfed500_SMAP_row_safe_array = NaN(14000000,1) ;
Gfed500_SMAP_col_safe_array = NaN(14000000,1) ;
Gfed500_EASE_lat_safe_array = NaN(14000000,1) ; 
Gfed500_EASE_lon_safe_array = NaN(14000000,1) ;
Gfed500_Burn_date_safe_array = NaN(14000000,3) ; 
Gfed500_SMAP_row_9km_safe_array = NaN(14000000,1) ; 
Gfed500_SMAP_col_9km_safe_array = NaN(14000000,1) ; 


Gfed500_BA_array = NaN(14000000,1) ; 
Gfed500_Burn_peat_perc_array = NaN(14000000,1) ; 
Gfed500_AG_ToT_array = NaN(14000000,1) ; 
Gfed500_BG_ToT_array = NaN(14000000,1) ; 


R = 6371007.181 ; 
T = 1111950 ; 
xmin = -20015109  ; 
ymax = 10007555 ;
w = T /2400 ;


startYear = 2014;
endYear = 2022;
months = (datetime(startYear,1,15):calmonths(1):datetime(endYear,12,15))';
Gfed500_datetimes = dateshift(months, 'start', 'month') + days(14);  % 1st + 14 = 15th
Gfed500_datetimes_numbs = [day(Gfed500_datetimes),  month(Gfed500_datetimes),  year(Gfed500_datetimes)];


Gfed_info = ncinfo('F:\GFED_500m\500m_2022\Model500m_2002-2022yr_h32v09_2022.nc') ; 


counter = 1 ; 

cd('F:\GFED_500m')
folderlist_Gfed = string(ls('*500m*')) ; 
folderlist_Gfed(contains(folderlist_Gfed,".zip")) = [] ; 
% remove everyting before 2014
folderlist_Gfed = folderlist_Gfed(13:21); 


% loop through all tiles with more than 50% peat. I guess we read per tile
% and then extract all 
% test on i = 5
for i = 1:length(tiles_list_peat_10)


curent_tile = tiles_list_peat_10(i) ; 
curent_tile_char = char(curent_tile) ; 



BA_array = NaN(2400,2400,12*9) ; 
AG_TOT_array = NaN(2400,2400,12*9) ; 
BG_TOT_array = NaN(2400,2400,12*9) ; 

counter1 = 1 ; 
for j = 1:length(folderlist_Gfed)
 
    cd('F:\GFED_500m')
    cd(folderlist_Gfed(j))
    fileslist_Gfed = ls(strcat('*',curent_tile_char,'*')) ; 
    % read BA
    BA_dummy = ncread(fileslist_Gfed,'/MOD_Grid/burned_area/BA_TOT') ; 
    BA_array(:,:,counter1:counter1+size(BA_dummy,3)-1) = BA_dummy ; 


    % Total biomass burning carbon emissions from aboveground g C m^-2 month^-1
    AG_TOT_dummy = ncread(fileslist_Gfed,'/MOD_Grid/emissions/C_AG_TOT') ; 
    AG_TOT_array(:,:,counter1:counter1+size(AG_TOT_dummy,3)-1) = AG_TOT_dummy ; 

    % Total biomass burning carbon emissions from belowground g C m^-2 month^-1
    BG_TOT_dummy = ncread(fileslist_Gfed,'/MOD_Grid/emissions/C_BG_TOT') ; 
    BG_TOT_array(:,:,counter1:counter1+size(BG_TOT_dummy,3)-1) = BG_TOT_dummy ; 


    counter1 = counter1 + size(BA_dummy,3) ;
    
end



extract = MODIS_tiles_coordinates.iv == str2double(curent_tile_char(5:6)) & ...
    MODIS_tiles_coordinates.ih == str2double(curent_tile_char(2:3)) ; 

V_tile_number = str2double(curent_tile_char(5:6)) ; 
H_tile_number = str2double(curent_tile_char(2:3)) ; 


lon_min_dummy = MODIS_tiles_coordinates.lon_min(extract) ; 
lon_max_dummy = MODIS_tiles_coordinates.lon_max(extract) ; 
lat_min_dummy = MODIS_tiles_coordinates.lat_min(extract) ; 
lat_max_dummy = MODIS_tiles_coordinates.lat_max(extract) ; 

% now find SMAP Ease pixels within these boundaries
extract_EASE = EASE_2_0_lat_9km > lat_min_dummy & EASE_2_0_lat_9km < lat_max_dummy & ...
    EASE_2_0_lon_9km > lon_min_dummy & EASE_2_0_lon_9km < lon_max_dummy ; 


% now extract peat percentage in this area keep 2 D so we can see
peat_percent_extract = peat_percent_EASE_9km(:, any(extract_EASE, 1));  % Keep only columns with any non-zero value
peat_percent_extract = peat_percent_extract(any(extract_EASE, 2), :);  % Keep only rows with any non-zero value

EASE_lat_extract = EASE_2_0_lat_9km(:, any(extract_EASE, 1)); 
EASE_lat_extract = EASE_lat_extract(any(extract_EASE, 2), :);

EASE_lon_extract = EASE_2_0_lon_9km(:, any(extract_EASE, 1)); 
EASE_lon_extract = EASE_lon_extract(any(extract_EASE, 2), :);

EASE_9km_row_extract = EASE_SMAP_9km_row_index(:, any(extract_EASE, 1)); 
EASE_9km_row_extract = EASE_9km_row_extract(any(extract_EASE, 2), :);

EASE_9km_col_extract = EASE_SMAP_9km_col_index(:, any(extract_EASE, 1)); 
EASE_9km_col_extract = EASE_9km_col_extract(any(extract_EASE, 2), :);



    % read number burned pixels and jump to next MODIS tile if no fires
    BurnedCells_Atr = sum(BA_array(:),'omitnan') ; 

    if BurnedCells_Atr == 0
        continue
    end

    % BA array needs to be transposed
    BA_array = permute(BA_array,[2,1,3]) ;
    BA_array(BA_array == 0) = NaN ; 
    BA_Gfed_sum = sum(BA_array,3,'omitnan') ; 

    AG_TOT_array = permute(AG_TOT_array,[2,1,3]) ;
    AG_TOT_array(AG_TOT_array == 0) = NaN ; 

    BG_TOT_array = permute(BG_TOT_array,[2,1,3]) ;
    BG_TOT_array(BG_TOT_array == 0) = NaN ;    


    % figure
    % imagesc(BA_Gfed_sum) ; clim([0 0.001]) ; hold on
    % plot(MODtile_col(burn_count),MODtile_row(burn_count),'r*')
    % figure
    % imagesc(peat_percent_extract) ;  hold on
    % plot(SMAP_col,SMAP_row,'r*')




     %####################################################################
     % find and isolate burned GFED 500 pixesl, maybe vary threhsold? for
     % MODIS we effectiveley set it to 1 but maybe we want to include less
     % burned pixels?
     %####################################################################
     [MODtile_row, MODtile_col] = find(BA_Gfed_sum >= 1)  ; 

     if isempty(MODtile_row)
         continue
     end




     % now calc exact lat and lon for each
     x = (MODtile_col + 0.5).*w + H_tile_number.*T + xmin ;
     y = ymax - (MODtile_row + 0.5).*w - V_tile_number.*T ;

     latcalc = y./R ; 
     loncalc = x ./(R.*cos(latcalc)) ;

     MOD_tile_burned_lat = rad2deg(latcalc) ; 
     MOD_tile_burned_lon = rad2deg(loncalc) ;


%------------------------------------------------------------
% Find nearest SMAP pixel for every burned GFED pixel
%------------------------------------------------------------

lat_vec = EASE_lat_extract(:,1);
lon_vec = EASE_lon_extract(1,:);

SMAP_rows = interp1( ...
    lat_vec, ...
    1:numel(lat_vec), ...
    MOD_tile_burned_lat, ...
    'nearest','extrap');

SMAP_cols = interp1( ...
    lon_vec, ...
    1:numel(lon_vec), ...
    MOD_tile_burned_lon, ...
    'nearest','extrap');

SMAP_rows = uint16(SMAP_rows);
SMAP_cols = uint16(SMAP_cols);



     % now we need to find matching SMAP pixel and then build vectors of
     % SMAP row col SMAP lat lon and burn dates
% 4966
for burn_count = 1:length(MOD_tile_burned_lat)

    % Already computed nearest SMAP pixel
    SMAP_row = SMAP_rows(burn_count);
    SMAP_col = SMAP_cols(burn_count);

    peat_logical = peat_percent_extract(SMAP_row,SMAP_col);

    % Skip if peat fraction is too low
    if peat_logical < 10 || ...
            isnan(peat_logical)
        continue
    end

    % Current burned GFED pixel
    cur_MODtile_row = MODtile_row(burn_count);
    cur_MODtile_col = MODtile_col(burn_count);

      % imagesc(BA_Gfed_sum) ; hold on ; clim([0 4])
      % plot(MODtile_col,MODtile_row,'r*')
      % figure
     %  t1 = pcolor(EASE_lon_extract,EASE_lat_extract,peat_percent_extract,EdgeColor="none") ;  clim([0 10])
     %  hold on
     %  plot(MOD_tile_burned_lon(burn_count),MOD_tile_burned_lat(burn_count),'r*')
     %  plot(lon_vec(SMAP_cols(burn_count)),lat_vec(SMAP_rows(burn_count)),'go')      
     %  plot(lon_vec(SMAP_cols(burn_count)),lat_vec(SMAP_rows(burn_count)),'b*')    
     % 
     % 
     % 
     % BA_Gfed_sum(BA_Gfed_sum == 0) = NaN ; 
     % t1 = pcolor(BA_Gfed_sum,EdgeColor="none") ;  hold on ; 
     % plot(cur_MODtile_col,cur_MODtile_row,'r*')
     % 
     % AG_TOT_array_sum = sum(AG_TOT_array,3,'omitnan') ; 
     % AG_TOT_array_sum(AG_TOT_array_sum == 0) = NaN ;
     % figure
     % t1 = pcolor(AG_TOT_array_sum,EdgeColor="none") ;  hold on ; 
     % plot(cur_MODtile_col,cur_MODtile_row,'r*')


     %%% GFED 500 BA Sum and AG TOT have different NaNs, so there can be
     %%% detections that do not get an AG tot and BG tot ... i think thats
     %%% ok and from the product.




    % Time series for this burned pixel
    BA_Gfed500_dummy = squeeze(BA_array(cur_MODtile_row,cur_MODtile_col,:));



    AG_TOT_Gfed500_dummy = squeeze( ...
        AG_TOT_array(cur_MODtile_row,cur_MODtile_col,:));

    BG_TOT_Gfed500_dummy = squeeze( ...
        BG_TOT_array(cur_MODtile_row,cur_MODtile_col,:));

    burn_mask = ~isnan(BA_Gfed500_dummy);

    % Burned_Date_keep = Gfed500_datetimes(burn_mask);
     Burned_Date_keep = Gfed500_datetimes_numbs(burn_mask,:);

    BA_Gfed500_keep = BA_Gfed500_dummy(burn_mask);
    AG_TOT_keep = AG_TOT_Gfed500_dummy(burn_mask);
    BG_TOT_keep = BG_TOT_Gfed500_dummy(burn_mask);

    % if isnan(AG_TOT_keep)
    %     return
    % end

    % Global SMAP row/column
    EASE_9km_row_extract_find = EASE_9km_row_extract(SMAP_row,SMAP_col);
    EASE_9km_col_extract_find = EASE_9km_col_extract(SMAP_row,SMAP_col);

    nKeep = size(Burned_Date_keep,1);
    % nKeep = numel(Burned_Date_keep);    
    idx = counter:counter+nKeep-1;

    % Save outputs
    Gfed500_SMAP_row_safe_array(idx) = SMAP_row;
    Gfed500_SMAP_col_safe_array(idx) = SMAP_col;

    Gfed500_SMAP_row_9km_safe_array(idx) = EASE_9km_row_extract_find;
    Gfed500_SMAP_col_9km_safe_array(idx) = EASE_9km_col_extract_find;

    Gfed500_EASE_lat_safe_array(idx) = ...
        EASE_lat_extract(SMAP_row,SMAP_col);

    Gfed500_EASE_lon_safe_array(idx) = ...
        EASE_lon_extract(SMAP_row,SMAP_col);

    Gfed500_Burn_date_safe_array(idx,:) = Burned_Date_keep;

    Gfed500_Burn_peat_perc_array(idx) = ...
        peat_percent_extract(SMAP_row,SMAP_col);

    Gfed500_AG_ToT_array(idx) = AG_TOT_keep;
    Gfed500_BG_ToT_array(idx) = BG_TOT_keep;
    Gfed500_BA_array(idx) = BA_Gfed500_keep;

     counter = counter + nKeep 
     

    if counter >= 14000000
        return
    end

end



 i
end


mask = isnan(Gfed500_SMAP_row_safe_array) ; 


Gfed500_SMAP_row_safe_array(mask) = [] ;
Gfed500_SMAP_col_safe_array(mask) = [] ;
Gfed500_SMAP_row_9km_safe_array(mask) = [] ;
Gfed500_SMAP_col_9km_safe_array(mask) = [] ;
Gfed500_EASE_lat_safe_array(mask) = [] ;
Gfed500_EASE_lon_safe_array(mask) = [] ;
Gfed500_Burn_date_safe_array(mask) = [] ;

Gfed500_Burn_peat_perc_array(mask) = [] ;
Gfed500_AG_ToT_array(mask) = [] ;
Gfed500_BG_ToT_array(mask) = [] ;
Gfed500_BA_array(mask) = [] ;





save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_SMAP_row_safe_array','Gfed500_SMAP_row_safe_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_SMAP_col_safe_array','Gfed500_SMAP_col_safe_array','-v7.3')   ;

save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_SMAP_row_9km_safe_array','Gfed500_SMAP_row_9km_safe_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_SMAP_col_9km_safe_array','Gfed500_SMAP_col_9km_safe_array','-v7.3')   ;

save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_EASE_lat_safe_array','Gfed500_EASE_lat_safe_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_EASE_lon_safe_array','Gfed500_EASE_lon_safe_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_Burn_date_safe_array','Gfed500_Burn_date_safe_array','-v7.3')   ;


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_Burn_peat_perc_array','Gfed500_Burn_peat_perc_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_AG_ToT_array','Gfed500_AG_ToT_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_BG_ToT_array','Gfed500_BG_ToT_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_BA_array','Gfed500_BA_array','-v7.3')   ;









%% map SMAP to ERA5 rowcols
clear

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('SMAP_col_9km_safe_array_final.mat')
load('SMAP_row_9km_safe_array_final.mat')
load('Burn_date_safe_array_final.mat')
Burn_date_safe_array = datetime(Burn_date_safe_array) ; 

load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")


SMAP_rowcol_unique =  [SMAP_row_9km_safe_array, SMAP_col_9km_safe_array] ; 
SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 

Peat_ML_SMAP_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
Peat_ML_SMAP_rowcol_unique = unique(Peat_ML_SMAP_rowcol_unique,'rows') ; 


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final')

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final')

load("E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat")
load("E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat")


%%%%%%%% pre process get the row and cols in ERA5 grid we want to extract
cd('F:\ERA5_soil')

i = 1 ; 
cd('F:\ERA5_soil\SM1')
fileslist_SM = string(ls('*volumetric*') );
testlatERA = ncread(fileslist_SM(i),'latitude') ; 
testlonERA = ncread(fileslist_SM(i),'longitude') ;
testlonERA = testlonERA - 180 ; 

ERA_5_025d_latlon_SMAP_map = NaN(size(SMAP_rowcol_unique,1),2) ; 
ERA_5_025d_rowcol_SMAP_map = NaN(size(SMAP_rowcol_unique,1),2) ; 
SMAP_latlon_unique = NaN(size(SMAP_rowcol_unique)) ; 



lat0 = testlatERA(1) ; 
lon0 = testlonERA(1) ;
dlat = testlatERA(2) - testlatERA(1) ;
dlon = testlonERA(2) - testlonERA(1) ;


for i = 1:length(SMAP_latlon_unique)

    % all centroids
    dummy_row = SMAP_rowcol_unique(i,1) ; 
    dummy_col = SMAP_rowcol_unique(i,2) ; 


    SMAP_latlon_unique(i,1) =  EASE_2_0_lat_9km(dummy_row, dummy_col) ; 
    SMAP_latlon_unique(i,2) =  EASE_2_0_lon_9km(dummy_row, dummy_col) ;  


    dummy_lat = SMAP_latlon_unique(i,1) ; 
    dummy_lon = SMAP_latlon_unique(i,2) ; 

   % [Minval, Minindex_lat] = min(abs(testlatERA - dummy_lat)) ; 
   % [Minval, Minindex_lon] = min(abs(testlonERA - dummy_lon)) ; 


    Minindex_lat = round((dummy_lat - lat0)/dlat) + 1;
    Minindex_lon = round((dummy_lon - lon0)/dlon) + 1;
    Minindex_lat = max(1, min(length(testlatERA), Minindex_lat));
    Minindex_lon = max(1, min(length(testlonERA), Minindex_lon));


   ERA_5_025d_latlon_SMAP_map(i,:) = [testlatERA(Minindex_lat) testlonERA(Minindex_lon)] ; 
   ERA_5_025d_rowcol_SMAP_map(i,:) = [(Minindex_lat) (Minindex_lon)] ; 


i
end

save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_latlon_SMAP_map','ERA_5_025d_latlon_SMAP_map')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_rowcol_SMAP_map','ERA_5_025d_rowcol_SMAP_map')   ;



%%%%%%%%%%%%%%%%%%%%%%%% PML %%%%%%%%%%%%%%%%%%%%%%%%%%%%
SMAP_latlon_unique_PML = NaN(size(Peat_ML_SMAP_rowcol_unique)) ; 
ERA_5_025d_latlon_SMAP_map_PML  = NaN(size(Peat_ML_SMAP_rowcol_unique,1),2) ; 
ERA_5_025d_rowcol_SMAP_map_PML  = NaN(size(Peat_ML_SMAP_rowcol_unique,1),2) ; 

for i = 1:length(SMAP_latlon_unique_PML)

    % all centroids
    dummy_row = Peat_ML_SMAP_rowcol_unique(i,1) ; 
    dummy_col = Peat_ML_SMAP_rowcol_unique(i,2) ; 


    SMAP_latlon_unique(i,1) =  EASE_2_0_lat_9km(dummy_row, dummy_col) ; 
    SMAP_latlon_unique(i,2) =  EASE_2_0_lon_9km(dummy_row, dummy_col) ;  


    dummy_lat = SMAP_latlon_unique(i,1) ; 
    dummy_lon = SMAP_latlon_unique(i,2) ; 

   % [Minval, Minindex_lat] = min(abs(testlatERA - dummy_lat)) ; 
   % [Minval, Minindex_lon] = min(abs(testlonERA - dummy_lon)) ; 


    Minindex_lat = round((dummy_lat - lat0)/dlat) + 1;
    Minindex_lon = round((dummy_lon - lon0)/dlon) + 1;
    Minindex_lat = max(1, min(length(testlatERA), Minindex_lat));
    Minindex_lon = max(1, min(length(testlonERA), Minindex_lon));


   ERA_5_025d_latlon_SMAP_map_PML(i,:) = [testlatERA(Minindex_lat) testlonERA(Minindex_lon)] ; 
   ERA_5_025d_rowcol_SMAP_map_PML(i,:) = [(Minindex_lat) (Minindex_lon)] ; 


i
end

save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_latlon_SMAP_map_PML','ERA_5_025d_latlon_SMAP_map_PML')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_rowcol_SMAP_map_PML','ERA_5_025d_rowcol_SMAP_map_PML')   ;



% plot(ERA_5_025d_latlon_SMAP_map(:,2),ERA_5_025d_latlon_SMAP_map(:,1),'o')




%%%%%%%%%%%%%%%%%%%%%%%%%%% normal peat %%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_latlon_SMAP_map')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_rowcol_SMAP_map')   ;

load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')

cd('F:\ERA5_soil')
folderlist_SM = string(ls('*SM*')) ; 
folderlist_SM = folderlist_SM(1:4) ; 



for folder = 1 % :length(folderlist_SM)


    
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
           ERA_5_SM_array_p10(j,Locb(Lia)) = dummy_read(Lia) ; 

           j/length(ERA_5_025d_rowcol_SMAP_map)

        end

        i
    end



    save(strcat('F:\ERA5_soil\processed_peatfire_SMAP_match_p10\',filename_cur(1:21),'_',filename_cur(29), ...
        '_unique'),'ERA_5_SM_array_p10')



end

%%%%%%%%%%%%%%%%%%%%%%%%%%% PML %%%%%%%%%%%%%%%%%%%%%%%%%%%%


clear

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_latlon_SMAP_map_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\ERA_5_025d_rowcol_SMAP_map_PML')   ;

load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')

cd('F:\ERA5_soil')
folderlist_SM = string(ls('*SM*')) ; 
folderlist_SM = folderlist_SM(1:4) ; 



for folder = 1 % :length(folderlist_SM)


    
    cd(strcat('F:\ERA5_soil\',folderlist_SM(folder)))
    fileslist_SM = string(ls('*volumetric_soil_water*')) ;
    ERA_5_SM_array = NaN(47974,3655) ;


    for i = 1:length(fileslist_SM) 

        filename_cur = char(fileslist_SM(i)) ;
        cur_ST_variable_name = strcat('swvl',num2str(folder)) ; 
        dummy_st_1_read = ncread(fileslist_SM(i),cur_ST_variable_name) ;
        dummy_st_1_read = permute(dummy_st_1_read,[2 1 3]) ;
        dummy_st_1_read = cat(2,dummy_st_1_read(:,721:1440,:),dummy_st_1_read(:,1:720,:)) ; 

        dummy_time_read = ncread(fileslist_SM(i),'valid_time') ;
        dummy_time_read = datetime(str2double(filename_cur(31:34)),1,dummy_time_read) ; 

        % read SMAP match rowcols and put at right datetime indices
        for j = 1:length(ERA_5_025d_rowcol_SMAP_map_PML)

            cur_rowcol = ERA_5_025d_rowcol_SMAP_map_PML(j,:) ; 
            dummy_read = squeeze(dummy_st_1_read(cur_rowcol(1),cur_rowcol(2),:)) ;
           [Lia, Locb] = ismember(dummy_time_read,datetime_SMAP_11y) ; 
           ERA_5_SM_array_p10_PML(j,Locb(Lia)) = dummy_read(Lia) ; 

           j/length(ERA_5_025d_rowcol_SMAP_map_PML)

        end

        i
    end



    save(strcat('F:\ERA5_soil\processed_peatfire_SMAP_match_p10\',filename_cur(1:21),'_',filename_cur(29), ...
        '_unique_PML'),'ERA_5_SM_array_p10_PML')



end







%% match ERA with fires for emissions calculations



clear

cd('F:\ERA5_soil\processed_peatfire_SMAP_match_p10')


volumetric_soil_water_1_unique = matfile('volumetric_soil_water_1_unique.mat') ;
volumetric_soil_water_1_unique = volumetric_soil_water_1_unique.ERA_5_SM_array_p10 ; 

volumetric_soil_water_1_unique_PML = matfile('volumetric_soil_water_1_unique_PML.mat') ;
volumetric_soil_water_1_unique_PML = volumetric_soil_water_1_unique_PML.ERA_5_SM_array_p10_PML ; 



% load burn information for normal peat
cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('SMAP_col_9km_safe_array_final.mat')
load('SMAP_row_9km_safe_array_final.mat')
load('Burn_date_safe_array_final.mat')
Burn_date_safe_array = datetime(Burn_date_safe_array) ; 

SMAP_rowcol_unique =  [SMAP_row_9km_safe_array, SMAP_col_9km_safe_array] ; 
SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 



 load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')



volumetric_soil_water_1_fire_safe = NaN(size(SMAP_col_9km_safe_array)) ; 



for i = 1:length(SMAP_col_9km_safe_array)

    dummy_row = SMAP_row_9km_safe_array(i,:) ; 
    dummy_col = SMAP_col_9km_safe_array(i,:) ; 
    dummy_time = Burn_date_safe_array(i,:) ; 
    time_find = find(dummy_time == datetime_SMAP_11y) ; 

    SM_row_extract = find(dummy_row ==SMAP_rowcol_unique(:,1) &  dummy_col ==SMAP_rowcol_unique(:,2)) ;


    volumetric_soil_water_1_fire_safe(i,:) = volumetric_soil_water_1_unique(SM_row_extract,time_find) ;        

    i

end


% sum(isnan(volumetric_soil_water_1_fire_safe))


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\volumetric_soil_water_1_fire_safe','volumetric_soil_water_1_fire_safe')   ;




%%%%%%%%%%%%%%%%%%%%%%%    PML   %%%%%%%%%%%%%%%%%%%%%%%%%%%
clear

cd('F:\ERA5_soil\processed_peatfire_SMAP_match_p10')

volumetric_soil_water_1_unique_PML = matfile('volumetric_soil_water_1_unique_PML.mat') ;
volumetric_soil_water_1_unique_PML = volumetric_soil_water_1_unique_PML.ERA_5_SM_array_p10_PML ; 


% load burn information for normal peat
cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")


SMAP_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 


 load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')



volumetric_soil_water_1_fire_safe_PML = NaN(size(Peat_ML_SMAP_row_9kmfull_safe_array)) ; 



for i = 1:length(Peat_ML_SMAP_row_9kmfull_safe_array)

    dummy_row = Peat_ML_SMAP_row_9kmfull_safe_array(i,:) ; 
    dummy_col = Peat_ML_SMAP_col_9kmfull_safe_array(i,:) ; 
    dummy_time = Peat_ML_Burn_date_safe_array_final(i,:) ; 
    time_find = find(dummy_time == datetime_SMAP_11y) ; 

    SM_row_extract = find(dummy_row ==SMAP_rowcol_unique(:,1) &  dummy_col ==SMAP_rowcol_unique(:,2)) ;


    volumetric_soil_water_1_fire_safe_PML(i,:) = volumetric_soil_water_1_unique_PML(SM_row_extract,time_find) ;        

    i

end


% sum(isnan(volumetric_soil_water_1_fire_safe_PML))


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\volumetric_soil_water_1_fire_safe_PML','volumetric_soil_water_1_fire_safe_PML')   ;




%% now get full ERA time series to do anomalies plots
clear


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')


load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')
% load burn information for normal peat
cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")
load("Peat_ML_row_safe_array_final.mat")
load("Peat_ML_col_safe_array_final.mat")
load('Peat_ML_lat_safe_array_final')
load('Peat_ML_lon_safe_array_final')


% original matching is done at peat ml resolution, but associated SMAP
% pixel rowcols are saved too, so this is how we can do the matching.


% big danger .. unique orders increasing or decreasing by some rule
% SMAP_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
% [SMAP_rowcol_unique ,iaunique, icunique]= unique(SMAP_rowcol_unique,'rows') ; 

% SMAP_latlon_unique =  [EASE_2_0_lat_9km(SMAP_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,SMAP_rowcol_unique(:,2))'] ; 



load('F:\peat_fraction\peat_percent_EASE_9km') ; 

%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 
SMAP_latlon_unique =  [EASE_2_0_lat_9km(Peat_ML_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,Peat_ML_rowcol_unique(:,2))'] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




% plot(SMAP_latlon_unique(:,2),SMAP_latlon_unique(:,1),'or')
% hold on
% plot(EASE_2_0_lon_9km(1,SMAP_rowcol_unique(:,2)),EASE_2_0_lat_9km(SMAP_rowcol_unique(:,1),1),'.g')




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

ERA_5_025d_latlon_SMAP_map_10p = NaN(47974,2) ; 
ERA_5_025d_rowcol_SMAP_map_10p = NaN(47974,2) ; 


for i = 1:length(SMAP_latlon_unique)

    % all centroids
    dummy_lat = SMAP_latlon_unique(i,1) ; 
    dummy_lon = SMAP_latlon_unique(i,2) ; 

    % find best ERA5 centroid. it will fully cover anyways cause 9km vs
    % like 40 

   [Minval, Minindex_lat] = min(abs(testlatERA - dummy_lat)) ; 
   [Minval, Minindex_lon] = min(abs(testlonERA - dummy_lon)) ; 

   ERA_5_025d_latlon_SMAP_map_10p(i,:) = [testlatERA(Minindex_lat) testlonERA(Minindex_lon)] ; 
   ERA_5_025d_rowcol_SMAP_map_10p(i,:) = [(Minindex_lat) (Minindex_lon)] ; 


i
end


   save('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_025d_latlon_SMAP_map_10p','ERA_5_025d_latlon_SMAP_map_10p','-v7.3')
   save('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_025d_rowcol_SMAP_map_10p','ERA_5_025d_rowcol_SMAP_map_10p','-v7.3')




%% now get volumetric water


 % plot(SMAP_latlon_unique(:,2),SMAP_latlon_unique(:,1),'or')
 % hold on
 % plot(EASE_2_0_lon_9km(1,SMAP_rowcol_unique(:,2)),EASE_2_0_lat_9km(SMAP_rowcol_unique(:,1),1),'.g')



 folder = 1


    
    cd(strcat('F:\ERA5_soil\',folderlist_SM(folder)))
    fileslist_SM = string(ls('*volumetric_soil_water*')) ;
    ERA_5_SM_array = NaN(47974,3914) ;


    for i = 1:length(fileslist_SM) 

        filename_cur = char(fileslist_SM(i)) ;
        cur_ST_variable_name = strcat('swvl',num2str(folder)) ; 
        dummy_st_1_read = ncread(fileslist_SM(i),cur_ST_variable_name) ;
        dummy_st_1_read = permute(dummy_st_1_read,[2 1 3]) ;
        dummy_st_1_read = cat(2,dummy_st_1_read(:,721:1440,:),dummy_st_1_read(:,1:720,:)) ; 

        dummy_time_read = ncread(fileslist_SM(i),'valid_time') ;
        dummy_time_read = datetime(str2double(filename_cur(31:34)),1,dummy_time_read) ; 

        % read SMAP match rowcols and put at right datetime indices
        for j = 1:length(ERA_5_025d_rowcol_SMAP_map_10p)

            cur_rowcol = ERA_5_025d_rowcol_SMAP_map_10p(j,:) ; 
            dummy_read = squeeze(dummy_st_1_read(cur_rowcol(1),cur_rowcol(2),:)) ;
           [Lia, Locb] = ismember(dummy_time_read,datetime_SMAP_11y) ; 
           ERA_5_SM_array(j,Locb(Lia)) = dummy_read(Lia) ; 

        end

        i
    end



    save('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_SM_array_p10)','ERA_5_SM_array','-v7.3')




imagesc(ERA_5_SM_array)
plot(ERA_5_SM_array(k,:))



 % plot(SMAP_latlon_unique(:,2),SMAP_latlon_unique(:,1),'or')
 % hold on
 % plot(SMAP_latlon_unique(k,2),SMAP_latlon_unique(k,1),'og')
 % plot(EASE_2_0_lon_9km(1,SMAP_rowcol_unique(k,2)),EASE_2_0_lat_9km(SMAP_rowcol_unique(k,1),1),'.b')
 % 

 % plot(SMAP_latlon_unique(:,2),SMAP_latlon_unique(:,1),'or')
 % hold on
 % plot(EASE_2_0_lon_9km(1,SMAP_rowcol_unique(:,2)),EASE_2_0_lat_9km(SMAP_rowcol_unique(:,1),1),'.g')



% imagesc(dummy_st_1_read(:,:,1))
% hold on
% plot(cur_rowcol(2),cur_rowcol(1),'.r')

% plot(ERA_5_025d_rowcol_SMAP_map_10p(:,2),ERA_5_025d_rowcol_SMAP_map_10p(:,1),'.r')











%% now zscores for SM monthly correction

Locb_array_safe = NaN(1000,3914) ; 
[yall mall dall] = ymd(datetime_SMAP_11y) ; 



    for j = 1:size(ERA_5_SM_array,2)

    % MODIS fire detection center lat
    dummy_time = datetime_SMAP_11y(j) ; 
    [ycur mcur dcur] = ymd(dummy_time) ; 
    [Lia Locb] = find(mall == mcur) ; 
    Locb_array_safe(1:length(Locb),j) = Locb; 

j
    end



ERA_5_SM_monthly_zscore = NaN(47974,3914) ; 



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


save('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_SM_monthly_zscore','ERA_5_SM_monthly_zscore','-v7.3') ; 




%% here do annnual aggregation for ERA SM anomalies
clear 

load('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_SM_monthly_zscore') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_T2M_monthly_zscore') ; 




cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")
load("Peat_ML_row_safe_array_final.mat")
load("Peat_ML_col_safe_array_final.mat")
load('Peat_ML_lat_safe_array_final')
load('Peat_ML_lon_safe_array_final')

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')

load('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_SM_monthly_zscore') ; 
load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')


% big danger .. unique orders increasing or decreasing by some rule
% SMAP_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
% [SMAP_rowcol_unique ,iaunique, icunique]= unique(SMAP_rowcol_unique,'rows') ; 

load('F:\peat_fraction\peat_percent_EASE_9km') ; 

%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 
SMAP_latlon_unique =  [EASE_2_0_lat_9km(Peat_ML_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,Peat_ML_rowcol_unique(:,2))'] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




SMAP_lat_unique = SMAP_latlon_unique(:,1) ; 
SMAP_lon_unique = SMAP_latlon_unique(:,2) ; 

mask_boreal_PML = SMAP_lat_unique > 40 ; 
mask_tropical_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20 ; 

mask_boreal_west_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique < -30 ;
mask_boreal_east_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique > -30 ; 

mask_tropical_west_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique < -30 ;
mask_tropical_east_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique > -30 ; 


Burn_date_minmax_year = (min(Peat_ML_Burn_date_safe_array_final):calyears(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yvecyPML, mvecyPML, dvecyPML] = ymd(Peat_ML_Burn_date_safe_array_final) ; 
[yvecy, mvecy, dvecy] = ymd(datetime_SMAP_11y) ; 



for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = (y == yvecy) ;

%boreal
ERA_5_SM_monthly_zscore_boreal(i,:) = mean(ERA_5_SM_monthly_zscore(mask_boreal_PML ,finda),'all','omitnan') ; 
% tropical
ERA_5_SM_monthly_zscore_tropical(i,:) = mean(ERA_5_SM_monthly_zscore(mask_tropical_PML,finda),'all','omitnan') ; 
% boreal west 
ERA_5_SM_monthly_zscore_boreal_west(i,:) = mean(ERA_5_SM_monthly_zscore(mask_boreal_west_PML,finda),'all','omitnan') ; 
% boreal east 
ERA_5_SM_monthly_zscore_boreal_east(i,:) = mean(ERA_5_SM_monthly_zscore(mask_boreal_east_PML,finda),'all','omitnan') ; 
% tropical west 
ERA_5_SM_monthly_zscore_tropical_west(i,:) = mean(ERA_5_SM_monthly_zscore(mask_tropical_west_PML,finda),'all','omitnan') ; 
% tropical east 
ERA_5_SM_monthly_zscore_tropical_east(i,:) = mean(ERA_5_SM_monthly_zscore(mask_tropical_east_PML,finda),'all','omitnan') ; 


%%%%%%%%%%%%%%%%% same for T2M %%%%%%%%%%%%%%%%%
ERA_5_T2M_monthly_zscore_boreal(i,:) = mean(ERA_5_T2M_monthly_zscore(mask_boreal_PML ,finda),'all','omitnan') ; 
% tropical
ERA_5_T2M_monthly_zscore_tropical(i,:) = mean(ERA_5_T2M_monthly_zscore(mask_tropical_PML,finda),'all','omitnan') ; 
% boreal west 
ERA_5_T2M_monthly_zscore_boreal_west(i,:) = mean(ERA_5_T2M_monthly_zscore(mask_boreal_west_PML,finda),'all','omitnan') ; 
% boreal east 
ERA_5_T2M_monthly_zscore_boreal_east(i,:) = mean(ERA_5_T2M_monthly_zscore(mask_boreal_east_PML,finda),'all','omitnan') ; 
% tropical west 
ERA_5_T2M_monthly_zscore_tropical_west(i,:) = mean(ERA_5_T2M_monthly_zscore(mask_tropical_west_PML,finda),'all','omitnan') ; 
% tropical east 
ERA_5_T2M_monthly_zscore_tropical_east(i,:) = mean(ERA_5_T2M_monthly_zscore(mask_tropical_east_PML,finda),'all','omitnan') ; 


i
end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_boreal','ERA_5_SM_monthly_zscore_boreal') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_tropical','ERA_5_SM_monthly_zscore_tropical') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_boreal_west','ERA_5_SM_monthly_zscore_boreal_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_boreal_east','ERA_5_SM_monthly_zscore_boreal_east') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_tropical_west','ERA_5_SM_monthly_zscore_tropical_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_tropical_east','ERA_5_SM_monthly_zscore_tropical_east') ; 


save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_boreal','ERA_5_T2M_monthly_zscore_boreal') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_tropical','ERA_5_T2M_monthly_zscore_tropical') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_boreal_west','ERA_5_T2M_monthly_zscore_boreal_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_boreal_east','ERA_5_T2M_monthly_zscore_boreal_east') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_tropical_west','ERA_5_T2M_monthly_zscore_tropical_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_tropical_east','ERA_5_T2M_monthly_zscore_tropical_east') ; 













%% Now do the same for fire weather index monthly zscores
clear

cd('F:\Fire_Weather_Index\processed')
load('FWI_datetime_2015_2025.mat')
load('FWI_global_Jan_2015_Oct_2025.mat')
load('FWI_latitude_all') ; 
load('FWI_longitude_all') ;

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")
load("Peat_ML_row_safe_array_final.mat")
load("Peat_ML_col_safe_array_final.mat")
load('Peat_ML_lat_safe_array_final')
load('Peat_ML_lon_safe_array_final')


load('F:\peat_fraction\peat_percent_EASE_9km') ; 
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')

% test1 = mean(FWI_global_Jan_2015_Oct_2025(:,:,2015 == yvecy),'all','omitnan') ; 
% test2 = mean(FWI_global_Jan_2015_Oct_2025(:,:,2018 == yvecy),'all','omitnan') ; 
% [yvecy, mvecy, dvecy] = ymd(full_datetime) ; 


%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 
SMAP_latlon_unique =  [EASE_2_0_lat_9km(Peat_ML_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,Peat_ML_rowcol_unique(:,2))'] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%






FWI_all_peatlands20_array = NaN(58082,3950) ; 

for i = 1:size(SMAP_latlon_unique,1)
    
    dummy_lat =  SMAP_latlon_unique(i,1) ; 
    dummy_lon =  SMAP_latlon_unique(i,2) ; 

    [Mlat, Ilat] = min(abs(dummy_lat - FWI_latitude)) ; 
    [Mlon, Ilon] = min(abs(dummy_lon - FWI_longitude)) ; 


    FWI_all_peatlands20_array(i,:) = FWI_global_Jan_2015_Oct_2025(Ilat,Ilon,:) ;

   i

end



save('F:\projects\peat_fire_emissions\data_peatML_10percent\FWI/FWI_all_peatlands20_array','FWI_all_peatlands20_array','-v7.3')



%% do FWI monthly zscores now

load('F:\projects\peat_fire_emissions\data_peatML_10percent\FWI/FWI_all_peatlands20_array')

% test1 = FWI_all_peatlands20_array(mask_boreal_PML ,(2015== yvecy)) ;
% test2 = FWI_all_peatlands20_array(mask_boreal_PML ,(2018 == yvecy)) ; 
% imagesc(test1) ; figure ; imagesc(test2)


% test1 = FWI_monthly_zscore(mask_boreal_PML ,(2015== yvecy)) ;
% test2 = FWI_monthly_zscore(mask_boreal_PML ,(2018 == yvecy)) ; 
% imagesc(test1) ; figure ; imagesc(test2)




Locb_array_safe = NaN(1000,3950) ; 
[yall mall dall] = ymd(FWI_datetime_2015_2025) ; 


    for j = 1:size(FWI_all_peatlands20_array,2)

    % MODIS fire detection center lat
    dummy_time = FWI_datetime_2015_2025(j) ; 
    [ycur mcur dcur] = ymd(dummy_time) ; 
    [Lia Locb] = find(mall == mcur) ; 
    Locb_array_safe(1:length(Locb),j) = Locb; 


j
    end



FWI_monthly_zscore = NaN(58082,3950) ; 

for i = 1:size(FWI_all_peatlands20_array,1)

    for j = 1:size(FWI_all_peatlands20_array,2)

    Locb = Locb_array_safe(:,j) ; 
    Locb(isnan(Locb)) = [] ; 

    mvr3_orgcorrect_mean = mean(FWI_all_peatlands20_array(i,Locb),2,'omitnan') ;
    mvr3_orgcorrect_std =  std(FWI_all_peatlands20_array(i,Locb),1,2,'omitnan') ;

    FWI_monthly_zscore(i,j) = (FWI_all_peatlands20_array(i,j) - mvr3_orgcorrect_mean) ./ mvr3_orgcorrect_std ; 

    end
i

end


FWI_monthly_zscore(FWI_monthly_zscore < -5 | FWI_monthly_zscore > 5) = NaN ; 

save('F:\projects\peat_fire_emissions\data_peatML_10percent\FWI\FWI_monthly_zscore','FWI_monthly_zscore','-v7.3') ; 




%% now change them iinto annual or fire season anomalies


clear 

load('F:\projects\peat_fire_emissions\data_peatML_10percent\FWI\FWI_monthly_zscore') ; 

cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")
load("Peat_ML_row_safe_array_final.mat")
load("Peat_ML_col_safe_array_final.mat")
load('Peat_ML_lat_safe_array_final')
load('Peat_ML_lon_safe_array_final')

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\FWI\FWI_monthly_zscore') ; 
load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')



load('F:\peat_fraction\peat_percent_EASE_9km') ; 
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')

%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 
SMAP_latlon_unique =  [EASE_2_0_lat_9km(Peat_ML_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,Peat_ML_rowcol_unique(:,2))'] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%





SMAP_lat_unique = SMAP_latlon_unique(:,1) ; 
SMAP_lon_unique = SMAP_latlon_unique(:,2) ; 

mask_boreal_PML = SMAP_lat_unique > 40 ; 
mask_tropical_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20 ; 

mask_boreal_west_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique < -30 ;
mask_boreal_east_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique > -30 ; 

mask_tropical_west_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique < -30 ;
mask_tropical_east_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique > -30 ; 


Burn_date_minmax_year = (min(Peat_ML_Burn_date_safe_array_final):calyears(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yvecyPML, mvecyPML, dvecyPML] = ymd(Peat_ML_Burn_date_safe_array_final) ; 
[yvecy, mvecy, dvecy] = ymd(FWI_datetime_2015_2025) ; 


% 
% test1 = FWI_monthly_zscore(mask_boreal_PML ,(2015== yvecy)) ;
% test2 = FWI_monthly_zscore(mask_boreal_PML ,(2018 == yvecy)) ; 
% imagesc(test1) ; figure ; imagesc(test2)



for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = (y == yvecy) ;

%boreal
FWI_monthly_zscore_boreal(i,:) = mean(FWI_monthly_zscore(mask_boreal_PML ,finda),'all','omitnan') ; 
% tropical
FWI_monthly_zscore_tropical(i,:) = mean(FWI_monthly_zscore(mask_tropical_PML,finda),'all','omitnan') ; 
% boreal west 
FWI_monthly_zscore_boreal_west(i,:) = mean(FWI_monthly_zscore(mask_boreal_west_PML,finda),'all','omitnan') ; 
% boreal east 
FWI_monthly_zscore_boreal_east(i,:) = mean(FWI_monthly_zscore(mask_boreal_east_PML,finda),'all','omitnan') ; 
% tropical west 
FWI_monthly_zscore_tropical_west(i,:) = mean(FWI_monthly_zscore(mask_tropical_west_PML,finda),'all','omitnan') ; 
% tropical east 
FWI_monthly_zscore_tropical_east(i,:) = mean(FWI_monthly_zscore(mask_tropical_east_PML,finda),'all','omitnan') ; 

i
end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_boreal','FWI_monthly_zscore_boreal') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_tropical','FWI_monthly_zscore_tropical') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_boreal_west','FWI_monthly_zscore_boreal_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_boreal_east','FWI_monthly_zscore_boreal_east') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_tropical_west','FWI_monthly_zscore_tropical_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_tropical_east','FWI_monthly_zscore_tropical_east') ; 





%% anomalies and annual aggregation for SM MTDCA
clear

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/mvr3_Peat_20')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')



%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




Locb_array_safe = NaN(1000,3914) ; 
[yall mall dall] = ymd(datetime_SMAP_11y) ; 


    for j = 1:size(mvr3_Peat_20,2)

    % MODIS fire detection center lat
    dummy_time = datetime_SMAP_11y(j) ; 
    [ycur mcur dcur] = ymd(dummy_time) ; 
    [Lia Locb] = find(mall == mcur) ; 
    Locb_array_safe(1:length(Locb),j) = Locb; 

j
    end

 

mvr3_Peat_20_monthly_zscore = NaN(58082,3655) ; 

for i = 1:size(mvr3_Peat_20,1)

    for j = 1:size(mvr3_Peat_20,2)

    Locb = Locb_array_safe(:,j) ; 
    Locb(isnan(Locb)) = [] ; 

    mvr3_orgcorrect_mean = mean(mvr3_Peat_20(i,Locb),2,'omitnan') ;
    mvr3_orgcorrect_std =  std(mvr3_Peat_20(i,Locb),1,2,'omitnan') ;

    mvr3_Peat_20_monthly_zscore(i,j) = (mvr3_Peat_20(i,j) - mvr3_orgcorrect_mean) ./ mvr3_orgcorrect_std ; 

    end
i

end



mvr3_Peat_20_monthly_zscore(mvr3_Peat_20_monthly_zscore < -5 | mvr3_Peat_20_monthly_zscore > 5) = NaN ; 

save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\mvr3_Peat_20_monthly_zscore','mvr3_Peat_20_monthly_zscore','-v7.3') ; 



%%  now aggregate into areas and years
clear 

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\mvr3_Peat_20_monthly_zscore') ; 

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final.mat')
%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

SMAP_latlon_unique =  [EASE_2_0_lat_9km(Peat_ML_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,Peat_ML_rowcol_unique(:,2))'] ; 
SMAP_lat_unique = SMAP_latlon_unique(:,1) ; 
SMAP_lon_unique = SMAP_latlon_unique(:,2) ; 


mask_boreal_PML = SMAP_lat_unique > 40 ; 
mask_tropical_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20 ; 

mask_boreal_west_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique < -30 ;
mask_boreal_east_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique > -30 ; 

mask_tropical_west_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique < -30 ;
mask_tropical_east_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique > -30 ; 


Burn_date_minmax_year = (min(Peat_ML_Burn_date_safe_array_final):calyears(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yvecy, mvecy, dvecy] = ymd(datetime_SMAP_10y) ; 



for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = (y == yvecy) ;

%boreal
mvr3_monthly_zscore_boreal(i,:) = mean(mvr3_Peat_20_monthly_zscore(mask_boreal_PML ,finda),'all','omitnan') ; 
% tropical
mvr3_monthly_zscore_tropical(i,:) = mean(mvr3_Peat_20_monthly_zscore(mask_tropical_PML,finda),'all','omitnan') ; 
% boreal west 
mvr3_monthly_zscore_boreal_west(i,:) = mean(mvr3_Peat_20_monthly_zscore(mask_boreal_west_PML,finda),'all','omitnan') ; 
% boreal east 
mvr3_monthly_zscore_boreal_east(i,:) = mean(mvr3_Peat_20_monthly_zscore(mask_boreal_east_PML,finda),'all','omitnan') ; 
% tropical west 
mvr3_monthly_zscore_tropical_west(i,:) = mean(mvr3_Peat_20_monthly_zscore(mask_tropical_west_PML,finda),'all','omitnan') ; 
% tropical east 
mvr3_monthly_zscore_tropical_east(i,:) = mean(mvr3_Peat_20_monthly_zscore(mask_tropical_east_PML,finda),'all','omitnan') ; 

i
end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_boreal','mvr3_monthly_zscore_boreal') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_tropical','mvr3_monthly_zscore_tropical') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_boreal_west','mvr3_monthly_zscore_boreal_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_boreal_east','mvr3_monthly_zscore_boreal_east') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_tropical_west','mvr3_monthly_zscore_tropical_west') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_tropical_east','mvr3_monthly_zscore_tropical_east') ; 




%%  Get zscores from ERA5 T2M

 % Get max summer temp. Or temp of warmest month or similar. FOr fire conditions it is
% probably best to have the mean of the warmest period like 2-4 weeks so
% fire relevant times
clear


load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load("F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_T2M_daily_array.mat")


cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")
load("Peat_ML_row_safe_array_final.mat")
load("Peat_ML_col_safe_array_final.mat")
load('Peat_ML_lat_safe_array_final')
load('Peat_ML_lon_safe_array_final')

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')

load('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_SM_monthly_zscore') ; 
load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat')
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')


% big danger .. unique orders increasing or decreasing by some rule
% SMAP_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
% [SMAP_rowcol_unique ,iaunique, icunique]= unique(SMAP_rowcol_unique,'rows') ; 

load('F:\peat_fraction\peat_percent_EASE_9km') ; 

%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 
SMAP_latlon_unique =  [EASE_2_0_lat_9km(Peat_ML_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,Peat_ML_rowcol_unique(:,2))'] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




SMAP_lat_unique = SMAP_latlon_unique(:,1) ; 
SMAP_lon_unique = SMAP_latlon_unique(:,2) ; 

mask_boreal_PML = SMAP_lat_unique > 40 ; 
mask_tropical_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20 ; 

mask_boreal_west_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique < -30 ;
mask_boreal_east_PML = SMAP_lat_unique > 40 &  SMAP_lon_unique > -30 ; 

mask_tropical_west_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique < -30 ;
mask_tropical_east_PML = SMAP_lat_unique < 40 & SMAP_lat_unique > -20  &  SMAP_lon_unique > -30 ; 


Burn_date_minmax_year = (min(Peat_ML_Burn_date_safe_array_final):calyears(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yvecyPML, mvecyPML, dvecyPML] = ymd(Peat_ML_Burn_date_safe_array_final) ; 
[yall, mall, dall] = ymd(datetime_SMAP_11y) ; 

study_years = 2015:2025 ; 




% maybe do average temperature of warmest month
X_monthly = NaN(58082,11) ;

for i = 1:11

dummy_year = study_years(i) ; 
SMAP_year_match = find(yall == dummy_year) ; 
SMAP_dates_curyear = datetime_SMAP_11y(SMAP_year_match) ; 
SMAP_dates_curyear_day = day(SMAP_dates_curyear,'dayofyear') ;  

% Create year-month grouping
ym = dateshift(SMAP_dates_curyear,'start','month');
% Group indices
G = findgroups(ym);
% G = repmat(G,[14792, 1]) ; 


% Monthly means
for j = 1:58082
X_monthly(j,i) = max(splitapply(@mean, ERA_5_T2M_daily_array(j,SMAP_year_match), G));
end

i
end


ERA_5_T2M_annual_monthly_max_array = X_monthly ; 
save('F:\projects\peat_fire_emissions\data\data_for_panels\ERA_5_T2M_annual_monthly_max_array','ERA_5_T2M_annual_monthly_max_array')



ERA_5_T2M_annual_maxmonth_boreal = mean(ERA_5_T2M_annual_monthly_max_array(logical(mask_boreal_PML),:),1,'omitnan') ;
ERA_5_T2M_annual_maxmonth_tropical = mean(ERA_5_T2M_annual_monthly_max_array(logical(mask_tropical_PML),:),1,'omitnan') ; 
ERA_5_T2M_annual_maxmonth_boreal_west = mean(ERA_5_T2M_annual_monthly_max_array(logical(mask_boreal_west_PML),:),1,'omitnan') ; 
ERA_5_T2M_annual_maxmonth_boreal_east = mean(ERA_5_T2M_annual_monthly_max_array(logical(mask_boreal_east_PML),:),1,'omitnan') ; 
ERA_5_T2M_annual_maxmonth_tropical_west = mean(ERA_5_T2M_annual_monthly_max_array(logical(mask_tropical_west_PML),:),1,'omitnan') ; 
ERA_5_T2M_annual_maxmonth_tropical_east = mean(ERA_5_T2M_annual_monthly_max_array(logical(mask_tropical_east_PML),:),1,'omitnan') ; 



save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_boreal','ERA_5_T2M_annual_maxmonth_boreal')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_tropical','ERA_5_T2M_annual_maxmonth_tropical')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_boreal_west','ERA_5_T2M_annual_maxmonth_boreal_west')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_boreal_east','ERA_5_T2M_annual_maxmonth_boreal_east')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_tropical_west','ERA_5_T2M_annual_maxmonth_tropical_west')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_tropical_east','ERA_5_T2M_annual_maxmonth_tropical_east')













































