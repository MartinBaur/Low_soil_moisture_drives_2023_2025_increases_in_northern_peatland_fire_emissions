%% MJB 22.01.2025 Read MCD64A1_v061
clear
% should be 0-17 vertical tiles and 0-35 horizontal tiles. For efficiancy
% we probably need to exclude all tiles that are not peat right away. This
% should alread cut down data quite a bit. The afterwards it should



cd('F:\MODIS\MCD64A1_v061_BA_monthly')



filelist_per_tile = string(ls('*h09v05*')) ; 

dummyfile_info = hdfinfo(filelist_per_tile(1)) ; 

dummyfile_read = hdfread(filelist_per_tile(1),'Burn Date') ; 
dummyfile_read = dummyfile_read(:) ; 
dummyfile_read((dummyfile_read <= 0)) = [] ; 



% no burn = 0, fill value = -1, water = -2 


%% MJB read Peatland percentage ML and reproject to 9km EASE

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


peat_percent_EASE_9km = interp2(peat_lon_grid,peat_lat_grid,peat_percentage_full_grid,EASE_2_0_lon_9km,EASE_2_0_lat_9km) ; 

peat_percent_EASE_9km(peat_percent_EASE_9km <= 0) = NaN ;  
save('F:\peat_fraction\peat_percent_EASE_9km','peat_percent_EASE_9km') ; 


% peat is done. Use for selection of SMAP pixels and for subsetting of
% MODIS burned area. Base this on code from NatGeosci project.

%% reduce the number of tiles by getting a list of tiles overlapping with peat

load('F:\peat_fraction\peat_percent_EASE_9km','peat_percent_EASE_9km') ; 
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')




% get one tile each for all h and v


fileslist_all_h_all_v = string() ; 
h_count_str = vertcat("01","02","03","04","05","06","07","08","09","10","11",...
    "12","13","14","15","16","17","18","19","20","21","22","23","24","25","26",...
    "27","28","29","30","31","32","33","34","35") ; 

v_count_str = vertcat("01","02","03","04","05","06","07","08","09","10","11",...
    "12","13","14","15","16","17") ; 


cd('F:\MODIS\MCD64A1_v061_BA_monthly')
% 0-17 vertical tiles and 0-35 horizontal tiles
counter = 1 ; 
for h_count = 1:35
    for v_count = 1:17

        h_count_str_cur = h_count_str(h_count) ; 
        v_count_str_cur = v_count_str(v_count) ; 



        % build search string
        search_string = strcat('*h',h_count_str_cur,'v',v_count_str_cur,'*') ; 

        list_files_cur = string(ls(search_string)) ; 

        % just take the first files and add them to a list. only for
        % checking extents
        fileslist_all_h_all_v(counter,:) = list_files_cur(1) ; 
        counter = counter + 1 ; 


    end    
    h_count
end

fileslist_all_h_all_v(fileslist_all_h_all_v == "") = [] ; 
save('F:\MODIS\MCD_peat\ancil\fileslist_all_h_all_v','fileslist_all_h_all_v') ;



%% now use the individual files to check which tiles overlap with peat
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


tiles_list_peat_50 = string() ; 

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
if (max(peat_percent_extract(:))) > 50

    tiles_list_peat_50(counter,1) = string(strcat('h',horz_tile_number,'v',vert_tile_number)) ; 
    counter = counter + 1 ;
else

end


i
end

save('F:\MODIS\MCD_peat\ancil\tiles_list_peat_50','tiles_list_peat_50') ;


sum(peat_percent_EASE_9km > 80,'all')
% 14792 pix above 50% 
% only 3608 pix above 80%



% load('E:\Daten Baur\Matlab files\means_über_zeitreihe\Coastlines.mat')
% 
% 
% Fig_Panel = figure
% h1 = pcolor(EASE_2_0_lon_9km,EASE_2_0_lat_9km, peat_percent_EASE_9km) ;
% set(h1,'LineStyle','none')
% shading flat
% hold on
% colormap('parula') 
% clim([50  100])
% hcb=colorbar;
% ylabel(hcb,'percentag peatland ([%])','FontSize',18)
% xlabel('longitude')
% ylabel('latitude')
% xticks(-160:80:160)
% yticks(-80:40:80)
% plot(CoastlineLon, CoastlineLat,'Color','k');
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\Peatland_percentage_ML_50_100','png')
% close 



%% fit in MODIS lat and lon calculations no idea why one can't just download that


R = 6371007.181 ; 
T = 1111950 ; 
xmin = -20015109  ; 
ymax = 10007555 ;
w = T /2400 ;



% inverse mapping from row col and tile to latlon
% irow = 30 ;  % row and col in tile
% jcol = 30 ;
% H  = 5 ;  % tile horz and vert number
% V = 5 ;
% 
% 
% x = (j + 0.5)*w + H*T + xmin ;
% y = ymax - (i + 0.5)*w - V*T ;
% 
% latcalc = y/R ; 
% loncalc = x /R*cos(latcalc) ;
% 
% latcalcd = rad2deg(latcalc) ; 
% loncalcd = rad2deg(loncalc) ;


%% Now go into MODIS burned area to detect fires on peatlands. Match fires with SMAP SM pixels
clear 


cd('F:\MODIS\MCD_peat\ancil')

load('fileslist_all_h_all_v.mat')
load('tiles_list_peat_50.mat')
cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 


R = 6371007.181 ; 
T = 1111950 ; 
xmin = -20015109  ; 
ymax = 10007555 ;
w = T /2400 ;





EASE_SMAP_9km_row_index = repmat((1:1624)',[1 3856]) ; 
EASE_SMAP_9km_col_index = repmat((1:3856),[1624 1]) ; 


% pre allocate

SMAP_row_safe_array = NaN(1000000,1) ;
SMAP_col_safe_array = NaN(1000000,1) ;
EASE_lat_safe_array = NaN(1000000,1) ; 
EASE_lon_safe_array = NaN(1000000,1) ;
Burn_date_safe_array = NaT(1000000,1) ; 
SMAP_row_9km_safe_array = NaN(1000000,1) ; 
SMAP_col_9km_safe_array = NaN(1000000,1) ; 
MOD_lat_safe_array = NaN(1000000,1) ; 
MOD_lon_safe_array = NaN(1000000,1) ;

MOD_peat_burn_peat_perc_array = NaN(1000000,1) ;

MOD_fire_Gfed500_BA_array = NaN(1000000,1) ; 
MOD_fire_Gfed500_Burn_peat_perc_array = NaN(1000000,1) ; 
MOD_fire_Gfed500_AG_ToT_array = NaN(1000000,1) ; 
MOD_fire_Gfed500_BG_ToT_array = NaN(1000000,1) ; 


% test = ls('*A2025*') ;

cd('F:\GFED_500m')
folderlist_Gfed = string(ls('*500m*')) ; 
folderlist_Gfed(contains(folderlist_Gfed,".zip")) = [] ; 
% remove everyting before 2014
folderlist_Gfed = folderlist_Gfed(13:21); 

counter = 1 ; 



% loop through all tiles with more than 50% peat. I guess we read per tile
% and then extract all 
for i = 1:length(tiles_list_peat_50)


curent_tile = tiles_list_peat_50(i) ; 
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

             % only now extract burn date
             Burned_Date_keep = Burned_Date(MODtile_row(burn_count),MODtile_col(burn_count)) ; 
             % coversion
             Burned_Datetime_keep = datetime(Year_Atr,1,Burned_Date_keep) ; 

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

             % keep MOD latlon for match wit GFED emissions inputs
             MOD_lat_safe_array(counter,1) = burn_lat_cur ; 
             MOD_lon_safe_array(counter,1) = burn_lon_cur ; 

             % keep peat percentage for safe
             MOD_peat_burn_peat_perc_array(counter,1) = peat_percent_extract(SMAP_row, SMAP_col) ; 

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

MOD_peat_burn_peat_perc_array(isnan(MOD_peat_burn_peat_perc_array)) = [] ;


save('F:\MODIS\MCD_peat\processed\SMAP_row_safe_array_25','SMAP_row_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_col_safe_array_25','SMAP_col_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_row_9km_safe_array_25','SMAP_row_9km_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_col_9km_safe_array_25','SMAP_col_9km_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\EASE_lat_safe_array_25','EASE_lat_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\EASE_lon_safe_array_25','EASE_lon_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Burn_date_safe_array_25','Burn_date_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\MOD_lat_safe_array_25','MOD_lat_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\MOD_lon_safe_array_25','MOD_lon_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\MOD_peat_burn_peat_perc_array','MOD_peat_burn_peat_perc_array','-v7.3')   ;



 cd('F:\MODIS\MCD_peat\processed')



%%
clear

cd('F:\MODIS\MCD_peat')


load('F:\MODIS\MCD_peat\processed\SMAP_row_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\SMAP_col_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\EASE_lat_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\EASE_lon_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array')   ;
load('F:\MODIS\MCD_peat\processed\SMAP_row_9km_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\SMAP_col_9km_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\SMAP_row_safe_array_25')    ;
load('F:\MODIS\MCD_peat\processed\SMAP_col_safe_array_25')    ;
load('F:\MODIS\MCD_peat\processed\EASE_lat_safe_array_25')    ;
load('F:\MODIS\MCD_peat\processed\EASE_lon_safe_array_25')    ;
load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array_25')   ;
load('F:\MODIS\MCD_peat\processed\SMAP_row_9km_safe_array_25')    ;
load('F:\MODIS\MCD_peat\processed\SMAP_col_9km_safe_array_25')    ;

% now use methods from Natgeosci paper to detect fire events in SMAP pixels
% see if we get a decent number of fires per SMAP pixel. Maybe change
% methodology a little?

% find unique SMAP row and col pixels wit burns
[SMAP_rowcol_9km_unique, ia, ib] = unique([SMAP_row_9km_safe_array SMAP_col_9km_safe_array],'rows') ; 
 SMAP_latlon_9km_unique = [EASE_lat_safe_array(ia) EASE_lon_safe_array(ia)] ; 




SMAP_peat_eventslist = cell(2746,1) ; 
SMAP_peat_events_distri = cell(2746,1) ; 
SMAP_peat_events_datetime_distri = cell(2746,1) ; 

SMAP_peat_events_rowcol = NaN(2746,2) ; 
SMAP_peat_events_latlon = NaN(2746,2) ; 

pixelcount = 1 ; 

% this is i = 90 with following ys and xs and fire end in repeat fires is
% wrong
% ys = 103 ; xs =   688 ; 

find(SMAP_rowcol_9km_unique(:,1) == 103 & SMAP_rowcol_9km_unique(:,2) == 688)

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



save('F:\MODIS\MCD_peat\processed\SMAP_peat_eventslist_25','SMAP_peat_eventslist','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_distri_25','SMAP_peat_events_distri','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_datetime_distri_25','SMAP_peat_events_datetime_distri','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_rowcol_25','SMAP_peat_events_rowcol','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_latlon_25','SMAP_peat_events_latlon','-v7.3')   ;


save('F:\MODIS\MCD_peat\processed\SMAP_peat_eventslist','SMAP_peat_eventslist','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_distri','SMAP_peat_events_distri','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_datetime_distri','SMAP_peat_events_datetime_distri','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_rowcol','SMAP_peat_events_rowcol','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\SMAP_peat_events_latlon','SMAP_peat_events_latlon','-v7.3')   ;




% 
% % make a map plot with peatland and identified pixels
% load('E:\Daten Baur\Matlab files\means_über_zeitreihe\Coastlines.mat')
% 
% Fig_Panel = figure
% h1 = pcolor(EASE_2_0_lon_9km,EASE_2_0_lat_9km, peat_percent_EASE_9km) ;
% set(h1,'LineStyle','none')
% shading flat
% hold on
% colormap('parula') 
% clim([50  100])
% hcb=colorbar;
% ylabel(hcb,'percentag peatland ([%])','FontSize',18)
% xlabel('longitude')
% ylabel('latitude')
% xticks(-160:80:160)
% yticks(-80:40:80)
% plot(CoastlineLon, CoastlineLat,'Color','k');
% % here all fires 50
% %plot(SMAP_latlon_9km_unique(:,2), SMAP_latlon_9km_unique(:,1),'.r');
% % here with events 200
% plot(SMAP_peat_event200_latlon(:,2), SMAP_peat_event200_latlon(:,1),'.r');
% legend('','','SMAP pixels with fire eventsize > 300','FontSize',20)
% fontsize(Fig_Panel,18,'points') ; 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\Peatland_percentage_ML_fire_events300','png')
% close 






%% now check for large fires
clear


% load('F:\MODIS\MCD_peat\processed\SMAP_peat_eventslist')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_distri')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_datetime_distri')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_rowcol')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_latlon')   ;

% load('F:\MODIS\MCD_peat\processed\SMAP_peat_eventslist_25')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_distri_25')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_datetime_distri_25')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_rowcol_25')   ;
% load('F:\MODIS\MCD_peat\processed\SMAP_peat_events_latlon_25')   ;
% 
% 
% 
% 
% 
% SMAP_peat_event_count = NaN(1200,1) ; 
% SMAP_peat_event200_rowcol = NaN(1200,2) ; 
% SMAP_peat_event200_latlon = NaN(1200,2) ; 
% 
% counter = 1 ; 
% % i = 113
% for i = 1:826
% 
%     dummy_fire_count = SMAP_peat_eventslist{i,1} ; 
%     dummy_fire_count = dummy_fire_count.event_count ; 
% 
%     for j = 1:length(dummy_fire_count)
% 
%         cur_fire_count = dummy_fire_count(j) ; 
%         SMAP_peat_event_count(counter,1) = cur_fire_count ; 
%         counter = counter +1 ; 
% 
%         if cur_fire_count > 300
% 
%             SMAP_peat_event200_rowcol(i,:) = SMAP_peat_events_rowcol(i,:) ; 
%             SMAP_peat_event200_latlon(i,:) = SMAP_peat_events_latlon(i,:) ;             
% 
% 
%         end
% 
%     end
% 
% 
% end
% 
% 
% SMAP_peat_event200_rowcol(isnan(SMAP_peat_event200_rowcol(:,1)),:) = [] ; 
% SMAP_peat_event200_latlon(isnan(SMAP_peat_event200_latlon(:,1)),:) = [] ; 
% size(SMAP_peat_event200_latlon)
% 
% 
% Fig_Panel = figure ; 
% h1 = histogram(SMAP_peat_event_count) ;
% ylabel('count [-]')
% xlabel('fire size [MODIS pixels / SMAP pixel]')
% title('Peat fire size threshold was > 50')
% fontsize(Fig_Panel,18,'points')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\Peatland_event_count_all','png')
% close 
% 
% 












