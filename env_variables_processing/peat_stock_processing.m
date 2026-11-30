%% MJB 26-6-2025 Peat stock processing both Hugelius and Widyastuti

clear

cd('F:\peat_stock\Widyastuti_2025\PEATGRIDS_C_STOCK_MgC')
cd('F:\peat_stock\Widyastuti_2025\PEATGRIDS_C_STOCK_MgC_per_m2')


% Read the image data
[Peatgrids_C_stock_MgC_m2 ,Peatgrids_ref] = readgeoraster('PEATGRIDS_C_STOCK_MgC_per_m2_MEAN.tif') ; 
[Peatgrids_lat, Peatgrids_lon] = geographicGrid(Peatgrids_ref) ; 


[Peatgrids_C_stock_MgC ,Peatgrids_ref] = readgeoraster('PEATGRIDS_C_STOCK_MgC_MEAN.tif') ; 


cd('F:\peat_stock\Widyastuti_2025\PEATGRIDS_THICKNESS_CM')
[Peatgrids_thickness_cm ,~] = readgeoraster('PEATGRIDS_THICKNESS_CM_MEAN.tif') ; 

cd('F:\peat_stock\Widyastuti_2025\PEATGRIDS_CC')
[PEATGRIDS_CC_000_015_MEAN ,~] = readgeoraster('PEATGRIDS_CC_000_015_MEAN.tif') ; 
[PEATGRIDS_CC_015_030_MEAN ,~] = readgeoraster('PEATGRIDS_CC_015_030_MEAN.tif') ; 
[PEATGRIDS_CC_030_060_MEAN ,~] = readgeoraster('PEATGRIDS_CC_030_060_MEAN.tif') ; 

save('F:\peat_stock\processed\PEATGRIDS_CC_000_015_MEAN','PEATGRIDS_CC_000_015_MEAN','-v7.3')
save('F:\peat_stock\processed\PEATGRIDS_CC_015_030_MEAN','PEATGRIDS_CC_015_030_MEAN','-v7.3')
save('F:\peat_stock\processed\PEATGRIDS_CC_030_060_MEAN','PEATGRIDS_CC_030_060_MEAN','-v7.3')

clear PEATGRIDS_CC_000_015_MEAN PEATGRIDS_CC_015_030_MEAN PEATGRIDS_CC_030_060_MEAN


cd('F:\peat_stock\Widyastuti_2025\PEATGRIDS_BD')
[PEATGRIDS_BD_000_015_MEAN ,~] = readgeoraster('PEATGRIDS_BD_000_015_MEAN.tif') ; 
[PEATGRIDS_BD_015_030_MEAN ,~] = readgeoraster('PEATGRIDS_BD_015_030_MEAN.tif') ; 
[PEATGRIDS_BD_030_060_MEAN ,~] = readgeoraster('PEATGRIDS_BD_030_060_MEAN.tif') ; 

save('F:\peat_stock\processed\PEATGRIDS_BD_000_015_MEAN','PEATGRIDS_BD_000_015_MEAN','-v7.3')
save('F:\peat_stock\processed\PEATGRIDS_BD_015_030_MEAN','PEATGRIDS_BD_015_030_MEAN','-v7.3')
save('F:\peat_stock\processed\PEATGRIDS_BD_030_060_MEAN','PEATGRIDS_BD_030_060_MEAN','-v7.3')

clear PEATGRIDS_BD_000_015_MEAN PEATGRIDS_BD_015_030_MEAN PEATGRIDS_BD_030_060_MEAN



save('F:\peat_stock\processed\Peatgrids_C_stock_MgC_m2','Peatgrids_C_stock_MgC_m2','-v7.3')
save('F:\peat_stock\processed\Peatgrids_thickness_cm','Peatgrids_thickness_cm','-v7.3')





save('F:\peat_stock\processed\Peatgrids_lat','Peatgrids_lat','-v7.3')
save('F:\peat_stock\processed\Peatgrids_lon','Peatgrids_lon','-v7.3')
save('F:\peat_stock\processed\Peatgrids_ref','Peatgrids_ref','-v7.3')




%% now match peat stock with fire detection
clear

cd('F:\MODIS\MCD_peat\processed')
load('Burn_date_safe_array.mat')

load('F:\peat_stock\processed\Peatgrids_C_stock_MgC_m2')     ;


load('F:\peat_stock\processed\Peatgrids_thickness_cm')     ;

load('F:\peat_stock\processed\PEATGRIDS_BD_000_015_MEAN')  ;
load('F:\peat_stock\processed\PEATGRIDS_BD_015_030_MEAN')  ;
load('F:\peat_stock\processed\PEATGRIDS_BD_030_060_MEAN')  ;

load('F:\peat_stock\processed\PEATGRIDS_CC_000_015_MEAN')  ;
load('F:\peat_stock\processed\PEATGRIDS_CC_015_030_MEAN')  ;
load('F:\peat_stock\processed\PEATGRIDS_CC_030_060_MEAN')  ;

load('F:\peat_stock\processed\Peatgrids_thickness_cm')  ;


load('F:\peat_stock\processed\Peatgrids_lat')     ;
load('F:\peat_stock\processed\Peatgrids_lon')   ;

load('F:\MODIS\MCD_peat\processed\MOD_lat_safe_array_25')   ;
load('F:\MODIS\MCD_peat\processed\MOD_lon_safe_array_25')   ;

size(MOD_lat_safe_array,1)

MOD_burn_Peatgrids_C_stock_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 

MOD_burn_Peatgrids_BD0015_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 
MOD_burn_Peatgrids_BD1530_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 
MOD_burn_Peatgrids_BD3060_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 

MOD_burn_Peatgrids_CC0015_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 
MOD_burn_Peatgrids_CC1530_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 
MOD_burn_Peatgrids_CC3060_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 

MOD_burn_Peatgrids_thickness_cm_before_fire_array = NaN(size(MOD_lat_safe_array,1),1) ; 


Min_array_lat = NaN(size(MOD_lat_safe_array,1),1) ; 
Min_array_lon = NaN(size(MOD_lat_safe_array,1),1) ; 
j_search_for_fill = NaN(size(MOD_lat_safe_array,1),1) ; 

for i = 1:length(Burn_date_safe_array)

    dummy_date = Burn_date_safe_array(i,:) ; 
    dummy_lat_MOD = MOD_lat_safe_array(i,:) ; 
    dummy_lon_MOD = MOD_lon_safe_array(i,:) ; 

    [M_lat, lat_index_AGB] = min(abs(dummy_lat_MOD - Peatgrids_lat(:,1))) ; 
    [M_lon, lon_index_AGB] = min(abs(dummy_lon_MOD - Peatgrids_lon(1,:))) ; 

    Min_array_lat(i,:) = M_lat ;
    Min_array_lon(i,:) = M_lon ;
 

    % AGB is in Mg/ha
    peat_val = Peatgrids_C_stock_MgC_m2(lat_index_AGB,lon_index_AGB) ; 

    BD0015_val = PEATGRIDS_BD_000_015_MEAN(lat_index_AGB,lon_index_AGB) ;    
    BD1530_val = PEATGRIDS_BD_015_030_MEAN(lat_index_AGB,lon_index_AGB) ; 
    BD3060_val = PEATGRIDS_BD_030_060_MEAN(lat_index_AGB,lon_index_AGB) ; 

    CC0015_val = PEATGRIDS_CC_000_015_MEAN(lat_index_AGB,lon_index_AGB) ;    
    CC1530_val = PEATGRIDS_CC_015_030_MEAN(lat_index_AGB,lon_index_AGB) ; 
    CC3060_val = PEATGRIDS_CC_030_060_MEAN(lat_index_AGB,lon_index_AGB) ; 

    thickness_val = Peatgrids_thickness_cm(lat_index_AGB,lon_index_AGB) ; 

    if isnan(peat_val)
        
        for j = 1:3000
            peat_buffer = Peatgrids_C_stock_MgC_m2(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;

            BD0015_buffer = PEATGRIDS_BD_000_015_MEAN(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;
            BD1530_buffer = PEATGRIDS_BD_015_030_MEAN(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;            
            BD3060_buffer = PEATGRIDS_BD_030_060_MEAN(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;

            CC0015_buffer = PEATGRIDS_CC_000_015_MEAN(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;
            CC1530_buffer = PEATGRIDS_CC_015_030_MEAN(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;            
            CC3060_buffer = PEATGRIDS_CC_030_060_MEAN(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;

            thickness_buffer = Peatgrids_thickness_cm(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;


            if sum(~isnan(peat_buffer(:))) >= 100

                peat_val = mean(peat_buffer(:),'omitnan') ; 

                BD0015_val = mean(BD0015_buffer(:),'omitnan') ; 
                BD1530_val = mean(BD1530_buffer(:),'omitnan') ; 
                BD3060_val = mean(BD3060_buffer(:),'omitnan') ; 

                CC0015_val = mean(CC0015_buffer(:),'omitnan') ; 
                CC1530_val = mean(CC1530_buffer(:),'omitnan') ; 
                CC3060_val = mean(CC3060_buffer(:),'omitnan') ; 

                thickness_val = mean(thickness_buffer(:),'omitnan') ; 


                j_search_for_fill(i,:) = j ; 
                break
            end

        end

    end

        % if isnan(peat_val)
        %     return
        % end
    % imagesc(Peatgrids_C_stock_MgC_m2) ; hold on
    % plot(lon_index_AGB,lat_index_AGB,'ro')


    MOD_burn_Peatgrids_C_stock_before_fire_array(i,:) = peat_val ;

    MOD_burn_Peatgrids_BD0015_before_fire_array(i,:) = BD0015_val ;
    MOD_burn_Peatgrids_BD1530_before_fire_array(i,:) = BD1530_val ;
    MOD_burn_Peatgrids_BD3060_before_fire_array(i,:) = BD3060_val ;

    MOD_burn_Peatgrids_CC0015_before_fire_array(i,:) = CC0015_val ;
    MOD_burn_Peatgrids_CC1530_before_fire_array(i,:) = CC1530_val ;
    MOD_burn_Peatgrids_CC3060_before_fire_array(i,:) = CC3060_val ;

    MOD_burn_Peatgrids_thickness_cm_before_fire_array(i,:) = thickness_val ;

 i

end


histogram(Min_array_lat)
histogram(Min_array_lon)
sum(Min_array_lat < 0.009) / sum(~isnan(Min_array_lat))
max(Min_array_lon)
max(Min_array_lat)
sum(isnan(MOD_burn_Peatgrids_thickness_cm_before_fire_array))



save('F:\peat_stock\processed\MOD_burn_Peatgrids_C_stock_before_fire_array','MOD_burn_Peatgrids_C_stock_before_fire_array','-v7.3')

save('F:\peat_stock\processed\MOD_burn_Peatgrids_BD0015_before_fire_array','MOD_burn_Peatgrids_BD0015_before_fire_array','-v7.3')
save('F:\peat_stock\processed\MOD_burn_Peatgrids_BD1530_before_fire_array','MOD_burn_Peatgrids_BD1530_before_fire_array','-v7.3')
save('F:\peat_stock\processed\MOD_burn_Peatgrids_BD3060_before_fire_array','MOD_burn_Peatgrids_BD3060_before_fire_array','-v7.3')

save('F:\peat_stock\processed\MOD_burn_Peatgrids_CC0015_before_fire_array','MOD_burn_Peatgrids_CC0015_before_fire_array','-v7.3')
save('F:\peat_stock\processed\MOD_burn_Peatgrids_CC1530_before_fire_array','MOD_burn_Peatgrids_CC1530_before_fire_array','-v7.3')
save('F:\peat_stock\processed\MOD_burn_Peatgrids_CC3060_before_fire_array','MOD_burn_Peatgrids_CC3060_before_fire_array','-v7.3')

save('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array','MOD_burn_Peatgrids_thickness_cm_before_fire_array','-v7.3')


%  load('F:\peat_stock\processed\MOD_burn_Peatgrids_C_stock_before_fire_array')
sum(isnan(MOD_burn_Peatgrids_CC3060_before_fire_array))






%% Now look at Hugelius dataset

clear


cd('F:\peat_stock\Hugelius_2020\Northern_peatland_maps_Hugeliusetal2020\Raster')


% Read the image data
[Hugelius_C_stock_hgC_m2 ,Hugelius_ref] = readgeoraster('Histosol_SOC_hg_sqmr.tif') ; 
Hugelius_C_stock_hgC_m2(Hugelius_C_stock_hgC_m2 <= 0) = NaN ; 

[Hugelius_peat_depth ,Hugelius_ref] = readgeoraster('mean_potential_peat_depth_cm.tif') ; 
Hugelius_peat_depth(Hugelius_peat_depth <= 0) = NaN ; 



% Get x and y coordinates (in projected units, e.g., meters)
[x, y] = worldGrid(Hugelius_ref);  % returns 2D grids of x and y in map coordinates

% Define projection info from the raster
info = georasterinfo('Histosol_SOC_hg_sqmr.tif');
proj = info.CoordinateReferenceSystem;

% Convert map (x, y) coordinates to geographic (lat, lon)
[Hugelius_lat, Hugelius_lon] = projinv(proj, x, y);




save('F:\peat_stock\processed\Hugelius_peat_depth','Hugelius_peat_depth','-v7.3')
save('F:\peat_stock\processed\Hugelius_C_stock_hgC_m2','Hugelius_C_stock_hgC_m2','-v7.3')
save('F:\peat_stock\processed\Hugelius_lat','Hugelius_lat','-v7.3')
save('F:\peat_stock\processed\Hugelius_lon','Hugelius_lon','-v7.3')
save('F:\peat_stock\processed\Hugelius_ref','Hugelius_ref','-v7.3')




%% Now match Hugelius with our fire detections, leave NaN above a certain distance threshold
% Hugelius has no tropical
clear

load('F:\peat_stock\processed\Hugelius_peat_depth')
load('F:\peat_stock\processed\Hugelius_C_stock_hgC_m2')
load('F:\peat_stock\processed\Hugelius_lat')
load('F:\peat_stock\processed\Hugelius_lon')
load('F:\peat_stock\processed\Hugelius_ref')


Hugelius_peat_depth_meter = Hugelius_peat_depth ./ 100 ; 
Hugelius_C_stock_kgC_m2 = Hugelius_C_stock_hgC_m2 ./ 10 ; 

% assumes uniform depth distribution, probably topsoil can even be less
% dense
Hugelius_peat_bulk_dens_Mg_m3 = Hugelius_C_stock_kgC_m2 ./ Hugelius_peat_depth_meter ./ 1000 ;
mean(Hugelius_peat_bulk_dens_Mg_m3(:),'omitnan')
max(Hugelius_peat_bulk_dens_Mg_m3(:),[],'omitnan')

%% load fire detections and ancil data

cd('F:\MODIS\MCD_peat\processed')

load('MOD_lon_safe_array_25.mat')
load('MOD_lat_safe_array_25.mat')

load('Gfed500_EASE_lon_safe_array.mat')
load('Gfed500_EASE_lat_safe_array.mat')


[rows, cols] = size(Hugelius_C_stock_hgC_m2);
[rowIdx, colIdx] = ndgrid(1:rows, 1:cols);


MOD_burn_Hug_peat_bulk_dens_Mg_m3_before_fire_array = NaN(size(MOD_lat_safe_array)); 
MOD_burn_Hug_peat_depth_m_before_fire_array = NaN(size(MOD_lat_safe_array)); 

for i = 1:length(MOD_lon_safe_array)

    i

    cur_lat = MOD_lat_safe_array(i,:) ; 
    cur_lon = MOD_lon_safe_array(i,:) ; 
    dist = abs(Hugelius_lat - cur_lat)  + abs(Hugelius_lon - cur_lon) ; 
    [Minval, Minindex] = min( dist(:)) ; 

    % do maximum allowed distance. Shall we searh just for min or a group
    % of samples witin a certain distance?
    if Minval > 1
        continue
    end

    latfind = Hugelius_lat(Minindex) ; 
    lonfind = Hugelius_lon(Minindex) ; 

    rowfind = rowIdx(Minindex) ; 
    colfind = colIdx(Minindex) ;  

    MOD_burn_Hug_peat_bulk_dens_Mg_m3_before_fire_array(i,:) = Hugelius_peat_bulk_dens_Mg_m3(rowfind,colfind) ; 
    MOD_burn_Hug_peat_depth_m_before_fire_array(i,:) = Hugelius_peat_depth_meter(rowfind,colfind) ; 

 


end



sum(isnan(MOD_burn_Hug_peat_depth_m_before_fire_array))


save('F:\MODIS\MCD_peat\processed\MOD_burn_Hug_peat_bulk_dens_Mg_m3_before_fire_array', ...
    'MOD_burn_Hug_peat_bulk_dens_Mg_m3_before_fire_array')

save('F:\MODIS\MCD_peat\processed\MOD_burn_Hug_peat_depth_m_before_fire_array', ...
    'MOD_burn_Hug_peat_depth_m_before_fire_array')




Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
histogram( MOD_burn_Hug_peat_bulk_dens_Mg_m3_before_fire_array) ;
xlabel('Hugelius peat bulk density [Mg/m³]')
ylabel('count [-]')
fontsize(Fig_Panel,18,'points')

saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions\Hugelius_peat_bulk_dens_histo','svg')
saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions\Hugelius_peat_bulk_dens_histo','jpg')
close 





