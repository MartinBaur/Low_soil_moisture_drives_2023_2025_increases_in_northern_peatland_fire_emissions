%% MJB use same pipelane as fire detections to feed forwars landcover classes
% needed for the GFED500m 
clear






%% first check overlap with peatland.

cd('F:\MODIS_landcover')
MODIS_landcover_fileslist = string(ls('*MCD12*')) ; 


load('F:\peat_fraction\peat_percent_EASE_9km','peat_percent_EASE_9km') ; 
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')

% test = hdfinfo("MCD12Q1.A2023001.h00v08.061.2024252120629.hdf") ; 


cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 
%MODIS_tiles_coordinates = table2array(MODIS_tiles_coordinates) ; 
%  iv,  ih,    lon_min,    lon_max,   lat_min,   lat_max

% MODIS_tiles_coordinates(MODIS_tiles_coordinates == -99) = NaN ; 
% MODIS_tiles_coordinates(MODIS_tiles_coordinates == -999) = NaN ; 


tiles_list_LC_peat_50 = string() ; 


counter = 1 ; 
for i = 1:length(MODIS_landcover_fileslist)

dummy_filename = char(MODIS_landcover_fileslist(i)) ; 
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
if (max(peat_percent_extract(:))) > 50

    tiles_list_LC_peat_50(counter,1) = string(strcat('h',horz_tile_number,'v',vert_tile_number)) ; 
    counter = counter + 1 ;
else

end


i
end


save('F:\MODIS\MCD_peat\ancil\tiles_list_LC_peat_50','tiles_list_LC_peat_50') ;



load('F:\MODIS\MCD_peat\ancil\tiles_list_LC_peat_50') ;
load('F:\MODIS\MCD_peat\ancil\tiles_list_peat_50') ;


% double checked that the same MODIS tiles are extracted which is correct.
% Now next step to extract landcover class pixels



%%
clear 


R = 6371007.181 ; 
T = 1111950 ; 
xmin = -20015109  ; 
ymax = 10007555 ;
w = T /2400 ;



cd('F:\MODIS\MCD_peat\ancil')

load('fileslist_all_h_all_v.mat')
load('tiles_list_peat_50.mat')
load('tiles_list_LC_peat_50.mat')
cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 


% load Koeppen Geiger as well for reclassify 
load('F:\koeppen_geiger\processed\Koeppen_G_01deg')   ;
load('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lat')   ;
load('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lon')   ;


EASE_SMAP_9km_row_index = repmat((1:1624)',[1 3856]) ; 
EASE_SMAP_9km_col_index = repmat((1:3856),[1624 1]) ; 


% pre allocate

SMAP_row_safe_array = NaN(1000000,1) ;
SMAP_col_safe_array = NaN(1000000,1) ;
EASE_lat_safe_array = NaN(1000000,1) ; 
EASE_lon_safe_array = NaN(1000000,1) ;
Burn_date_safe_array = NaT(1000000,1) ; 
MODIS_landcover_array = NaN(1000000,1) ; 
SMAP_row_9km_safe_array = NaN(1000000,1) ; 
SMAP_col_9km_safe_array = NaN(1000000,1) ; 
MOD_lat_safe_array = NaN(1000000,1) ; 
MOD_lon_safe_array = NaN(1000000,1) ;
Koepp_G_landcover_array = NaN(1000000,1) ; 


% test = ls('*A2025*') ;


counter = 1 ; 



% loop through all tiles with more than 50% peat. I guess we read per tile
% and then extract all 
for i = 1:length(tiles_list_peat_50)


curent_tile = tiles_list_peat_50(i) ; 
curent_tile_char = char(curent_tile) ; 

% go to folder and find all files with that h and v.
cd('F:\MODIS_landcover')
file_LC =  string(ls(strcat('*',curent_tile,'*'))) ; 
% LC Type 1 is IGBP classes on 500m
current_file_LC = single(hdfread(file_LC,'LC_Type1')) ; 
% current_file_LC(current_file_LC == 17) = NaN ; 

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
         min_dist = min(distance_array,[],'all') ;                         
         [SMAP_row, SMAP_col] = find(distance_array == min_dist) ; 




         if  peat_percent_extract(SMAP_row, SMAP_col) < 50 || isnan(peat_percent_extract(SMAP_row, SMAP_col))

             continue

         else



             % find row and col distance to Koep G classsifciation
             distance_array_KG = abs(Geogrid_Koeppen_G_lat(:,1) - burn_lat_cur) +  abs(Geogrid_Koeppen_G_lon(1,:) - burn_lon_cur) ; 
             min_dist_KG = min(distance_array_KG,[],'all') ;                         
             [KoepG_row, KoepG_col] = find(distance_array_KG == min_dist_KG) ; 


             % only now extract burn date
             Burned_Date_keep = Burned_Date(MODtile_row(burn_count),MODtile_col(burn_count)) ; 
             % coversion
             Burned_Datetime_keep = datetime(Year_Atr,1,Burned_Date_keep) ; 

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
             Burn_date_safe_array(counter,1) = Burned_Datetime_keep ; 

             % save landcover 
             MODIS_landcover_array(counter,1) = MODIS_landcover_keep ; 

             % save LG
             Koepp_G_landcover_array(counter,1) = Koeppen_G_01deg(KoepG_row,KoepG_col) ; 

             % keep MOD latlon for match wit GFED emissions inputs
             MOD_lat_safe_array(counter,1) = burn_lat_cur ; 
             MOD_lon_safe_array(counter,1) = burn_lon_cur ; 

              counter = counter +1 

             if counter == 1000000
                 return
             end

         end

     end


end
 i
end




% stopped run with 
% i = 32
% counter =  4207921
% burn_count = 87354
% j = 21 

SMAP_row_safe_array(isnan(SMAP_row_safe_array)) = [] ;
SMAP_col_safe_array(isnan(SMAP_col_safe_array)) = [] ;
SMAP_row_9km_safe_array(isnan(SMAP_row_9km_safe_array)) = [] ;
SMAP_col_9km_safe_array(isnan(SMAP_col_9km_safe_array)) = [] ;
EASE_lat_safe_array(isnan(EASE_lat_safe_array)) = [] ;
EASE_lon_safe_array(isnan(EASE_lon_safe_array)) = [] ;
Burn_date_safe_array(isnat(Burn_date_safe_array)) = [] ;

MOD_lat_safe_array(isnan(MOD_lat_safe_array)) = [] ;
MOD_lon_safe_array(isnan(MOD_lon_safe_array)) = [] ;

MODIS_landcover_array(isnan(MOD_lat_safe_array)) = [] ;
MODIS_landcover_array(isnan(MODIS_landcover_array)) = [] ;


Koepp_G_landcover_array(isnan(MOD_lat_safe_array)) = [] ;


save('F:\MODIS\MCD_peat\processed\EASE_lat_safe_array','EASE_lat_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\EASE_lon_safe_array','EASE_lon_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Burn_date_safe_array','Burn_date_safe_array','-v7.3')   ;

save('F:\MODIS\MCD_peat\processed\MODIS_landcover_array','MODIS_landcover_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Koepp_G_landcover_array','Koepp_G_landcover_array','-v7.3')   ;

save('F:\MODIS\MCD_peat\processed\MOD_lat_safe_array','MOD_lat_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\MOD_lon_safe_array','MOD_lon_safe_array','-v7.3')   ;






%% reclassify based on Van Wees Gfed 500. Load Koeppen Geiger first 

cd('F:\koeppen_geiger\1991_2020')



[Koeppen_G_01deg, Koeppen_G_01deg_Ref] = readgeoraster('koppen_geiger_0p1.tif') ; 
Koeppen_G_01deg = single(Koeppen_G_01deg) ; 
Koeppen_G_01deg(Koeppen_G_01deg == 0) = NaN ; 
[Geogrid_Koeppen_G_lat, Geogrid_Koeppen_G_lon] = geographicGrid(Koeppen_G_01deg_Ref) ; 




save('F:\koeppen_geiger\processed\Koeppen_G_01deg','Koeppen_G_01deg','-v7.3')   ;
save('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lat','Geogrid_Koeppen_G_lat','-v7.3')   ;
save('F:\koeppen_geiger\processed\Geogrid_Koeppen_G_lon','Geogrid_Koeppen_G_lon','-v7.3')   ;



% notes for reclassifying IGBP based on Koep G. Maybe juts Classify based
% on Arid tropical --- temperate ---- cold polar







%%
clear

load('F:\MODIS\MCD_peat\processed\MODIS_landcover_array')   ;
load('F:\MODIS\MCD_peat\processed\Koepp_G_landcover_array')   ;

% these classes will be represented from 1-17
Biomes_GFED500 = vertcat("Forest boreal", "Sparse boreal forest","Tundra","Forest tropical",...
    "Forest temperate","Temperate mosaic","Shrublands tropical","Shrublands temperate",...
    "Grasslands temperate","Grasslands tropical","Savanna woody","Savanna open",...
    "Croplands tropical", "Croplands temperate", "Croplands boreal","Wetlands","Urban") ; 




Gfed_500_biomes = NaN(size(MODIS_landcover_array,1),1) ; 


for i = 1:length(MODIS_landcover_array)

    dummy_MOD = MODIS_landcover_array(i,:) ; 
    dummy_KoepG = Koepp_G_landcover_array(i,:) ;  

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
            Gfed_500_biomes(i,:) = 12 ; 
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
            Gfed_500_biomes(i,:) = 15 ; 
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
% 295 NAN, assume some default values for these pixels, cause who cares.

save('F:\koeppen_geiger\processed\Gfed_500_biomes','Gfed_500_biomes','-v7.3')   ;



CC_array_GFED500_max = NaN(17,6) ; 
CC_array_GFED500_min = NaN(17,6) ;

CC_array_GFED500_min(1:3,1) = 0.1 ; 
CC_array_GFED500_max(1:3,1) = 0.3 ;
CC_array_GFED500_min(1:3,2) = 0.3 ; 
CC_array_GFED500_max(1:3,2) = 0.7 ;
CC_array_GFED500_min(1:3,3) = 0.7 ; 
CC_array_GFED500_max(1:3,3) = 1 ;
CC_array_GFED500_min(1:3,4) = 0.7 ; 
CC_array_GFED500_max(1:3,4) = 1 ;

% leaf and root
CC_array_GFED500_max(:,5) = 1 ; 
CC_array_GFED500_min(:,5) = 0.9 ;
CC_array_GFED500_max(:,6) = 0.1 ; 
CC_array_GFED500_min(:,6) = 0 ;

CC_array_GFED500_min(4,1) = 0.2 ; 
CC_array_GFED500_max(4,1) = 0.4 ;
CC_array_GFED500_min(4,2) = 0.3 ; 
CC_array_GFED500_max(4,2) = 0.7 ;
CC_array_GFED500_min(4,3) = 0.7 ; 
CC_array_GFED500_max(4,3) = 1 ;
CC_array_GFED500_min(4,4) = 0.8 ; 
CC_array_GFED500_max(4,4) = 1 ;

CC_array_GFED500_min(5:6,1) = 0.3 ; 
CC_array_GFED500_max(5:6,1) = 0.5 ;
CC_array_GFED500_min(5:6,2) = 0.2 ; 
CC_array_GFED500_max(5:6,2) = 0.6 ;
CC_array_GFED500_min(5:6,3) = 0.5 ; 
CC_array_GFED500_max(5:6,3) = 1 ;
CC_array_GFED500_min(5:6,4) = 0.7 ; 
CC_array_GFED500_max(5:6,4) = 1 ;

CC_array_GFED500_min(7:8,1) = 0.4 ; 
CC_array_GFED500_max(7:8,1) = 0.6 ;
CC_array_GFED500_min(7:8,2) = 0.3 ; 
CC_array_GFED500_max(7:8,2) = 0.7 ;
CC_array_GFED500_min(7:8,3) = 0.8 ; 
CC_array_GFED500_max(7:8,3) = 1 ;
CC_array_GFED500_min(7:8,4) = 0.8 ; 
CC_array_GFED500_max(7:8,4) = 1 ;

CC_array_GFED500_min(9:12,1) = 0.3 ; 
CC_array_GFED500_max(9:12,1) = 0.5 ;
CC_array_GFED500_min(9:12,2) = 0.2 ; 
CC_array_GFED500_max(9:12,2) = 0.6 ;
CC_array_GFED500_min(9:12,3) = 0.6 ; 
CC_array_GFED500_max(9:12,3) = 1 ;
CC_array_GFED500_min(9:12,4) = 0.7 ; 
CC_array_GFED500_max(9:12,4) = 1 ;

CC_array_GFED500_min(13:15,1) = 0.4 ; 
CC_array_GFED500_max(13:15,1) = 0.6 ;
CC_array_GFED500_min(13:15,2) = 0.3 ; 
CC_array_GFED500_max(13:15,2) = 0.7 ;
CC_array_GFED500_min(13:15,3) = 0.4 ; 
CC_array_GFED500_max(13:15,3) = 1 ;
CC_array_GFED500_min(13:15,4) = 0.8 ; 
CC_array_GFED500_max(13:15,4) = 1 ;


CC_array_GFED500_min(16:17,1) = 0.2 ; 
CC_array_GFED500_max(16:17,1) = 0.4 ;
CC_array_GFED500_min(16:17,2) = 0.4 ; 
CC_array_GFED500_max(16:17,2) = 0.6 ;
CC_array_GFED500_min(16:17,3) = 0.7 ; 
CC_array_GFED500_max(16:17,3) = 1 ;
CC_array_GFED500_min(16:17,4) = 0.8 ; 
CC_array_GFED500_max(16:17,4) = 1 ;



save('F:\koeppen_geiger\processed\CC_array_GFED500_min','CC_array_GFED500_min')   ;
save('F:\koeppen_geiger\processed\CC_array_GFED500_max','CC_array_GFED500_max')   ;








%% Koeppen Geiger legend of classes

% 
% Legend linking the numeric values in the maps to the Köppen-Geiger classes.
% The RGB colors used in Beck et al. (2023) are provided between brackets.
% 
%     1:  Af   Tropical, rainforest                  [0 0 255]
%     2:  Am   Tropical, monsoon                     [0 120 255]
%     3:  Aw   Tropical, savannah                    [70 170 250]
%     4:  BWh  Arid, desert, hot                     [255 0 0]
%     5:  BWk  Arid, desert, cold                    [255 150 150]
%     6:  BSh  Arid, steppe, hot                     [245 165 0]
%     7:  BSk  Arid, steppe, cold                    [255 220 100]
%     8:  Csa  Temperate, dry summer, hot summer     [255 255 0]
%     9:  Csb  Temperate, dry summer, warm summer    [200 200 0]
%     10: Csc  Temperate, dry summer, cold summer    [150 150 0]
%     11: Cwa  Temperate, dry winter, hot summer     [150 255 150]
%     12: Cwb  Temperate, dry winter, warm summer    [100 200 100]
%     13: Cwc  Temperate, dry winter, cold summer    [50 150 50]
%     14: Cfa  Temperate, no dry season, hot summer  [200 255 80]
%     15: Cfb  Temperate, no dry season, warm summer [100 255 80]
%     16: Cfc  Temperate, no dry season, cold summer [50 200 0]
%     17: Dsa  Cold, dry summer, hot summer          [255 0 255]
%     18: Dsb  Cold, dry summer, warm summer         [200 0 200]
%     19: Dsc  Cold, dry summer, cold summer         [150 50 150]
%     20: Dsd  Cold, dry summer, very cold winter    [150 100 150]
%     21: Dwa  Cold, dry winter, hot summer          [170 175 255]
%     22: Dwb  Cold, dry winter, warm summer         [90 120 220]
%     23: Dwc  Cold, dry winter, cold summer         [75 80 180]
%     24: Dwd  Cold, dry winter, very cold winter    [50 0 135]
%     25: Dfa  Cold, no dry season, hot summer       [0 255 255]
%     26: Dfb  Cold, no dry season, warm summer      [55 200 255]
%     27: Dfc  Cold, no dry season, cold summer      [0 125 125]
%     28: Dfd  Cold, no dry season, very cold winter [0 70 95]
%     29: ET   Polar, tundra                         [178 178 178]
%     30: EF   Polar, frost                          [102 102 102]
% 
% Please cite Beck et al. (2023) when using the maps in any publication:
% 
%    Beck, H. E., T. R. McVicar, N. Vergopolan, A. Berg, N. J. Lutsko, A. Dufour,
%    Z. Zeng, X. Jiang, A. I. J. M. van Dijk, and D. G. Miralles. High-resolution
%    (1 km) Köppen-Geiger maps for 1901–2099 based on constrained CMIP6 
%    projections, Scientific Data 10, 724 (2023).




%% MJB build array to separate aboveground biomass into fractions
% roughly do tree / shrub / grassland

% Biomes_GFED500 = vertcat("Forest boreal", "Sparse boreal forest","Tundra","Forest tropical",...
%     "Forest temperate","Temperate mosaic","Shrublands tropical","Shrublands temperate",...
%     "Grasslands temperate","Grasslands tropical","Savanna woody","Savanna open",...
%     "Croplands tropical", "Croplands temperate", "Croplands boreal","Wetlands","Urban") ; 



AGB_stem_leaf_grass_ratio = NaN(17,3) ;


% all forest
AGB_stem_leaf_grass_ratio(1:2,1) = 0.8 ; 
AGB_stem_leaf_grass_ratio(1:2,2) = 0.1 ;
AGB_stem_leaf_grass_ratio(1:2,3) = 0.1 ; 

AGB_stem_leaf_grass_ratio(4:5,1) = 0.8 ; 
AGB_stem_leaf_grass_ratio(4:5,2) = 0.1 ;
AGB_stem_leaf_grass_ratio(4:5,3) = 0.1 ; 

% savanna etc.
AGB_stem_leaf_grass_ratio(11,1) = 0.6 ; 
AGB_stem_leaf_grass_ratio(11,2) = 0.2 ;
AGB_stem_leaf_grass_ratio(11,3) = 0.2 ; 

AGB_stem_leaf_grass_ratio(12,1) = 0.6 ; 
AGB_stem_leaf_grass_ratio(12,2) = 0.2 ;
AGB_stem_leaf_grass_ratio(12,3) = 0.2 ; 


% shrubland and mosaic and tundra
AGB_stem_leaf_grass_ratio(7:8,1) = 0.5 ; 
AGB_stem_leaf_grass_ratio(7:8,2) = 0.25 ;
AGB_stem_leaf_grass_ratio(7:8,3) = 0.25 ; 

AGB_stem_leaf_grass_ratio(6,1) = 0.5 ; 
AGB_stem_leaf_grass_ratio(6,2) = 0.25 ;
AGB_stem_leaf_grass_ratio(6,3) = 0.25 ;

AGB_stem_leaf_grass_ratio(3,1) = 0.5 ; 
AGB_stem_leaf_grass_ratio(3,2) = 0.25 ;
AGB_stem_leaf_grass_ratio(3,3) = 0.25 ;

% grassland cropland

AGB_stem_leaf_grass_ratio(9:10,1) = 0.05 ; 
AGB_stem_leaf_grass_ratio(9:10,2) = 0.95 ;
AGB_stem_leaf_grass_ratio(9:10,3) = 0.0 ; 

AGB_stem_leaf_grass_ratio(13:15,1) = 0.05 ; 
AGB_stem_leaf_grass_ratio(13:15,2) = 0.95 ;
AGB_stem_leaf_grass_ratio(13:15,3) = 0.0 ; 

% wetland urban
AGB_stem_leaf_grass_ratio(16,1) = 0.05 ; 
AGB_stem_leaf_grass_ratio(16,2) = 0.95 ;
AGB_stem_leaf_grass_ratio(16,3) = 0.0 ; 

AGB_stem_leaf_grass_ratio(17,1) =  0.5 ; 
AGB_stem_leaf_grass_ratio(17,2) = 0.25 ;
AGB_stem_leaf_grass_ratio(17,3) = 0.25 ;


save('F:\koeppen_geiger\processed\AGB_stem_leaf_grass_ratio','AGB_stem_leaf_grass_ratio')   ;



