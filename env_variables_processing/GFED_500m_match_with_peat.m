%% MJB test GFED 500 m
clear

% if they detect more at GFED 500m as they use 30m remote sensing as well.
% not the exact same period, stops 2022 but still worth checkign if fire
% detections are wastly different
cd('F:\GFED_500m')


cd('F:\GFED_500m\500m_2019')
ncinfo_GFED500_file = ncinfo('F:\GFED_500m\500m_2019\Model500m_2002-2022yr_h06v03_2019.nc') ; 
testread_BA = ncread('F:\GFED_500m\500m_2019\Model500m_2002-2022yr_h06v03_2019.nc','/MOD_Grid/burned_area/BA_TOT') ; 
% 'g C m^-2 month^-1'


% Idea is to report the processing done for MODIS burned area product.
% Difference is though that GFED500m only reports burned area per month,
% not timing of a firee on 500m but should be similar just locate it in the
% middle of the month unless there is meta information on the burn dates



load('F:\peat_fraction\peat_percent_EASE_9km','peat_percent_EASE_9km') ; 
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\MODIS\MCD_peat\ancil\tiles_list_peat_50','tiles_list_peat_50') ;



%% Now go through GFED5 500m and detect fires
clear 


cd('F:\MODIS\MCD_peat\ancil')

load('fileslist_all_h_all_v.mat')
load('tiles_list_peat_50.mat')
cd('F:\MODIS\MCD_peat\ancil')
MODIS_tiles_coordinates = readtable('MODIS_tiles_coordinates.txt') ; 


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 


EASE_SMAP_9km_row_index = repmat((1:1624)',[1 3856]) ; 
EASE_SMAP_9km_col_index = repmat((1:3856),[1624 1]) ; 


% pre allocate

Gfed500_SMAP_row_safe_array = NaN(1000000,1) ;
Gfed500_SMAP_col_safe_array = NaN(1000000,1) ;
Gfed500_EASE_lat_safe_array = NaN(1000000,1) ; 
Gfed500_EASE_lon_safe_array = NaN(1000000,1) ;
Gfed500_Burn_date_safe_array = NaT(1000000,1) ; 
Gfed500_SMAP_row_9km_safe_array = NaN(1000000,1) ; 
Gfed500_SMAP_col_9km_safe_array = NaN(1000000,1) ; 


Gfed500_BA_array = NaN(1000000,1) ; 
Gfed500_Burn_peat_perc_array = NaN(1000000,1) ; 
Gfed500_AG_ToT_array = NaN(1000000,1) ; 
Gfed500_BG_ToT_array = NaN(1000000,1) ; 


R = 6371007.181 ; 
T = 1111950 ; 
xmin = -20015109  ; 
ymax = 10007555 ;
w = T /2400 ;


startYear = 2014;
endYear = 2022;
months = (datetime(startYear,1,15):calmonths(1):datetime(endYear,12,15))';
Gfed500_datetimes = dateshift(months, 'start', 'month') + days(14);  % 1st + 14 = 15th


Gfed_info = ncinfo('F:\GFED_500m\500m_2022\Model500m_2002-2022yr_h32v09_2022.nc') ; 


counter = 1 ; 

cd('F:\GFED_500m')
folderlist_Gfed = string(ls('*500m*')) ; 
folderlist_Gfed(contains(folderlist_Gfed,".zip")) = [] ; 
% remove everyting before 2014
folderlist_Gfed = folderlist_Gfed(13:21); 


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
    % imagesc(EASE_lon_extract(1,:),EASE_lat_extract(:,1),peat_percent_extract) ; clim([0 1]) ; hold on % this is correct but reverse yaxis
    % set(gca, 'YDir', 'normal')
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


    % figure ; plot(MOD_tile_burned_lon,MOD_tile_burned_lat,'r*')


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
        

            

              
            % imagesc(BA_Gfed_sum) ; hold on ; clim([0 4])
            % plot(MODtile_col,MODtile_row,'r*')

             cur_MODtile_row = MODtile_row(burn_count,1) ; 
             cur_MODtile_col = MODtile_col(burn_count,1) ; 

             BA_Gfed500_dummy = squeeze(BA_array(cur_MODtile_row,cur_MODtile_col,:))  ; 
             AG_TOT_Gfed500_dummy = squeeze(AG_TOT_array(cur_MODtile_row,cur_MODtile_col,:))  ;       
             BG_TOT_Gfed500_dummy = squeeze(BG_TOT_array(cur_MODtile_row,cur_MODtile_col,:))  ;    

             Burned_Date_keep = Gfed500_datetimes(~isnan(BA_Gfed500_dummy)) ; 
             AG_TOT_keep = AG_TOT_Gfed500_dummy(~isnan(BA_Gfed500_dummy)) ;     
             BG_TOT_keep = BG_TOT_Gfed500_dummy(~isnan(BA_Gfed500_dummy)) ;  
             BA_Gfed500_keep =  BA_Gfed500_dummy(~isnan(BA_Gfed500_dummy)) ; 

             % get SMAP row and col relative to whole grid not sub tile
          
             EASE_9km_row_extract_find = EASE_9km_row_extract(SMAP_row,SMAP_col) ; 
             EASE_9km_col_extract_find = EASE_9km_col_extract(SMAP_row,SMAP_col) ;             

             Gfed500_SMAP_row_safe_array(counter:counter+length(Burned_Date_keep)-1,1) = SMAP_row ;
             Gfed500_SMAP_col_safe_array(counter:counter+length(Burned_Date_keep)-1,1) = SMAP_col ; 
             Gfed500_SMAP_row_9km_safe_array(counter:counter+length(Burned_Date_keep)-1,1) = EASE_9km_row_extract_find ;
             Gfed500_SMAP_col_9km_safe_array(counter:counter+length(Burned_Date_keep)-1,1) = EASE_9km_col_extract_find ; 
             Gfed500_EASE_lat_safe_array(counter:counter+length(Burned_Date_keep)-1,1) = EASE_lat_extract(SMAP_row,SMAP_col) ; 
             Gfed500_EASE_lon_safe_array(counter:counter+length(Burned_Date_keep)-1,1) = EASE_lon_extract(SMAP_row,SMAP_col) ; 
             Gfed500_Burn_date_safe_array(counter:counter+length(Burned_Date_keep)-1,1) = Burned_Date_keep ; 

             % save peat data 
             Gfed500_Burn_peat_perc_array(counter:counter+length(Burned_Date_keep)-1,1) = peat_percent_extract(SMAP_row, SMAP_col) ; 
             % save emissions
             Gfed500_AG_ToT_array(counter:counter+length(Burned_Date_keep)-1,1) = AG_TOT_keep ;             
             Gfed500_BG_ToT_array(counter:counter+length(Burned_Date_keep)-1,1) = BG_TOT_keep ; 
             Gfed500_BA_array(counter:counter+length(Burned_Date_keep)-1,1) = BA_Gfed500_keep ; 



              counter = counter + length(Burned_Date_keep)   
              

             if counter == 1000000 
                 return
             end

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


% sum(isnan(Gfed500_BG_ToT_array))
% sum(~isnan(Gfed500_BA_array))
%  sum(~mask)
% size(Gfed500_BG_ToT_array)

% sum(~isnan(Gfed500_BG_ToT_array))
% sum(~isnan(Gfed500_AG_ToT_array))


save('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_row_safe_array','Gfed500_SMAP_row_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_col_safe_array','Gfed500_SMAP_col_safe_array','-v7.3')   ;

save('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_row_9km_safe_array','Gfed500_SMAP_row_9km_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_col_9km_safe_array','Gfed500_SMAP_col_9km_safe_array','-v7.3')   ;

save('F:\MODIS\MCD_peat\processed\Gfed500_EASE_lat_safe_array','Gfed500_EASE_lat_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Gfed500_EASE_lon_safe_array','Gfed500_EASE_lon_safe_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Gfed500_Burn_date_safe_array','Gfed500_Burn_date_safe_array','-v7.3')   ;


save('F:\MODIS\MCD_peat\processed\Gfed500_Burn_peat_perc_array','Gfed500_Burn_peat_perc_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Gfed500_AG_ToT_array','Gfed500_AG_ToT_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Gfed500_BG_ToT_array','Gfed500_BG_ToT_array','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\Gfed500_BA_array','Gfed500_BA_array','-v7.3')   ;



% sum(isnan(Gfed500_BG_ToT_array) & isnan(Gfed500_AG_ToT_array) )
% sum()







% Fig_Panel = figure('units','centimeters','position',[10 2 40 24])  ;
% h1 = histogram(Gfed500_Burn_date_safe_array,50) ; hold on
% h2 = histogram(Burn_date_safe_array,50) ;
% xlabel('Study period')
% ylabel('Number of detected 500m burns')
% legend('Gfed 500m BA','MODIS BA')
% fontsize(Fig_Panel,18,'points') ; 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\BA_comparison_Gfed500_MODIS','png')
% close 






%% now get actual events list 



clear
cd('F:\MODIS\MCD_peat\processed')



load('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_row_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_col_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\Gfed500_EASE_lat_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\Gfed500_EASE_lon_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\Gfed500_Burn_date_safe_array')   ;
load('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_row_9km_safe_array')    ;
load('F:\MODIS\MCD_peat\processed\Gfed500_SMAP_col_9km_safe_array')    ;



% now use methods from Natgeosci paper to detect fire events in SMAP pixels
% see if we get a decent number of fires per SMAP pixel. Maybe change
% methodology a little?

% find unique SMAP row and col pixels wit burns
[SMAP_rowcol_9km_unique, ia, ib] = unique([Gfed500_SMAP_row_9km_safe_array Gfed500_SMAP_col_9km_safe_array],'rows') ; 
[SMAP_latlon_9km_unique, ia, ib] = unique([Gfed500_EASE_lat_safe_array Gfed500_EASE_lon_safe_array],'rows') ; 

% [SMAP_rowcol_9km_unique2, ia, ib] = unique([SMAP_row_9km_safe_array SMAP_col_9km_safe_array],'rows') ; 
% [SMAP_latlon_9km_unique2, ia, ib] = unique([EASE_lat_safe_array EASE_lon_safe_array],'rows') ; 



GFED_SMAP_peat_eventslist = cell(2746,1) ; 
GFED_SMAP_peat_events_distri = cell(2746,1) ; 
GFED_SMAP_peat_events_datetime_distri = cell(2746,1) ; 

GFED_SMAP_peat_events_rowcol = NaN(2746,2) ; 
GFED_SMAP_peat_events_latlon = NaN(2746,2) ; 

pixelcount = 1 ; 

for i = 1:size(SMAP_rowcol_9km_unique,1)

    % find rowcol and latlon for each burned pixel
    SMAP_rowcol_9km_unique_cur = SMAP_rowcol_9km_unique(i,:) ; 
    SMAP_latlon_9km_unique_cur = SMAP_latlon_9km_unique(i,:) ; 

    % search in all data for all detections of this pixel

    cur_pixel_extract =  Gfed500_SMAP_row_9km_safe_array == SMAP_rowcol_9km_unique_cur(:,1) & ...
                         Gfed500_SMAP_col_9km_safe_array == SMAP_rowcol_9km_unique_cur(:,2) ; 




    Burn_date_safe_extract = Gfed500_Burn_date_safe_array(cur_pixel_extract) ; 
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
           % originally we did end of fire (j+1) but this is not a good
           % idea with monthly data
           event_end = Burn_date_safe_extract(j) ;
             
             
           if event_count > 50 
               
               event_end = Burn_date_safe_extract(j+1) ;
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
   GFED_SMAP_peat_eventslist{pixelcount,1} = eventslist ; 
   GFED_SMAP_peat_events_distri{pixelcount,1} = events_fire_distribution ; 
   GFED_SMAP_peat_events_datetime_distri{pixelcount,1} = events_fire_datetimes ; 
   GFED_SMAP_peat_events_rowcol(pixelcount,:) = SMAP_rowcol_9km_unique_cur ;
   GFED_SMAP_peat_events_latlon(pixelcount,:) = SMAP_latlon_9km_unique_cur ;

   pixelcount = pixelcount +1 ; 



   i
end




logical_array = NaN(length(GFED_SMAP_peat_eventslist),1) ; 

for i = 1:length(GFED_SMAP_peat_eventslist)

    dummy = GFED_SMAP_peat_eventslist{i,1} ; 

    if size(dummy,2) > 0
        logical_array(i,1) = 1 ; 
    else
        logical_array(i,1) = 0 ;
    end

end


GFED_SMAP_peat_eventslist(~logical_array) = [] ; 
GFED_SMAP_peat_events_distri(~logical_array) = [] ; 
GFED_SMAP_peat_events_datetime_distri(~logical_array) = [] ; 

GFED_SMAP_peat_events_rowcol(~logical_array,:) = [] ; 
GFED_SMAP_peat_events_latlon(~logical_array,:) = [] ; 



save('F:\MODIS\MCD_peat\processed\GFED_SMAP_peat_eventslist','GFED_SMAP_peat_eventslist','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\GFED_SMAP_peat_events_distri','GFED_SMAP_peat_events_distri','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\GFED_SMAP_peat_events_datetime_distri','GFED_SMAP_peat_events_datetime_distri','-v7.3')   ;

save('F:\MODIS\MCD_peat\processed\GFED_SMAP_peat_events_rowcol','GFED_SMAP_peat_events_rowcol','-v7.3')   ;
save('F:\MODIS\MCD_peat\processed\GFED_SMAP_peat_events_latlon','GFED_SMAP_peat_events_latlon','-v7.3')   ;
















