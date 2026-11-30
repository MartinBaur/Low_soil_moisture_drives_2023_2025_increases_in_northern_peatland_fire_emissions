

%% explore HUgelius data for peat, only boreal though

cd('F:\peat_Hugelius\hugelius-2021-1\Hugelius_etal_2020_PNAS_grids\NetCDF_WGS84\NetCDF_WGS84')




testinfo = ncinfo('Histel_fraction_WGS84.nc') ;
Histel_fraction = ncread('Histel_fraction_WGS84.nc','Histel_fraction_WGS84.tif') ; 
Histel_fraction = single(Histel_fraction') ; 
Histel_fraction(Histel_fraction <= 0) = NaN ; 


testinfo = ncinfo('Histel_SOC_hg_per_sqm_WGS84.nc') ;
SOC_hg_per_m2_Hug = ncread('Histel_SOC_hg_per_sqm_WGS84.nc','Histel_SOC_hg_per_sqm_WGS84.tif') ; 
SOC_hg_per_m2_Hug = single(SOC_hg_per_m2_Hug') ; 
SOC_hg_per_m2_Hug(SOC_hg_per_m2_Hug <= 0) = NaN ; 
SOC_hg_per_m2_Hug(SOC_hg_per_m2_Hug == 65535) = NaN ; 


testinfo = ncinfo('Mean_potential_peat_depth_cm_WGS84.nc') ;
Peat_depthHug_cm = ncread('Mean_potential_peat_depth_cm_WGS84.nc','Mean_potential_peat_depth_cm_WGS84.tif') ; 
Peat_depthHug_cm = single(Peat_depthHug_cm') ; 
Peat_depthHug_cm(Peat_depthHug_cm <= 0) = NaN ; 
Peat_depthHug_cm(Peat_depthHug_cm == 65535) = NaN ; 




Histel_lat = ncread('Histel_fraction_WGS84.nc','lat') ; 
Histel_lon = ncread('Histel_fraction_WGS84.nc','lon') ; 


Histel_lat = repmat(Histel_lat,[1 3600]) ; 
Histel_lon = repmat(Histel_lon',[813 1]) ; 



save('F:\peat_Hugelius\hugelius-2021-1\processed\Histel_lat','Histel_lat') ;
save('F:\peat_Hugelius\hugelius-2021-1\processed\Histel_lon','Histel_lon') ;
save('F:\peat_Hugelius\hugelius-2021-1\processed\Histel_fraction','Histel_fraction') ;
save('F:\peat_Hugelius\hugelius-2021-1\processed\Peat_depthHug_cm','Peat_depthHug_cm') ;
save('F:\peat_Hugelius\hugelius-2021-1\processed\SOC_hg_per_m2_Hug','SOC_hg_per_m2_Hug') ;





%% extract Hugelius data for fires
clear
cd('F:\peat_Hugelius\hugelius-2021-1\processed')

load('Histel_fraction.mat')
load('Histel_lat.mat')
load('Histel_lon.mat')
load('Peat_depthHug_cm.mat')
load('SOC_hg_per_m2_Hug.mat')


cd('F:\MODIS\MCD_peat\processed')
load('Burn_date_safe_array.mat')
load('F:\MODIS\MCD_peat\processed\MOD_lat_safe_array_25')   ;
load('F:\MODIS\MCD_peat\processed\MOD_lon_safe_array_25')   ;


load('F:\peat_stock\processed\Peatgrids_thickness_cm')  ;
load('F:\peat_stock\processed\Peatgrids_lat')     ;
load('F:\peat_stock\processed\Peatgrids_lon')   ;


% histogram(Peatgrids_thickness_cm) ; hold on
% histogram(Peat_depthHug_cm)

load('F:\peat_stock\processed\MOD_burn_Peatgrids_C_stock_before_fire_array.mat')
load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')
load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')


Hugelius_Peatgrids_thickness_cm_before_fire_array = NaN(size(MOD_burn_Peatgrids_thickness_cm_before_fire_array)) ; 
Hugelius_SOC_before_fire_array = NaN(size(MOD_burn_Peatgrids_thickness_cm_before_fire_array)) ; 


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

% load('F:\peat_stock\processed\MOD_burn_Peatgrids_C_stock_before_fire_array.mat')
% load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')
% load('F:\peat_stock\processed\MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')



save('F:\peat_stock\processed\Hugelius_Peatgrids_thickness_cm_before_fire_array',...
    'Hugelius_Peatgrids_thickness_cm_before_fire_array') ; 

save('F:\peat_stock\processed\Hugelius_SOC_before_fire_array',...
    'Hugelius_SOC_before_fire_array') ;


% 
% plot(Hugelius_Peatgrids_thickness_cm_before_fire_array)
% 
% 
% 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% histogram(MOD_burn_Peatgrids_thickness_cm_before_fire_array) ; 
% hold on
% histogram(Hugelius_Peatgrids_thickness_cm_before_fire_array) ; 
% xlabel('Peat thickness [cm]')
% legend('Widyastuti data','Hugelius data')
% ylabel('count')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Peat_depth_Hug_Wid_comparison','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Peat_depth_Hug_Wid_comparison','jpg')
% close 
% 
% 



%% 
% Widyastuti C stock is in Mg per m²
% HUgelius is in SOC_hg_per_m2_Hug

% load('F:\peat_stock\processed\Hugelius_SOC_before_fire_array') ;
% load('F:\peat_stock\processed\MOD_burn_Peatgrids_C_stock_before_fire_array.mat')
% 
% 
% 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% histogram(MOD_burn_Peatgrids_C_stock_before_fire_array ) ; 
% hold on
% histogram(Hugelius_SOC_before_fire_array  / 10000) ; 
% xlabel('C stock [Mg per m²]')
% legend('Widyastuti data','Hugelius data')
% ylabel('count')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SOC_stock_Hug_Wid_comparison','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SOC_stock_Hug_Wid_comparison','jpg')
% close 
% 
% 
% 









