%% Peat project Panel figures 02 new configuration





clear

set(0, 'DefaultAxesFontSize',16)
% set(0,'defaultlinelinewidth',2)
set(0, 'DefaultAxesFontName','Helvetica')
set(0,'DefaultAxesTitleFontWeight','normal')



cd('E:\Daten Baur\Matlab code')
col_L = hex2rgb('808080') ; 
col_L_light = hex2rgb('CDCDCD') ; 

col_C = hex2rgb('3399FF') ;
col_C_light = hex2rgb('80E6FF') ; 

col_X = hex2rgb('FF3333') ;
col_X_light = hex2rgb('FF8080') ; 

col_T = hex2rgb('0D6810') ;

col_B = hex2rgb('000000') ;

col_K = hex2rgb('FF9900') ; 

col_S = hex2rgb('#BA3827') ; 


lons_2_5 = (-180+1.25):2.5:(180-1.25)   ; 
lons_2_5 = repmat(lons_2_5,[72, 1]) ; 

lats_2_5 = fliplr((-90+1.25):2.5:(90-1.25))   ; 
lats_2_5 = repmat(lats_2_5',[1, 144]) ; 

cd('E:\Daten Baur\Matlab files\means_über_zeitreihe')
load('Coastlines.mat')
cd('E:\Daten Baur\Matlab code\redblue')
redblue_color = redblue(100) ; 
bam_color = crameri('bam') ;
tokyo_color = crameri('tokyo') ;
imola_color = crameri('imola') ;
cork_color = crameri('cork') ;
batlow_color = crameri('batlow') ;
batlowW_color = crameri('batlowW') ; 
bukavu_color = crameri('bukavu') ; 
roma_color = crameri('roma') ;



cd('F:\projects\peat_fire_emissions\data\emissions_02')

filenames = string(ls('*.mat*')) ; 
% 
% for i = 1:length(filenames)
%     load(filenames(i))
% end

% specifically load 25 data
load("F:\projects\peat_fire_emissions\data\emissions_02\Burn_date_minmax_month_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Burn_date_minmax_year_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_y_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_tropical_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_tropical_y_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era125.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_y_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_tropical_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_tropical_y_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_tropical_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_tropical_y_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era125.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_m_BA_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_y_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_y_BA_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_m_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_m_BA_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_y_25.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_y_BA_25.mat")



load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_Mg_GFED_sum_y_boreal.mat")
load("F:\projects\peat_fire_emissions\data\emissions_02\Emissions_Mg_GFED_sum_y_tropical.mat")

cd('F:\MODIS\MCD_peat\processed')
test1gfed = load('Gfed500_BG_ToT_array.mat') ;
test2gfed = load('Gfed500_AG_ToT_array.mat') ;




% load boreal east west 25

load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_boreal_west_annual')
load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_west_annual')
load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_boreal_west_annual')

load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_boreal_east_annual')
load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_east_annual')
load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_boreal_east_annual')


load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_boreal_east_annual_alldata')
load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_east_annual_alldata')
load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_east_annual_alldata')

load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_boreal_west_annual_alldata')
load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_west_annual_alldata')
load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_boreal_west_annual_alldata')


% load emissions east west 25
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_west_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_west_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_west_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_west_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_west_y_BA') ; 
% east
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_east_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_east_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_east_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_east_y') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_east_y_BA') ; 


Emissions_sum_Mg_omginput_boreal_west_y_BA(Emissions_sum_Mg_omginput_boreal_west_y_BA == 0) = NaN ; 
Emissions_sum_Mg_omginput_boreal_east_y_BA(Emissions_sum_Mg_omginput_boreal_east_y_BA == 0) = NaN ; 
Emissions_sum_Mg_omginput_boreal_west_y_BA = sum(~isnan(Emissions_sum_Mg_omginput_boreal_west_y_BA),2) ;
Emissions_sum_Mg_omginput_boreal_east_y_BA = sum(~isnan(Emissions_sum_Mg_omginput_boreal_east_y_BA),2) ;
Emissions_sum_Mg_omginput_boreal_west_y_BA = Emissions_sum_Mg_omginput_boreal_west_y_BA .* 500^2 ./ 10000 ; 
Emissions_sum_Mg_omginput_boreal_east_y_BA = Emissions_sum_Mg_omginput_boreal_east_y_BA .* 500^2 ./ 10000 ; 





load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025') ; 


% load JOhanna GFAS emissions
GFAS_PeatML50 = readtable('F:\GFAS\processed_JSS\GFAS_PeatML50_northern_tropical_monthly_2003_2025.csv');

yearslist = 2015:2025 ;
for year = 1:11
curyear = yearslist(year) ; 
GFAS_PeatML50_emissions_annual(year,1) = sum(GFAS_PeatML50.north_kgC(GFAS_PeatML50.year == curyear)) ; 
GFAS_PeatML50_emissions_annual(year,2) = sum(GFAS_PeatML50.tropical_kgC(GFAS_PeatML50.year == curyear)) ; 

end
% convert units
GFAS_PeatML50_emissions_annual = GFAS_PeatML50_emissions_annual ./ 10^9 ;




cd('F:\projects\peat_fire_emissions\data\data_for_panels')

filenames = string(ls('*.mat*')) ; 

for i = 1:length(filenames)
    load(filenames(i))
end

% specifically load 25 data
load("F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_y_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_y_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_annual_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_annual_alldata_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_tropical_annual_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_tropical_annual_alldata_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_boreal_annual_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_boreal_annual_alldata_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_tropical_annual_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_tropical_annual_alldata_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_boreal_annual_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_boreal_annual_alldata_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_tropical_annual_25.mat")
load("F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_tropical_annual_alldata_25.mat")


load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_tropical_west_annual_alldata')
load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_tropical_east_annual_alldata')
load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_tropical_west_annual_alldata')
load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_tropical_east_annual_alldata')


% ERA5 T2M
load('F:\projects\peat_fire_emissions\data\data_for_panels\T2M_ERA_zscore_tropical_annual_alldata_25')
load('F:\projects\peat_fire_emissions\data\data_for_panels\T2M_ERA_zscore_boreal_annual_alldata_25')
load('F:\projects\peat_fire_emissions\data\data_for_panels\T2M_ERA_zscore_tropical_annual_25')
load('F:\projects\peat_fire_emissions\data\data_for_panels\T2M_ERA_zscore_boreal_annual_25')
load('F:\projects\peat_fire_emissions\data\data_for_panels\T2M_ERA_zscore_boreal_west_annual_25')
load('F:\projects\peat_fire_emissions\data\data_for_panels\T2M_ERA_zscore_boreal_east_annual_25')


%  warmest month mean
load('F:\projects\peat_fire_emissions\data\data_for_panels\ERA_5_T2M_annual_maxmonth_boreal')
load('F:\projects\peat_fire_emissions\data\data_for_panels\ERA_5_T2M_annual_maxmonth_tropical')
load('F:\projects\peat_fire_emissions\data\data_for_panels\ERA_5_T2M_annual_maxmonth_boreal_west')
load('F:\projects\peat_fire_emissions\data\data_for_panels\ERA_5_T2M_annual_maxmonth_boreal_east')
load('F:\projects\peat_fire_emissions\data\data_for_panels\ERA_5_T2M_annual_maxmonth_tropical_west')
load('F:\projects\peat_fire_emissions\data\data_for_panels\ERA_5_T2M_annual_maxmonth_tropical_east')



ERA_5_T2M_annual_maxmonth_tropical'
T2M_ERA_zscore_tropical_annual
T2M_ERA_zscore_boreal_annual





load('F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands\ERA_5_T2M_monthly_zscore') ; 


SM_zscore_tropical_west_annual_alldata_y = mean(SM_zscore_tropical_west_annual_alldata,1,'omitnan')' ; 
SM_zscore_tropical_east_annual_alldata_y = mean(SM_zscore_tropical_east_annual_alldata,1,'omitnan')' ; 
FWI_zscore_tropical_west_annual_alldata_y = mean(FWI_zscore_tropical_west_annual_alldata,1,'omitnan')' ; 
FWI_zscore_tropical_east_annual_alldata_y = mean(FWI_zscore_tropical_east_annual_alldata,1,'omitnan')' ; 



% plot(SM_zscore_tropical_east_annual_alldata_y,sum(~isnan(BA_tropical_east_y),2),'o')
% hold on
% plot(SM_zscore_tropical_west_annual_alldata_y,sum(~isnan(BA_tropical_west_y),2),'o')


load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y_sum')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y_sum')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y_sum')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y_sum')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y_emission_sum')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y_emission_sum')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y_emission_sum')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y_emission_sum')

load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y')
load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y')




% sum(~isnan(Emissions_sum_Mg_omginput_boreal_y_BA),2,'omitnan') 


load('F:\projects\peat_fire_emissions\data\allpeatlands50\isboreal_mask_array') ; 
cd('F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands')
load('mvr_orgcorrect.mat')
load('SM_monthly_zscore_25.mat')
load('FWI_all_peatlands50_array.mat')
load('FWI_monthly_zscore.mat')
load('SM_monthly_zscore_25.mat')
load('F:\Fire_Weather_Index\processed\FWI_longitude_all.mat')
load('F:\Fire_Weather_Index\processed\FWI_latitude_all.mat')
datetime_SMAP = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')
load("F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat")
load('F:\MODIS\MCD_peat\processed\SMAP_row_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_col_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lat_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lon_9km_peat50_array') ; 
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')



datetimes_23_25_FWI_index = FWI_datetime_2015_2025 >=  datetime('01-Jan-2023') &  FWI_datetime_2015_2025 <=  datetime('31-Dec-2025') ; 
datetimes_23_25_SMAP_index = datetime_SMAP_11y >=  datetime('01-Jan-2023') &  datetime_SMAP_11y <=  datetime('31-Dec-2025') ; 
FWI_monthly_zscore_23_25 = mean(FWI_monthly_zscore(:,datetimes_23_25_FWI_index),2,'omitnan') ; 
FWI_monthly_zscore_15_22 = mean(FWI_monthly_zscore(:,~datetimes_23_25_FWI_index),2,'omitnan') ; 
SM_monthly_zscore_23_25 = mean(SM_monthly_zscore(:,datetimes_23_25_SMAP_index),2,'omitnan') ; 
SM_monthly_zscore_15_22 = mean(SM_monthly_zscore(:,~datetimes_23_25_SMAP_index),2,'omitnan') ; 

ERA_5_T2M_monthly_zscore_23_25 = mean(ERA_5_T2M_monthly_zscore(:,datetimes_23_25_SMAP_index),2,'omitnan') ; 
ERA_5_T2M_monthly_zscore_15_22 = mean(ERA_5_T2M_monthly_zscore(:,~datetimes_23_25_SMAP_index),2,'omitnan') ; 

% bin into 2D 
FWI_monthly_zscore_23_25_map = NaN(1624,3856) ; 
FWI_monthly_zscore_15_22_map = NaN(1624,3856) ; 
SM_monthly_zscore_23_25_map = NaN(1624,3856) ; 
SM_monthly_zscore_15_22_map = NaN(1624,3856) ; 
ERA_5_T2M_monthly_zscore_23_25_map = NaN(1624,3856) ; 
ERA_5_T2M_monthly_zscore_15_22_map = NaN(1624,3856) ; 





for i = 1:size(FWI_monthly_zscore_23_25,1)

    dummy_SMAP_row = SMAP_row_9km_peat50_array(i,:) ; 
    dummy_SMAP_col = SMAP_col_9km_peat50_array(i,:) ; 

    FWI_monthly_zscore_23_25_map(dummy_SMAP_row,dummy_SMAP_col) = FWI_monthly_zscore_23_25(i,:) ; 
    FWI_monthly_zscore_15_22_map(dummy_SMAP_row,dummy_SMAP_col) = FWI_monthly_zscore_15_22(i,:) ; 
    SM_monthly_zscore_23_25_map(dummy_SMAP_row,dummy_SMAP_col) =  SM_monthly_zscore_23_25(i,:) ; 
    SM_monthly_zscore_15_22_map(dummy_SMAP_row,dummy_SMAP_col) =  SM_monthly_zscore_15_22(i,:) ; 

    ERA_5_T2M_monthly_zscore_23_25_map(dummy_SMAP_row,dummy_SMAP_col) = ERA_5_T2M_monthly_zscore_23_25(i,:) ; 
    ERA_5_T2M_monthly_zscore_15_22_map(dummy_SMAP_row,dummy_SMAP_col) = ERA_5_T2M_monthly_zscore_15_22(i,:) ; 
i

end

SM_monthly_zscore_15_22_map(SM_monthly_zscore_15_22_map < -1.5 | SM_monthly_zscore_15_22_map > 1.5) = NaN ; 
SM_monthly_zscore_23_25_map(SM_monthly_zscore_23_25_map < -1.5 | SM_monthly_zscore_23_25_map > 1.5) = NaN ; 


[SM_zscore_boreal_15_22_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_15_22_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 
[SM_zscore_boreal_23_25_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_23_25_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 

[SM_zscore_tropical_15_22_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_15_22_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 
[SM_zscore_tropical_23_25_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_23_25_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 

[FWI_zscore_boreal_15_22_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_15_22_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 
[FWI_zscore_boreal_23_25_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_23_25_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 

[FWI_zscore_tropical_15_22_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_15_22_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 
[FWI_zscore_tropical_23_25_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_23_25_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 

[ERA_T2M_zscore_boreal_15_22_pdf,xi] = ksdensity(reshape(ERA_5_T2M_monthly_zscore_15_22_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 
[ERA_T2M_zscore_boreal_23_25_pdf,xi] = ksdensity(reshape(ERA_5_T2M_monthly_zscore_23_25_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 

[ERA_T2M_zscore_tropical_15_22_pdf,xi] = ksdensity(reshape(ERA_5_T2M_monthly_zscore_15_22_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 
[ERA_T2M_zscore_tropical_23_25_pdf,xi] = ksdensity(reshape(ERA_5_T2M_monthly_zscore_23_25_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 








% histogram(Emissions_sum_Hug_Mg_omginput)




%% Panel 1 Emissions




% 
% 
% Fig_Panel = figure('units','centimeters','position',[5 2 35 20])  ;
% 
% %%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
% sub1 = subplot(2,2,1) ; 
% stacked_data = [Emissions_sum_Hug_Mg_omginput_boreal_y Emissions_sum_Hug_Mg_omginput_tropical_y] ; 
% percent_boreal_of_total = Emissions_sum_Hug_Mg_omginput_boreal_y ./ (Emissions_sum_Hug_Mg_omginput_boreal_y + Emissions_sum_Hug_Mg_omginput_tropical_y) ; 
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% % textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
% xtickangle( sub1 , 35 )
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Total fire emissions [kilotonnes]')
% 
% 
% %%%%%%%%%%%%%%%%%%% Sub 2 Emissions permutations boreal %%%%%%%%%%%%%%%%%%%
% Burn_date_minmax_year_02 = (datetime('01-Jan-2015'):days(365):datetime('01-Jan-2025'))' ; 
% sub2 = subplot(2,2,2) ; 
% l1 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_omginput_boreal_y ./ 1000 ,'-o','Color',col_C,'LineWidth',2) ; 
% hold on
% l2 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_omginput_boreal_y ./ 1000 ,'-o','Color',col_L,'LineWidth',2) ; 
% l3 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_Era1_boreal_y ./ 1000 ,'-o','Color',col_K,'LineWidth',2) ; 
% l4 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_Era1_boreal_y ./ 1000 ,'-o','Color',col_T,'LineWidth',2) ; 
% l5 = plot(Burn_date_minmax_year_02(1:end-3),Emissions_Mg_GFED_sum_y_boreal(1:end-2) ./ 1000 ,'-o','Color',col_B,'LineWidth',2) ; 
% 
% ylim(sub2,[0 5*10^4])
% xlim(sub2,[datetime('01-Apr-2014') datetime('01-Apr-2025')])
% xticks(Burn_date_minmax_year_02)
% xticklabels(sub2,num2str(ymd(Burn_date_minmax_year)))
% xtickangle( sub2 , 35 )
% xlabel('time')
% ylabel(' Boreal fire emissions [kilotonnes]')
% legend(sub2,'SMAP+Hugelius','SMAP','ERA5+Hugelius','ERA5','GFED500','','','','FontSize',12,'Location','northwest')
% set(sub2, 'YAxisLocation', 'right') 
% 
% 
% %%%%%%%%%%%%%%%% interpolate colorscale %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% bam_color_interp = NaN(256*2,3) ; 
% bam_color_interp(1:256/2,:) = bam_color(1:256/2,:) ; 
% 
% bam_color_rest1 = interp1(1:128,bam_color(129:end,1),linspace(1,128,128*3)) ; 
% bam_color_rest2 = interp1(1:128,bam_color(129:end,2),linspace(1,128,128*3)) ; 
% bam_color_rest3 = interp1(1:128,bam_color(129:end,3),linspace(1,128,128*3)) ; 
% 
% bam_color_interp(129:end,1) = bam_color_rest1 ;
% bam_color_interp(129:end,2) = bam_color_rest2 ;
% bam_color_interp(129:end,3) = bam_color_rest3 ;
% 
% % plot(bam_color_interp)
% 
% %%%%%%%%%%%%%%%% Sub 3 Emissions tropic boreal cumulative %%%%%%%%%%%%%%%%%%
% Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025(Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025 == 0) = NaN ; 
% Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022(Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 == 0) = NaN ; 
% xmap = Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025 ./ (Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 + Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025) ; 
% 
% %%%%%%%%%%%%% ax 1 slice for boreal %%%%%%%%%%%%%%
% 
% sub3 = axes('Position', [0.08000    0.10    0.42    0.5]);
% map3 = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, xmap); 
% set(map3,'LineStyle','none')
% shading flat
% hold on
% clim([0 1])
% xticklabels('')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% title(sub3,"Proportion of 2023-2025 to 2015-2025 emissions")
% % pbaspect([360 180 1])
% fontsize(16,'points')
% ylim([45 72])
% xlim(sub3,[-150 100])
% pbaspect([250 37 1])
% load coastlines
% geobackground2 = geoshow(coastlat, coastlon, ...
%         'DisplayType', 'polygon', ...
%         'FaceColor', [0.8 0.8 0.8]);  
% uistack( map3 , "top" )
% 
% %%%%%%%%%%%%% ax 2 slice for tropical %%%%%%%%%%%%%%
% 
% sub32 = axes('Position', [0.0800    -0.04    0.42    0.5]);
% map32 = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, xmap); 
% set(map32,'LineStyle','none')
% shading flat
% hold on
% clim([0 1])
%  xlabel('longitude')
% % xticklabels('')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% % pbaspect([360 180 1])
% fontsize(16,'points')
% ylim(sub32,[-15 25])
% xlim([-88 150])
% pbaspect([360 50 1])
% load coastlines
% geobackground2 = geoshow(coastlat, coastlon, ...
%         'DisplayType', 'polygon', ...
%         'FaceColor', [0.8 0.8 0.8]);  
% uistack( map32 , "top" )
% 
% hcb=colorbar(sub32);
% ylabel(hcb,'Proportion','FontSize',18)
% hcb.Position = [0.87   0.1150    0.0159    0.2605] ; 
% 
% 
% fontsize(Fig_Panel,14,'points')
% 
% 
% sub2.Position(1) =  sub2.Position(1) -0.05 ; 
% sub2.Position(2) =  sub1.Position(2)  ; 
% 
% 
% sub3.Position(1)  =  sub1.Position(1)  ; 
% sub32.Position(1) =  sub1.Position(1)  ; 
% 
% 
% sub3.Position(3)  =  0.7250  ; 
% sub32.Position(3) =  0.7250 ; 
% 
% sub3.Position(2)  =  0.1  ; 
% sub32.Position(2) = -0.1 ; 
% 
% % pbaspect(sub32,[360 50 1])
% % pbaspect(sub3,[250 37 1])
% 
% 
% Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.41, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
% Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.385, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
% Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.385, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
% 
% 
% 
% 
% 
% % saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_Panel_01','svg')
% % saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_Panel_01','png')
% 
% exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_Panel_01.pdf', 'ContentType', 'vector');
% exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_Panel_01.svg', 'ContentType', 'vector');
% 
% close
% 
% %%
% %%%%%%%%%%%%%%%%%%%%%% Panel 1 version 2 with BA included again an
% %%%%%%%%%%%%%%%%%%%%%% proportion
% 
% 
% 
% Fig_Panel = figure('units','centimeters','position',[5 2 35 20])  ;
% 
% %%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
% sub1 = subplot(2,2,1) ; 
% stacked_data = [Emissions_sum_Hug_Mg_omginput_boreal_y Emissions_sum_Hug_Mg_omginput_tropical_y] ; 
% percent_boreal_of_total = Emissions_sum_Hug_Mg_omginput_boreal_y ./ (Emissions_sum_Hug_Mg_omginput_boreal_y + Emissions_sum_Hug_Mg_omginput_tropical_y) ; 
% 
% % kilotonnes
% %b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% % terragram 
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 10^6 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% % textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% % xlabel('time')
% % ylim([0 15*10^4])
%  ylim([0 150])
% xtickangle( sub1 , 35 )
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Fire emissions [TgC]')
% 
% 
% 
% 
% 
% %%%%%%%%%%%%%%%%%%% Sub 2 BA boreal tropical diff   %%%%%%%%%%%%%%%%%%%
% 
% % Panel 1 Burned area
% sub2 = subplot(2,2,2) ; 
% 
% Emissions_sum_Mg_omginput_boreal_y_BA(Emissions_sum_Mg_omginput_boreal_y_BA == 0) = NaN ; 
% Emissions_sum_Mg_omginput_tropical_y_BA(Emissions_sum_Mg_omginput_tropical_y_BA == 0) = NaN ; 
% 
% stacked_data_BA = [sum(~isnan(Emissions_sum_Mg_omginput_boreal_y_BA),2,'omitnan')  ...
%     sum(~isnan(Emissions_sum_Mg_omginput_tropical_y_BA),2,'omitnan')] ; 
% % times 500m² then to ha?
% stacked_data_BA = stacked_data_BA.*500^2 ./ 10000 ; 
% b2 = bar(Burn_date_minmax_year,stacked_data_BA  ,'stacked') ; 
% hold on
% b2(1).FaceColor = col_C;  % bottom stack (blue)
% b2(2).FaceColor = col_X;  % top stack (red)
% % percent_boreal_of_total2 = stacked_data_BA(:,1) ./ (sum(stacked_data_BA,2)) ; 
% % textplot2 = text(Burn_date_minmax_year - days(80),sum(stacked_data_BA,2) + 100000,num2str(round(percent_boreal_of_total2 .* 100)) ,"FontWeight","normal" ) ; 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% % xlabel('time')
% % ylim([0 15*10^4])
% xtickangle( sub2 , 35 )
% legend('BA boreal','BA tropics','location','northwest')
% ylabel('Total burned area [ha]')
% % set(sub1, 'YAxisLocation', 'right')
% 
% 
% 
% %%%%%%%%%%%%%%%%%%% Sub 3 Emissions permutations boreal %%%%%%%%%%%%%%%%%%%
% Burn_date_minmax_year_02 = (datetime('01-Jan-2015'):days(365):datetime('01-Jan-2025'))' ; 
% sub3 = subplot(2,2,3) ; 
% l1 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_omginput_boreal_y ./ 1000 ,'-o','Color',col_C,'LineWidth',2) ; 
% hold on
% l2 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_omginput_boreal_y ./ 1000 ,'-o','Color',col_L,'LineWidth',2) ; 
% l3 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_Era1_boreal_y ./ 1000 ,'-o','Color',col_K,'LineWidth',2) ; 
% l4 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_Era1_boreal_y ./ 1000 ,'-o','Color',col_T,'LineWidth',2) ; 
% l5 = plot(Burn_date_minmax_year_02(1:end-3),Emissions_Mg_GFED_sum_y_boreal(1:end-2) ./ 1000 ,'-o','Color',col_B,'LineWidth',2) ; 
% 
% ylim(sub3,[0 5*10^4])
% xlim(sub3,[datetime('01-Apr-2014') datetime('01-Apr-2025')])
% xticks(Burn_date_minmax_year_02)
% xticklabels(sub3,num2str(ymd(Burn_date_minmax_year)))
% xtickangle( sub3 , 35 )
% % xlabel('time')
% ylabel(' Boreal emissions [kilotonnes]')
% legend(sub3,'SMAP+Hugelius','SMAP','ERA5+Hugelius','ERA5','GFED500','','','','FontSize',12,'Location','northwest')
% set(sub3, 'YAxisLocation', 'right') 
% 
% 
% sub3.Position(1) = (sub1.Position(1) +sub2.Position(1)) / 2 ;
% 
% 
% 
% Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.41, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
% Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.41, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
% Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.385, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
% 
% 
% fontsize(Fig_Panel,14,'points')
% 
% 
% exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_Panel_01_BA_01.pdf', 'ContentType', 'vector');
% exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_Panel_01_BA_01.svg', 'ContentType', 'vector');
% exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_Panel_01_BA_01.png', 'ContentType', 'image');
% 
% close



%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%% Panel 1   with 3 by 1 format %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%


% plot(Emissions_sum_Hug_Mg_omginput_boreal_west_y./1000 + Emissions_sum_Hug_Mg_omginput_boreal_east_y./1000)
% hold on
% plot(Emissions_sum_Hug_Mg_omginput_boreal_y./1000)


Fig_Panel = figure('units','centimeters','position',[5 2 20 30])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(3,1,2) ; 
stacked_data = [Emissions_sum_Hug_Mg_omginput_boreal_y Emissions_sum_Hug_Mg_omginput_tropical_y] ; 
percent_boreal_of_total = Emissions_sum_Hug_Mg_omginput_boreal_y ./ (Emissions_sum_Hug_Mg_omginput_boreal_y + Emissions_sum_Hug_Mg_omginput_tropical_y) ; 
stacked_data = fliplr(stacked_data) ; 

% kilotonnes
%b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% terragram 
b1 = bar(Burn_date_minmax_year,stacked_data ./ 10^6 ,'stacked') ; 
hold on
b1(1).FaceColor = col_X;  % bottom stack (blue)
b1(2).FaceColor = col_C;  % top stack (red)


% textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
 ylim([0 150])
xtickangle( sub2 , 35 )
% legend('Northern','Tropics','location','northwest')
legend('Tropics','Northern','location','northwest')

ylabel('Fire emissions [TgC]')




% mean(Emissions_sum_Hug_Mg_omginput_boreal_y(9:11))  ./ mean(Emissions_sum_Hug_Mg_omginput_boreal_y(1:8)) 
%%%%%%%%%%%%%%%%%%% Sub 2 BA boreal tropical diff   %%%%%%%%%%%%%%%%%%%

% Panel 1 Burned area
sub1 = subplot(3,1,1) ; 

Emissions_sum_Mg_omginput_boreal_y_BA(Emissions_sum_Mg_omginput_boreal_y_BA == 0) = NaN ; 
Emissions_sum_Mg_omginput_tropical_y_BA(Emissions_sum_Mg_omginput_tropical_y_BA == 0) = NaN ; 

stacked_data_BA = [sum(~isnan(Emissions_sum_Mg_omginput_boreal_y_BA),2,'omitnan')  ...
    sum(~isnan(Emissions_sum_Mg_omginput_tropical_y_BA),2,'omitnan')] ; 
% times 500m² then to ha?
stacked_data_BA = stacked_data_BA.*500^2 ./ 10000 ./ 10^6 ; 
stacked_data_BA = fliplr(stacked_data_BA) ; 



% fitlm(stacked_data_BA(:,2),     Flux_50(region50 == 'Northern') )


percent_boreal_of_total2 = stacked_data_BA(:,2) ./ (sum(stacked_data_BA,2)) ; 
mean(percent_boreal_of_total2(9:11))


b2 = bar(Burn_date_minmax_year,stacked_data_BA  ,'stacked') ; 
hold on
b2(1).FaceColor = col_X;  % bottom stack (blue)
b2(2).FaceColor = col_C;  % top stack (red)
ylim([0 2.5])
% percent_boreal_of_total2 = stacked_data_BA(:,1) ./ (sum(stacked_data_BA,2)) ; 
% textplot2 = text(Burn_date_minmax_year - days(80),sum(stacked_data_BA,2) + 100000,num2str(round(percent_boreal_of_total2 .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
xtickangle( sub1 , 35 )
% legend('Northern','Tropics','location','northwest')
legend('Tropics','Northern','location','northwest')

ylabel('Burned area [million ha]')
% set(sub1, 'YAxisLocation', 'right')


% sum(Emissions_sum_Mg_omginput_boreal_y_BA,2,'omitnan') ./ 10^6
% Emissions_sum_Hug_Mg_omginput_boreal_y ./ 10^6


 % mean(  [ 0.7243, 0.7272, 0.6843])

%%%%%%%%%%%%%%%%%%% Sub 3 Emissions permutations boreal %%%%%%%%%%%%%%%%%%%
Burn_date_minmax_year_02 = (datetime('01-Jan-2015'):days(365):datetime('01-Jan-2025'))' ; 
sub3 = subplot(3,1,3) ; 
l1 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_omginput_boreal_y ./ 10^6 ,'-o','Color',col_C,'LineWidth',2) ; 
hold on
l2 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_omginput_boreal_y ./ 10^6 ,'-o','Color',col_L,'LineWidth',2) ; 
l3 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_Era1_boreal_y ./ 10^6 ,'-o','Color',col_K,'LineWidth',2) ; 
l4 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_Era1_boreal_y ./ 10^6 ,'-o','Color',col_T,'LineWidth',2) ; 
l5 = plot(Burn_date_minmax_year_02(1:end-3),Emissions_Mg_GFED_sum_y_boreal(1:end-2) ./ 10^6 ,'-o','Color',col_B,'LineWidth',2) ; 
l6 = plot(Burn_date_minmax_year_02,GFAS_PeatML50_emissions_annual(:,1),'-o','Color',col_S,'LineWidth',2) ; 


% fitlm(Emissions_sum_Hug_Mg_omginput_boreal_y(1:8) ./ 10^6, Emissions_Mg_GFED_sum_y_boreal(1:end-2) ./ 10^6)

% plot(Emissions_sum_Hug_Mg_omginput_boreal_y(1:8) ./ 10^6,Emissions_Mg_GFED_sum_y_boreal(1:end-2) ./ 10^6,'o')


% ylim(sub3,[0 5*10^4])
ylim(sub3,[0 50])
xlim(sub3,[datetime('01-Apr-2014') datetime('01-Apr-2025')])
xticks(Burn_date_minmax_year_02)
xticklabels(sub3,num2str(ymd(Burn_date_minmax_year)))
xtickangle( sub3 , 35 )
% xlabel('time')
ylabel('Emissions northern [TgC]')
legend(sub3,'SMAP+BD-corrected','SMAP','ERA5+BD-corrected','ERA5','GFED500','GFAS','','','FontSize',12,'Location','northwest')



% sub3.Position(1) = (sub1.Position(1) +sub2.Position(1)) / 2 ;
fontsize(Fig_Panel,14,'points')


Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.25, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.25, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.25, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 




exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_Panel_01_BA_06.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_Panel_01_BA_06.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_Panel_01_BA_06.png', 'ContentType', 'image');

close
















%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%% Panel 2   SM and FWI  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  Annual SM and FWI zscores relative to burned area all peatlands.
%   % this is all with monthly anomalies ... maybe better ot use normal
%   anomalies here?
%


% BA_boreal_y = BA_boreal_y*500^2 ./ 10000 ; 
% BA_tropical_y = BA_tropical_y*500^2 ./ 10000 ; 



Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(2,2,1) ; 
plot(SM_zscore_boreal_annual,BA_boreal_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(SM_zscore_boreal_annual(9:11),BA_boreal_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( SM_zscore_boreal_annual, BA_boreal_y ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1 output1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 

confint(fitresult1)
% % create fitobject with fit from R
% ft1 = fittype('a*exp(b*x)', ...
%              'independent','x', ...
%              'coefficients',{'a','b'});
% coeffvalues = [13666.373 -12.197]; fitobjR1 = cfit(ft1, coeffvalues(1), coeffvalues(2));
% hR1 = plot( fitobjR1,'-r');
% hR1.LineWidth = 2 ; 






lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.05 lgd1.Position(3)-0.02 lgd1.Position(4)-0.03], 'String', strcat('R^2 = ',num2str(round(gof1.rsquare,2),2))) ; 
ylabel(sub1,'Burned area [million ha]')
xlabel(sub1,'average SM z-score [-]')
% xlabel(sub1,'')
% xticklabels(sub1,'')


%%%%%%%%%%%%%%%%%%% Sub 2 %%%%%%%%%%%%%%%%
sub3 = subplot(2,2,3) ; 
plot(FWI_zscore_boreal_annual,BA_boreal_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(FWI_zscore_boreal_annual(9:11),BA_boreal_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( FWI_zscore_boreal_annual, BA_boreal_y ./ 10^6);
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult3, gof3] = fit( xData, yData, ft, opts );
h = plot( fitresult3,'-k');
h.LineWidth = 2 ; 

lgd3 = legend('2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ;  
annt3 = annotation('textbox', [lgd3.Position(1) lgd3.Position(2)-0.05 lgd3.Position(3)-0.02 lgd3.Position(4)-0.03], 'String', strcat('R^2 = ',num2str(round(gof3.rsquare,2),2))) ; 
ylabel(sub3,'Burned area [million ha]')
xlabel(sub3,'average FWI z-score [-]')
% xlabel(sub3,'')
% xticklabels(sub3,'')



%%%%%%%%%%%%%%%%%%% Sub 3 %%%%%%%%%%%%%%%%
sub2 = subplot(2,2,2) ; 
plot(SM_zscore_tropical_annual,BA_tropical_y./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(SM_zscore_tropical_annual(9:11),BA_tropical_y(9:11)./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
ylabel(sub2,'Total burned area [ha]')
% xlabel(sub2,'average SM z-score [-]')
xlabel(sub2,'')
title('tropical')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( SM_zscore_tropical_annual, BA_tropical_y./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
 % opts.StartPoint = [287458.247547422 -2.85657667574113];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend('2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ;
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.05 lgd2.Position(3)-0.02 lgd2.Position(4)-0.03], 'String', strcat('R^2 = ',num2str(round(gof2.rsquare,2),2))) ; 
% ylabel(sub3,'Burned area [million ha]')
ylabel(sub2,'')
xlabel(sub2,'average SM z-score [-]')
% xlabel(sub3,'')
% xticklabels(sub3,'')



%%%%%%%%%%%%%%%%%%% Sub 4 %%%%%%%%%%%%%%%%
sub4 = subplot(2,2,4) ; 
plot(FWI_zscore_tropical_annual,BA_tropical_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(FWI_zscore_tropical_annual(9:11),BA_tropical_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
ylabel(sub4,'Total burned area [ha]')
% xlabel(sub2,'average SM z-score [-]')
xlabel(sub4,'')
title('tropical')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( FWI_zscore_tropical_annual, BA_tropical_y ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [287458.247547422 -2.85657667574113];
[fitresult4, gof4] = fit( xData, yData, ft, opts );
h = plot( fitresult4,'-k');
h.LineWidth = 2 ; 

% % --- Predictions on original data ---
% y_pred = feval(fitresult4, xData);
% y_obs = yData;
% ss_res = sum((y_obs - y_pred).^2);
% ss_tot = sum((y_obs - mean(y_obs)).^2);
% R2 = 1 - (ss_res / ss_tot);


lgd4 = legend('2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
% annt4 = annotation('textbox', [lgd4.Position(1) lgd4.Position(2)-0.039 lgd4.Position(3)-0.02 lgd4.Position(4)-0.05], 'String', "R^2 = 0.16") ; 
annt4 = annotation('textbox', [lgd4.Position(1) lgd4.Position(2)-0.05 lgd4.Position(3)-0.02 lgd4.Position(4)-0.03], 'String', strcat('R^2 = ',num2str(round(gof4.rsquare,2),2))) ; 
annt4.BackgroundColor = [1 1 1] ; 

% ylabel(sub4,'Burned area [ha]')
ylabel(sub4,'')
xlabel(sub4,'average FWI z-score [-]')
% xlabel(sub4,'')
% xticklabels(sub4,'')

fontsize(Fig_Panel,14,'points')

%%%%%%%%%%%%%%%%%%% resize %%%%%%%%%%%%%%%%%%%%%%%


sub3.Position(2) =  sub3.Position(2) + 0.03 ; 
sub4.Position(2) =  sub4.Position(2) + 0.03 ; 

annt4.Position = [lgd4.Position(1) lgd4.Position(2)-0.05 lgd4.Position(3) lgd4.Position(4)-0.04] ; 
annt3.Position = [lgd3.Position(1) lgd3.Position(2)-0.05 lgd3.Position(3) lgd3.Position(4)-0.04] ; 
annt1.Position = [lgd1.Position(1) lgd1.Position(2)-0.05 lgd1.Position(3) lgd1.Position(4)-0.04] ; 
annt2.Position = [lgd2.Position(1) lgd2.Position(2)-0.05 lgd2.Position(3) lgd2.Position(4)-0.04] ; 


Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.41, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.41, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.41, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub4.Position(1), sub4.Position(2)+0.41, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_zscore_vs_BA_annual_fitted_and_pdf_25_05.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_zscore_vs_BA_annual_fitted_and_pdf_25_05.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_zscore_vs_BA_annual_fitted_and_pdf_25_05.png', 'ContentType', 'image');

close










%% Panel 2 but with ERA 5




Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
plot(SM_ERA_zscore_boreal_annual,BA_boreal_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(SM_ERA_zscore_boreal_annual(9:11),BA_boreal_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( SM_ERA_zscore_boreal_annual, BA_boreal_y./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 
lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.15 lgd1.Position(3) lgd1.Position(4)], 'String', "R^2 = 0.32") ; 
ylabel(sub1,'Total burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub1,'Burned area [ million ha]')
xlabel(sub1,'average ERA5 SM z-score [-]')
title('northern')

sub2 = subplot(1,2,2) ; 
plot(SM_ERA_zscore_tropical_annual,BA_tropical_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(SM_ERA_zscore_tropical_annual(9:11),BA_tropical_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( SM_ERA_zscore_tropical_annual, BA_tropical_y ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend(sub2,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.15 lgd2.Position(3) lgd2.Position(4)], 'String', "R^2 = 0.36") ; 
ylabel(sub1,'Total burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub2,'Burned area [million ha]')
xlabel(sub2,'average ERA5 SM z-score [-]')
title('tropical')

fontsize(Fig_Panel,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2) + 0.89, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)  + 0.89, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_ERA5_vs_BA_annual_fitted_and_pdf_25_04.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_ERA5_vs_BA_annual_fitted_and_pdf_25_04.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_ERA5_vs_BA_annual_fitted_and_pdf_25_04.png', 'ContentType', 'image');
close 




%% Panel 2 but with ERA T2M temperature. maybe do only summer temp?


ERA_5_T2M_annual_maxmonth_boreal



Fig_Panel = figure('units','centimeters','position',[5 2 35 14])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
plot(ERA_5_T2M_annual_maxmonth_boreal,BA_boreal_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(ERA_5_T2M_annual_maxmonth_boreal(9:11),BA_boreal_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
 xlim([16 19])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( ERA_5_T2M_annual_maxmonth_boreal', BA_boreal_y./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 
lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northwest','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.15 lgd1.Position(3) lgd1.Position(4)], 'String', "R^2 = 0.74") ; 
ylabel(sub1,'Burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub1,'Burned area [ million ha]')
xlabel(sub1,'T average of warmest month [°C]')
title('northern')

sub2 = subplot(1,2,2) ; 
plot(ERA_5_T2M_annual_maxmonth_tropical,BA_tropical_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(ERA_5_T2M_annual_maxmonth_tropical(9:11),BA_tropical_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([27 29])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( ERA_5_T2M_annual_maxmonth_tropical', BA_tropical_y ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend(sub2,'2015-2022','2023-2025','fitted curve','location','northwest','FontSize',12) ; 
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.15 lgd2.Position(3) lgd2.Position(4)], 'String', "R^2 = 0.03") ; 
ylabel(sub1,'Total burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub2,'Burned area [million ha]')
xlabel(sub2,'T average of warmest month [°C]')
title('tropical')

fontsize(Fig_Panel,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2) + 0.89, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)  + 0.89, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\T2M_ERA5_vs_BA_annual_fitted_and_pdf_25_04.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\T2M__ERA5_vs_BA_annual_fitted_and_pdf_25_04.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\T2M__ERA5_vs_BA_annual_fitted_and_pdf_25_04.png', 'ContentType', 'image');
close 



%% T2M but zscores






Fig_Panel = figure('units','centimeters','position',[5 2 35 14])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
plot(T2M_ERA_zscore_boreal_annual,BA_boreal_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(T2M_ERA_zscore_boreal_annual(9:11),BA_boreal_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( T2M_ERA_zscore_boreal_annual, BA_boreal_y./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 
lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.15 lgd1.Position(3) lgd1.Position(4)], 'String', "R^2 = 0.69") ; 
ylabel(sub1,'Total burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub1,'Burned area [ million ha]')
xlabel(sub1,'average ERA5 T z-score [-]')
title('northern')

sub2 = subplot(1,2,2) ; 
plot(T2M_ERA_zscore_tropical_annual,BA_tropical_y ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(T2M_ERA_zscore_tropical_annual(9:11),BA_tropical_y(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( T2M_ERA_zscore_boreal_annual, BA_tropical_y ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend(sub2,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.15 lgd2.Position(3) lgd2.Position(4)], 'String', "R^2 = 0.09") ; 
ylabel(sub1,'Total burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub2,'Burned area [million ha]')
xlabel(sub2,'average ERA5 T z-score [-]')
title('tropical')

fontsize(Fig_Panel,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2) + 0.89, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)  + 0.89, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\T2M_zscore_ERA5_vs_BA_annual_fitted_and_pdf_25_05.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\T2M_zscore_ERA5_vs_BA_annual_fitted_and_pdf_25_05.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\T2M_zscore_ERA5_vs_BA_annual_fitted_and_pdf_25_05.png', 'ContentType', 'image');
close 


















%% Panel 1 SM maps anomalies



%%%%%%%%%%%%%%%%%%%%%%%%%% Start FIgure %%%%%%%%%%%%%%%%%%%%%%%%
Fig1 = figure('units','centimeters','position',[10 3 30 23])  ;
%%%%%%%%%%%%%%%%%% sub 1 boreal %%%%%%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb1=colorbar;
% hcb1.Ticks = [-0.5:0.25:0.5];    
% ylabel(hcb1,'SM z-score [-]','FontSize',18)
title('2023-2025')
% xlabel('longitude')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
xticklabels('')
ylim([45 70])
xlim(sub1,[-150 100])
pbaspect([250 35 1])

load coastlines
geobackground = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  

uistack( h , "top" )


%%%%%%%%%%%%%%%%%%  sub 2 boreal %%%%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(4,1,2) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_15_22_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(SM_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb1=colorbar;
% hcb1.Ticks = [-0.5:0.25:0.5];    
% ylabel(hcb1,'SM z-score [-]','FontSize',18)
 hcb2=colorbar;
 hcb2.Ticks = [-0.5:0.25:0.5];    
 ylabel(hcb2,'SM z-score [-]','FontSize',18)
hcb2.Position = [0.9153    0.677    0.0193    0.2620];
title('2015-2022')
xlabel('longitude')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
% xticklabels('')
ylim([45 70])
xlim(sub2,[-150 100])
pbaspect([250 35 1])

load coastlines
geobackground = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  

uistack( h , "top" )

sub2.Position(2) =  sub2.Position(2) + 0.1 ; 
sub1.Position(2) =  sub1.Position(2) + 0.05 ; 




%%%%%%%%%%%%%%%%%%%%%%% sub3-1 %%%%%%%%%%%%%%%%%%%%%%%
sub31 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub31,[])
yticks(sub31,[])

h31 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h31,'LineStyle','none')
set(h31, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('South East Asia')
yticklabels('')
xticklabels('')
ylim([-10 6])
xlim([95 150])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h31 , "top" )

sub31.Position(1) = 0.56 ; 
sub31.Position(2) = 0.43 ; 
sub31.Position(3) = 0.3455 ; 


annotation('textbox', [0.80,0.55,0.05,0.020], ...
           'String', '2023-2025', ...
           'FitBoxToText', 'on','FontWeight', 'bold');



%%%%%%%%%%%%%%%%%%%%%%% sub3-2 %%%%%%%%%%%%%%%%%%%%%%%
sub32 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub32,[])
yticks(sub32,[])

h32 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h32,'LineStyle','none')
set(h32, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('Central Africa')
yticklabels('')
xticklabels('')
 ylim([-10 6])
 xlim([5 40])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h32 , "top" )

sub32.Position(1) = 0.34 ; 
sub32.Position(2) = 0.43 ; 
sub32.Position(3) = 0.20 ; 

%%%%%%%%%%%%%%%%%%%%%%% sub3-3 %%%%%%%%%%%%%%%%%%%%%%%
sub33 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub33,[])
yticks(sub33,[])

h33 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h33,'LineStyle','none')
set(h33, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('South America')
% yticklabels('')
xticklabels('')
  ylim([-10 6])
  xlim([-90 -60])
% pbaspect([50 14 1])
ylabel('latitude')
load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h33 , "top" )

sub33.Position(1) = 0.13 ; 
sub33.Position(2) = 0.43 ; 
sub33.Position(3) = 0.19 ; 


%%%%%%%%%%%%%%%%%%  sub 4-1 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub41 = axes('Position',[0.56,0.44,0.18,0.1577]) ; 
xticks(sub41,[])
yticks(sub41,[])

h41 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_15_22_map); 
set(h41,'LineStyle','none')
set(h41, 'AlphaData', ~isnan(SM_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% title('South East Asia')
yticklabels('')
ylim([-10 6])
xlim([95 150])
% pbaspect([50 14 1])
xlabel('longitude')
load coastlines
geobackground43 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h41 , "top" )

sub41.Position(1) = 0.56 ; 
sub41.Position(2) = 0.26 ; 
sub41.Position(3) = 0.3455 ; 


annotation('textbox', [0.80,0.38,0.05,0.020], ...
           'String', '2015-2022', ...
           'FitBoxToText', 'on','FontWeight', 'bold');


%%%%%%%%%%%%%%%%%%  sub 4-2 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub42 = axes('Position',[0.56,0.44,0.18,0.1577]) ; 
xticks(sub42,[])
yticks(sub42,[])

h42 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_15_22_map); 
set(h42,'LineStyle','none')
set(h42, 'AlphaData', ~isnan(SM_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% title('Central Africa')
yticklabels('')
% xticklabels('')
 ylim([-10 6])
 xlim([5 40])
 xlabel('longitude')
% pbaspect([50 14 1])

load coastlines
geobackground42 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h42 , "top" )

sub42.Position(1) = 0.34 ; 
sub42.Position(2) = 0.26 ; 
sub42.Position(3) = 0.20 ; 

%%%%%%%%%%%%%%%%%%  sub 4-3 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub43 = axes('Position',[0.56,0.44,0.18,0.1577]) ; 
xticks(sub43,[])
yticks(sub43,[])

h43 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_15_22_map); 
set(h43,'LineStyle','none')
set(h43, 'AlphaData', ~isnan(SM_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% title('South America')
 % yticklabels('')
 % xticklabels('')
  ylim([-10 6])
  xlim([-90 -60])
% pbaspect([50 14 1])
ylabel('latitude')
xlabel('longitude')
load coastlines
geobackground43 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h43 , "top" )

sub43.Position(1) = 0.13 ; 
sub43.Position(2) = 0.26 ; 
sub43.Position(3) = 0.19 ; 



%%%%%%%%%%%%%%%%%%%%%%%
sub2.Position(3:4) = sub1.Position(3:4) ; 



%%%%%%%%%%%%%%%%% Do additional side panels with pdfs? %%%%%%%%%%%%%%%%

pdfax1 = axes('Position', [ 0.1300 + 0.05    0.05    0.3    0.1577]);
% pdfax1.Position(2)  = pdfax1.Position(2) + 0.01
% pdfax1.Position(3)  = pdfax1.Position(4) -0.05

plot(linspace(-2.0,2.0,100),SM_zscore_boreal_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),SM_zscore_boreal_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)

ylabel(pdfax1,'pdf [-]')
xlabel(pdfax1,'average SM z-score [-]')

annotation('textbox', [ 0.135 + 0.05 + 0.02    0.1-0.01     0.12    0.1], ...
           'String', 'northern', ...
           'FitBoxToText', 'on','FontWeight', 'normal');


pdfax2 = axes('Position', [ 0.1300 + 0.3 + 0.177 - 0.04   0.05    0.3    0.1577]);
plot(linspace(-2.0,2.0,100),SM_zscore_tropical_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),SM_zscore_tropical_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)

ylabel(pdfax2,'pdf [-]')
xlabel(pdfax2,'average SM z-score [-]')

annotation('textbox', [ 0.1300 + 0.31 + 0.177 - 0.048 + 0.02   0.1-0.01    0.12    0.1], ...
           'String', 'tropical', ...
           'FitBoxToText', 'on','FontWeight', 'normal');


fontsize(Fig1,13,'points')



Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.16, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.16, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub33.Position(1), sub33.Position(2)+0.15, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub43.Position(1), sub43.Position(2)+0.15, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_e = annotation("textbox", [pdfax1.Position(1), pdfax1.Position(2)+0.15, 0.001, 0.001],  'string', 'e)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_f = annotation("textbox", [pdfax2.Position(1), pdfax2.Position(2)+0.15, 0.001, 0.001],  'string', 'f)', 'FontSize', 16, 'EdgeColor', 'none') ; 



% exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02.pdf', 'ContentType', 'vector');
% exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02.png', 'ContentType', 'image');


% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02','svg')
saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02','png')
 

close 




%% Panel 3 SM maps only for boreal zone






%%%%%%%%%%%%%%%%%%%%%%%%%% Start FIgure %%%%%%%%%%%%%%%%%%%%%%%%
Fig1 = figure('units','centimeters','position',[10 3 30 22])  ;
%%%%%%%%%%%%%%%%%% sub 1 boreal %%%%%%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
 hcb1=colorbar;
 hcb1.Ticks = [-0.5:0.25:0.5];    
% ylabel(hcb1,'SM z-score [-]','FontSize',18)
title('Northern')
% xlabel('longitude')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
xticklabels('')
ylim([45 70])
xlim(sub1,[-150 100])
pbaspect([250 35 1])

load coastlines
geobackground = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  

uistack( h , "top" )



%%%%%%%%%%%%%%%%%%%%%%% sub3-1 %%%%%%%%%%%%%%%%%%%%%%%
sub31 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub31,[])
yticks(sub31,[])

h31 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h31,'LineStyle','none')
set(h31, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('South East Asia')
yticklabels('')
xticklabels('')
ylim([-10 6])
xlim([95 150])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h31 , "top" )

sub31.Position(1) = 0.56 ; 
sub31.Position(2) = 0.55 ; 
sub31.Position(3) = 0.3455 ; 


% annotation('textbox', [0.80,0.55,0.05,0.020], ...
%            'String', '2023-2025', ...
%            'FitBoxToText', 'on','FontWeight', 'bold');



%%%%%%%%%%%%%%%%%%%%%%% sub3-2 %%%%%%%%%%%%%%%%%%%%%%%
sub32 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub32,[])
yticks(sub32,[])

h32 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h32,'LineStyle','none')
set(h32, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('Central Africa')
yticklabels('')
xticklabels('')
 ylim([-10 6])
 xlim([5 40])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h32 , "top" )

sub32.Position(1) = 0.34 ; 
sub32.Position(2) = 0.55 ; 
sub32.Position(3) = 0.20 ; 

%%%%%%%%%%%%%%%%%%%%%%% sub3-3 %%%%%%%%%%%%%%%%%%%%%%%
sub33 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub33,[])
yticks(sub33,[])

h33 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h33,'LineStyle','none')
set(h33, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('South America')
% yticklabels('')
xticklabels('')
  ylim([-10 6])
  xlim([-90 -60])
% pbaspect([50 14 1])
ylabel('latitude')
load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h33 , "top" )

sub33.Position(1) = 0.13 ; 
sub33.Position(2) = 0.55 ; 
sub33.Position(3) = 0.19 ; 




%%%%%%%%%%%%%%%%% Do additional side panels with pdfs? %%%%%%%%%%%%%%%%

pdfax1 = axes('Position', [ 0.1300 + 0.05    0.33    0.3    0.1577]);
% pdfax1.Position(2)  = pdfax1.Position(2) + 0.01
% pdfax1.Position(3)  = pdfax1.Position(4) -0.05

plot(linspace(-2.0,2.0,100),SM_zscore_boreal_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),SM_zscore_boreal_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend(pdfax1,'2015-2022','2023-2025','location','northeast','FontSize',14)

ylabel(pdfax1,'pdf [-]')
xlabel(pdfax1,'average SM z-score [-]')

annotation('textbox', [ 0.135 + 0.05 + 0.02    0.37     0.12    0.1], ...
           'String', 'northern', ...
           'FitBoxToText', 'on','FontWeight', 'normal','FontSize',14);


pdfax2 = axes('Position', [ 0.1300 + 0.3 + 0.177 - 0.04   0.33    0.3    0.1577]);

plot(linspace(-2.0,2.0,100),SM_zscore_tropical_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),SM_zscore_tropical_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend(pdfax2,'2015-2022','2023-2025','location','northeast','FontSize',14)

ylabel(pdfax2,'pdf [-]')
xlabel(pdfax2,'average SM z-score [-]')

annotation('textbox', [ 0.1300 + 0.31 + 0.177 - 0.048 + 0.02   0.37    0.12    0.1], ...
           'String', 'tropical', ...
           'FitBoxToText', 'on','FontWeight', 'normal','FontSize',14);



hcb1.Position = [0.915 0.55 0.015 0.37];
hcb1.Label.String = 'SM z-score [-]';


fontsize(Fig1,15,'points')


Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.19, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 

Figlabel_c = annotation("textbox", [sub33.Position(1), sub33.Position(2)+0.193, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 

Figlabel_e = annotation("textbox", [pdfax1.Position(1), pdfax1.Position(2)+0.193, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_f = annotation("textbox", [pdfax2.Position(1), pdfax2.Position(2)+0.193, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 



% exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02.pdf', 'ContentType', 'vector');
% exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_04.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_04.png', 'ContentType', 'image');

% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02','svg')
saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_04','png')
 
close















%% Panel 2 FWI maps anomalies


%%%%%%%%%%%%%%%%%%%%%%%%%% Start FIgure %%%%%%%%%%%%%%%%%%%%%%%%
Fig1 = figure('units','centimeters','position',[10 3 30 23])  ;
%%%%%%%%%%%%%%%%%% sub 1 boreal %%%%%%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_23_25_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(FWI_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb1=colorbar;
% hcb1.Ticks = [-0.5:0.25:0.5];    
% ylabel(hcb1,'SM z-score [-]','FontSize',18)
title('2023-2025')
% xlabel('longitude')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
xticklabels('')
ylim([45 70])
xlim(sub1,[-150 100])
pbaspect([250 35 1])

load coastlines
geobackground = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  

uistack( h , "top" )


%%%%%%%%%%%%%%%%%%  sub 2 boreal %%%%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(4,1,2) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_15_22_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(FWI_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb1=colorbar;
% hcb1.Ticks = [-0.5:0.25:0.5];    
% ylabel(hcb1,'SM z-score [-]','FontSize',18)
 hcb2=colorbar;
 hcb2.Ticks = [-0.5:0.25:0.5];    
 ylabel(hcb2,'FWI z-score [-]','FontSize',18)
hcb2.Position = [0.9153    0.677    0.0193    0.2620];
title('2015-2022')
xlabel('longitude')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
% xticklabels('')
ylim([45 70])
xlim(sub2,[-150 100])
pbaspect([250 35 1])

load coastlines
geobackground = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  

uistack( h , "top" )

sub2.Position(2) =  sub2.Position(2) + 0.1 ; 
sub1.Position(2) =  sub1.Position(2) + 0.05 ; 




%%%%%%%%%%%%%%%%%%%%%%% sub3-1 %%%%%%%%%%%%%%%%%%%%%%%
sub31 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub31,[])
yticks(sub31,[])

h31 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_23_25_map); 
set(h31,'LineStyle','none')
set(h31, 'AlphaData', ~isnan(FWI_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('South East Asia')
yticklabels('')
xticklabels('')
ylim([-10 6])
xlim([95 150])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h31 , "top" )

sub31.Position(1) = 0.56 ; 
sub31.Position(2) = 0.43 ; 
sub31.Position(3) = 0.3455 ; 


annotation('textbox', [0.80,0.55,0.05,0.020], ...
           'String', '2023-2025', ...
           'FitBoxToText', 'on','FontWeight', 'bold');



%%%%%%%%%%%%%%%%%%%%%%% sub3-2 %%%%%%%%%%%%%%%%%%%%%%%
sub32 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub32,[])
yticks(sub32,[])

h32 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_23_25_map); 
set(h32,'LineStyle','none')
set(h32, 'AlphaData', ~isnan(FWI_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('Central Africa')
yticklabels('')
xticklabels('')
 ylim([-10 6])
 xlim([5 40])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h32 , "top" )

sub32.Position(1) = 0.34 ; 
sub32.Position(2) = 0.43 ; 
sub32.Position(3) = 0.20 ; 

%%%%%%%%%%%%%%%%%%%%%%% sub3-3 %%%%%%%%%%%%%%%%%%%%%%%
sub33 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub33,[])
yticks(sub33,[])

h33 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_23_25_map); 
set(h33,'LineStyle','none')
set(h33, 'AlphaData', ~isnan(FWI_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
title('South America')
% yticklabels('')
xticklabels('')
  ylim([-10 6])
  xlim([-90 -60])
% pbaspect([50 14 1])
ylabel('latitude')
load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h33 , "top" )

sub33.Position(1) = 0.13 ; 
sub33.Position(2) = 0.43 ; 
sub33.Position(3) = 0.19 ; 


%%%%%%%%%%%%%%%%%%  sub 4-1 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub41 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub41,[])
yticks(sub41,[])

h41 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_15_22_map); 
set(h41,'LineStyle','none')
set(h41, 'AlphaData', ~isnan(FWI_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% title('South East Asia')
yticklabels('')
ylim([-10 6])
xlim([95 150])
% pbaspect([50 14 1])
xlabel('longitude')
load coastlines
geobackground43 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h41 , "top" )

sub41.Position(1) = 0.56 ; 
sub41.Position(2) = 0.26 ; 
sub41.Position(3) = 0.3455 ; 


annotation('textbox', [0.80,0.38,0.05,0.020], ...
           'String', '2015-2022', ...
           'FitBoxToText', 'on','FontWeight', 'bold');


%%%%%%%%%%%%%%%%%%  sub 4-2 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub42 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub42,[])
yticks(sub42,[])

h42 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_15_22_map); 
set(h42,'LineStyle','none')
set(h42, 'AlphaData', ~isnan(FWI_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% title('Central Africa')
yticklabels('')
% xticklabels('')
 ylim([-10 6])
 xlim([5 40])
 xlabel('longitude')
% pbaspect([50 14 1])

load coastlines
geobackground42 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h42 , "top" )

sub42.Position(1) = 0.34 ; 
sub42.Position(2) = 0.26 ; 
sub42.Position(3) = 0.20 ; 

%%%%%%%%%%%%%%%%%%  sub 4-3 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub43 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub43,[])
yticks(sub43,[])

h43 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, FWI_monthly_zscore_15_22_map); 
set(h43,'LineStyle','none')
set(h43, 'AlphaData', ~isnan(FWI_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap(flipud(redblue_color))
% title('South America')
 % yticklabels('')
 % xticklabels('')
  ylim([-10 6])
  xlim([-90 -60])
% pbaspect([50 14 1])
ylabel('latitude')
xlabel('longitude')
load coastlines
geobackground43 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h43 , "top" )

sub43.Position(1) = 0.13 ; 
sub43.Position(2) = 0.26 ; 
sub43.Position(3) = 0.19 ; 



%%%%%%%%%%%%%%%%%%%%%%%
sub2.Position(3:4) = sub1.Position(3:4) ; 



%%%%%%%%%%%%%%%%% Do additional side panels with pdfs? %%%%%%%%%%%%%%%%

pdfax1 = axes('Position', [ 0.1300 + 0.05    0.05    0.3    0.1577]);
% pdfax1.Position(2)  = pdfax1.Position(2) + 0.01
% pdfax1.Position(3)  = pdfax1.Position(4) -0.05

plot(linspace(-2.0,2.0,100),FWI_zscore_boreal_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),FWI_zscore_boreal_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)

ylabel(pdfax1,'pdf [-]')
xlabel(pdfax1,'average FWI z-score [-]')

annotation('textbox', [ 0.135 + 0.05    0.1-0.01     0.12    0.1], ...
           'String', 'northern', ...
           'FitBoxToText', 'on','FontWeight', 'normal');


pdfax2 = axes('Position', [ 0.1300 + 0.3 + 0.177 - 0.05   0.05   0.3    0.1577]);
plot(linspace(-2.0,2.0,100),SM_zscore_tropical_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),SM_zscore_tropical_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)

ylabel(pdfax2,'pdf [-]')
xlabel(pdfax2,'average FWI z-score [-]')

annotation('textbox', [ 0.1300 + 0.31 + 0.177 - 0.048   0.1-0.01    0.12    0.1], ...
           'String', 'tropical', ...
           'FitBoxToText', 'on','FontWeight', 'normal');


fontsize(Fig1,13,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.16, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.16, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub33.Position(1), sub33.Position(2)+0.15, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub43.Position(1), sub43.Position(2)+0.15, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_e = annotation("textbox", [pdfax1.Position(1), pdfax1.Position(2)+0.15, 0.001, 0.001],  'string', 'e)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_f = annotation("textbox", [pdfax2.Position(1), pdfax2.Position(2)+0.15, 0.001, 0.001],  'string', 'f)', 'FontSize', 16, 'EdgeColor', 'none') ; 


exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\FWI_zscore_maps_2325_vs_1522_03_02.png', 'ContentType', 'image');

saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\FWI_zscore_maps_2325_vs_1522_03_02','png');


% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\FWI_zscore_maps_2325_vs_1522_03_02','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\FWI_zscore_maps_2325_vs_1522_03_02','jpg')
close 


%% Map and pdf figure for Era T2M anomalies



%%%%%%%%%%%%%%%%%%%%%%%%%% Start FIgure %%%%%%%%%%%%%%%%%%%%%%%%
Fig1 = figure('units','centimeters','position',[10 3 30 23])  ;
%%%%%%%%%%%%%%%%%% sub 1 boreal %%%%%%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_23_25_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb1=colorbar;
% hcb1.Ticks = [-0.5:0.25:0.5];    
% ylabel(hcb1,'SM z-score [-]','FontSize',18)
title('2023-2025')
% xlabel('longitude')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
xticklabels('')
ylim([45 70])
xlim(sub1,[-150 100])
pbaspect([250 35 1])

load coastlines
geobackground = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  

uistack( h , "top" )


%%%%%%%%%%%%%%%%%%  sub 2 boreal %%%%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(4,1,2) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_15_22_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb1=colorbar;
% hcb1.Ticks = [-0.5:0.25:0.5];    
% ylabel(hcb1,'SM z-score [-]','FontSize',18)
 hcb2=colorbar;
 hcb2.Ticks = [-0.5:0.25:0.5];    
 ylabel(hcb2,'ERA5 T2M z-score [-]','FontSize',18)
hcb2.Position = [0.9153    0.677    0.0193    0.2620];
title('2015-2022')
xlabel('longitude')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
% xticklabels('')
ylim([45 70])
xlim(sub2,[-150 100])
pbaspect([250 35 1])

load coastlines
geobackground = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  

uistack( h , "top" )

sub2.Position(2) =  sub2.Position(2) + 0.1 ; 
sub1.Position(2) =  sub1.Position(2) + 0.05 ; 




%%%%%%%%%%%%%%%%%%%%%%% sub3-1 %%%%%%%%%%%%%%%%%%%%%%%
sub31 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub31,[])
yticks(sub31,[])

h31 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_23_25_map); 
set(h31,'LineStyle','none')
set(h31, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
title('South East Asia')
yticklabels('')
xticklabels('')
ylim([-10 6])
xlim([95 150])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h31 , "top" )

sub31.Position(1) = 0.56 ; 
sub31.Position(2) = 0.43 ; 
sub31.Position(3) = 0.3455 ; 


annotation('textbox', [0.80,0.55,0.05,0.020], ...
           'String', '2023-2025', ...
           'FitBoxToText', 'on','FontWeight', 'bold');



%%%%%%%%%%%%%%%%%%%%%%% sub3-2 %%%%%%%%%%%%%%%%%%%%%%%
sub32 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub32,[])
yticks(sub32,[])

h32 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_23_25_map); 
set(h32,'LineStyle','none')
set(h32, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
title('Central Africa')
yticklabels('')
xticklabels('')
 ylim([-10 6])
 xlim([5 40])
% pbaspect([50 14 1])

load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h32 , "top" )

sub32.Position(1) = 0.34 ; 
sub32.Position(2) = 0.43 ; 
sub32.Position(3) = 0.20 ; 

%%%%%%%%%%%%%%%%%%%%%%% sub3-3 %%%%%%%%%%%%%%%%%%%%%%%
sub33 = axes('Position',[0.56,0.42,0.18,0.1577]) ; 
xticks(sub33,[])
yticks(sub33,[])

h33 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_23_25_map); 
set(h33,'LineStyle','none')
set(h33, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
title('South America')
% yticklabels('')
xticklabels('')
  ylim([-10 6])
  xlim([-90 -60])
% pbaspect([50 14 1])
ylabel('latitude')
load coastlines
geobackground32 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h33 , "top" )

sub33.Position(1) = 0.13 ; 
sub33.Position(2) = 0.43 ; 
sub33.Position(3) = 0.19 ; 


%%%%%%%%%%%%%%%%%%  sub 4-1 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub41 = axes('Position',[0.56,0.44,0.18,0.1577]) ; 
xticks(sub41,[])
yticks(sub41,[])

h41 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_15_22_map); 
set(h41,'LineStyle','none')
set(h41, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
% title('South East Asia')
yticklabels('')
ylim([-10 6])
xlim([95 150])
% pbaspect([50 14 1])
xlabel('longitude')
load coastlines
geobackground43 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h41 , "top" )

sub41.Position(1) = 0.56 ; 
sub41.Position(2) = 0.26 ; 
sub41.Position(3) = 0.3455 ; 


annotation('textbox', [0.80,0.38,0.05,0.020], ...
           'String', '2015-2022', ...
           'FitBoxToText', 'on','FontWeight', 'bold');


%%%%%%%%%%%%%%%%%%  sub 4-2 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub42 = axes('Position',[0.56,0.44,0.18,0.1577]) ; 
xticks(sub42,[])
yticks(sub42,[])

h42 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_15_22_map); 
set(h42,'LineStyle','none')
set(h42, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
% title('Central Africa')
yticklabels('')
% xticklabels('')
 ylim([-10 6])
 xlim([5 40])
 xlabel('longitude')
% pbaspect([50 14 1])

load coastlines
geobackground42 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h42 , "top" )

sub42.Position(1) = 0.34 ; 
sub42.Position(2) = 0.26 ; 
sub42.Position(3) = 0.20 ; 

%%%%%%%%%%%%%%%%%%  sub 4-3 tropics %%%%%%%%%%%%%%%%%%%%%%%
sub43 = axes('Position',[0.56,0.44,0.18,0.1577]) ; 
xticks(sub43,[])
yticks(sub43,[])

h43 = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, ERA_5_T2M_monthly_zscore_15_22_map); 
set(h43,'LineStyle','none')
set(h43, 'AlphaData', ~isnan(ERA_5_T2M_monthly_zscore_15_22_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-0.5 0.5])
colormap((redblue_color))
% title('South America')
 % yticklabels('')
 % xticklabels('')
  ylim([-10 6])
  xlim([-90 -60])
% pbaspect([50 14 1])
ylabel('latitude')
xlabel('longitude')
load coastlines
geobackground43 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( h43 , "top" )

sub43.Position(1) = 0.13 ; 
sub43.Position(2) = 0.26 ; 
sub43.Position(3) = 0.19 ; 



%%%%%%%%%%%%%%%%%%%%%%%
sub2.Position(3:4) = sub1.Position(3:4) ; 



%%%%%%%%%%%%%%%%% Do additional side panels with pdfs? %%%%%%%%%%%%%%%%

pdfax1 = axes('Position', [ 0.1300 + 0.05    0.05    0.3    0.1577]);
% pdfax1.Position(2)  = pdfax1.Position(2) + 0.01
% pdfax1.Position(3)  = pdfax1.Position(4) -0.05

plot(linspace(-2.0,2.0,100),ERA_T2M_zscore_boreal_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),ERA_T2M_zscore_boreal_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)

ylabel(pdfax1,'pdf [-]')
xlabel(pdfax1,'average SM z-score [-]')

annotation('textbox', [ 0.135 + 0.05 + 0.02    0.1-0.01     0.12    0.1], ...
           'String', 'northern', ...
           'FitBoxToText', 'on','FontWeight', 'normal');


pdfax2 = axes('Position', [ 0.1300 + 0.3 + 0.177 - 0.04   0.05    0.3    0.1577]);
plot(linspace(-2.0,2.0,100),ERA_T2M_zscore_tropical_15_22_pdf,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(-2.0,2.0,100),ERA_T2M_zscore_tropical_23_25_pdf,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)

ylabel(pdfax2,'pdf [-]')
xlabel(pdfax2,'average SM z-score [-]')

annotation('textbox', [ 0.1300 + 0.31 + 0.177 - 0.048 + 0.02   0.1-0.01    0.12    0.1], ...
           'String', 'tropical', ...
           'FitBoxToText', 'on','FontWeight', 'normal');


fontsize(Fig1,13,'points')



Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.16, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.16, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub33.Position(1), sub33.Position(2)+0.15, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub43.Position(1), sub43.Position(2)+0.15, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_e = annotation("textbox", [pdfax1.Position(1), pdfax1.Position(2)+0.15, 0.001, 0.001],  'string', 'e)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_f = annotation("textbox", [pdfax2.Position(1), pdfax2.Position(2)+0.15, 0.001, 0.001],  'string', 'f)', 'FontSize', 16, 'EdgeColor', 'none') ; 



% exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02.pdf', 'ContentType', 'vector');
% exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\ERA_T2M_zscore_maps_2325_vs_1522_03_02.png', 'ContentType', 'image');


% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02','svg')
saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02','png')
 

close 





















%% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%              Burned area is not driving 100% of the emissions, drier
%              comditions also lead to higher combustion completeness
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


 Emissions_boreal_y_by_BA =   Emissions_sum_Mg_omginput_boreal_y_BA ./ (500^2 / 10000); 
 Emissions_tropical_y_by_BA = Emissions_sum_Mg_omginput_tropical_y_BA ./ (500^2 / 10000)  ; 

% Emissions_sum_Hug_Mg_omginput_boreal_y
% Emissions_sum_Hug_Mg_omginput_boreal_y_BA

% sum(~isnan(Emissions_sum_Hug_Mg_omginput_boreal_y),2) .* 500^2 ./ 10000
% Emissions_sum_Hug_Mg_omginput_boreal_y ./ BA_boreal_y 
% (Emissions_sum_Hug_Mg_omginput_boreal_y ./ BA_boreal_y) ./ 1000 
% BA_boreal_y
% 0.05 * 500^2 


Emissions_boreal_y_by_BA(Emissions_boreal_y_by_BA == 0) = NaN ; 
Emissions_tropical_y_by_BA(Emissions_tropical_y_by_BA == 0) = NaN ; 


[Emissions_boreal_y_by_BA_pdf_15_22,xi] = ksdensity(reshape(Emissions_boreal_y_by_BA(1:8,:),[],1),linspace(0,100,1000)) ; 
[Emissions_boreal_y_by_BA_pdf_23_24,xi] = ksdensity(reshape(Emissions_boreal_y_by_BA(9:11,:),[],1),linspace(0,100,1000)) ; 

[Emissions_tropical_y_by_BA_pdf_15_22,xi] = ksdensity(reshape(Emissions_tropical_y_by_BA(1:8,:),[],1),linspace(0,200,1000)) ; 
[Emissions_tropical_y_by_BA_pdf_23_24,xi] = ksdensity(reshape(Emissions_tropical_y_by_BA(9:11,:),[],1),linspace(0,200,1000)) ; 


Emissions_boreal_y_by_BA_mean = mean(Emissions_boreal_y_by_BA,2,'omitnan') ; 
Emissions_tropical_y_by_BA_mean = mean(Emissions_tropical_y_by_BA,2,'omitnan') ; 

Emissions_boreal_west_y_by_BA_mean = BA_boreal_west_y_emission_sum ./ (BA_boreal_west_y_sum .* 25) ; 
Emissions_boreal_east_y_by_BA_mean = BA_boreal_east_y_emission_sum ./  (BA_boreal_east_y_sum .* 25) ; 




% BA_boreal_west_y
% histogram(BA_boreal_east_y)
% 
% plot(sum(Emissions_sum_Mg_omginput_boreal_y_BA,2,'omitnan')./ 10^6) 
% hold on
% plot(sum(BA_boreal_west_y,2,'omitnan')./ 10^6) 



%%%%%%%%%%%%%%%%%%%%%%%%%% Start FIgure %%%%%%%%%%%%%%%%%%%%%%%%
Fig1 = figure('units','centimeters','position',[10 3 30 23])  ;
%%%%%%%%%%%%%%%%%% sub 1 boreal %%%%%%%%%%%%%%%%%%%%%%%%%

% Panel 1 Burned area
sub1 = subplot(2,2,1) ; 

Emissions_sum_Mg_omginput_boreal_y_BA(Emissions_sum_Mg_omginput_boreal_y_BA == 0) = NaN ; 
Emissions_sum_Mg_omginput_tropical_y_BA(Emissions_sum_Mg_omginput_tropical_y_BA == 0) = NaN ; 

stacked_data_BA = [sum(~isnan(Emissions_sum_Mg_omginput_boreal_y_BA),2,'omitnan')  ...
    sum(~isnan(Emissions_sum_Mg_omginput_tropical_y_BA),2,'omitnan')] ; 
% times 500m² then to ha?
stacked_data_BA = stacked_data_BA.*500^2 ./ 10000 ; 
b1 = bar(Burn_date_minmax_year,stacked_data_BA ./ 10^6  ,'stacked') ; 
hold on
b1(1).FaceColor = col_C;  % bottom stack (blue)
b1(2).FaceColor = col_X;  % top stack (red)
% percent_boreal_of_total2 = stacked_data_BA(:,1) ./ (sum(stacked_data_BA,2)) ; 
% textplot2 = text(Burn_date_minmax_year - days(80),sum(stacked_data_BA,2) + 100000,num2str(round(percent_boreal_of_total2 .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
xtickangle( sub1 , 35 )
legend('BA northern','BA tropics','location','northwest')
ylabel('Total burned area [million ha]')
% set(sub1, 'YAxisLocation', 'right')



sub3 = subplot(2,2,3) ; 
plot(linspace(0,100,1000),Emissions_boreal_y_by_BA_pdf_15_22,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(0,100,1000),Emissions_boreal_y_by_BA_pdf_23_24,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)
ylabel(sub3,'probability density [-]')
xlabel(sub3,'Emissions per BA [Mg / ha]')
title(sub3,'northern')

sub4 = subplot(2,2,4) ; 
plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_15_22,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_23_24,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)
ylabel(sub4,'probability density [-]')
xlabel(sub4,'Emissions per BA [Mg / ha]')
title(sub4,'tropical')

sub1.Position(3) = 0.775 ; 



fontsize(Fig1,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.41, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.38, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub4.Position(1), sub4.Position(2)+0.38, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 



saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_per_BA_pdfs_25_02','svg')
saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_per_BA_pdfs_25_02','png')
close 


exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_pdfs_25_02.pdf', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_pdfs_25_02.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_pdfs_25_02.png', 'ContentType', 'image');


%% Same figures of EMissions/BA but no emission bars, just pdfs



%%%%%%%%%%%%%%%%%%%%%%%%%% Start FIgure %%%%%%%%%%%%%%%%%%%%%%%%
Fig1 = figure('units','centimeters','position',[10 3 25 17])  ;
%%%%%%%%%%%%%%%%%% sub 1 boreal %%%%%%%%%%%%%%%%%%%%%%%%%

 
sub1 = subplot(2,2,1) ; 
plot(linspace(0,100,1000),Emissions_boreal_y_by_BA_pdf_15_22,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(0,100,1000),Emissions_boreal_y_by_BA_pdf_23_24,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)
ylabel(sub1,'probability density [-]')
xlabel(sub1,'Emissions per BA [Mg / ha]')
yticks(sub1, 0:0.02:0.08) ; 
ylim([0 0.08])
title(sub1,'northern')

sub2 = subplot(2,2,2) ; 
plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_15_22,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_23_24,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)
ylabel(sub2,'probability density [-]')
xlabel(sub2,'Emissions per BA [Mg / ha]')
title(sub2,'tropical')
ylim(sub2,[0 0.015])

cd('E:\Daten Baur\Matlab code')
col_C_light = hex2rgb('9EC6F0') ; 
col_C_heavy = hex2rgb('0C7DE8');

sub3 = subplot(2,2,3) ; 
plot(Burn_date_minmax_year,Emissions_boreal_west_y_by_BA_mean,'Color',col_C_heavy,'LineWidth',2)
hold on
plot(Burn_date_minmax_year,Emissions_boreal_east_y_by_BA_mean,'Color',col_C_light,'LineWidth',2)
xlabel('time')
ylabel('Emissions per BA [Mg / ha]')
legend('Eurasia','North America')



sub3.Position(3) = 0.775

fontsize(Fig1,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.4, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.4, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.4, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 



% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_per_BA_pdfs_25_03','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_per_BA_pdfs_25_03','png')


exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_pdfs_25_04.pdf', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_pdfs_25_04.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_pdfs_25_04.png', 'ContentType', 'image');

close 












%% Additional figure for testing. Emissions stacked 2015-2022 vs 2023-2025 for boreal west and east
% addd emissions per burned area as well


% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y_sum')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y_sum')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y_sum')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y_sum')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y_emission_sum')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y_emission_sum')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y_emission_sum')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y_emission_sum')


% sum(~isnan(BA_boreal_west_y),2) * 25


Fig_Panel = figure('units','centimeters','position',[5 2 35 20])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
stacked_data = [BA_boreal_west_y_emission_sum  BA_boreal_east_y_emission_sum] ; 
b1 = bar(Burn_date_minmax_year,stacked_data ./ 10^6 ,'stacked') ; 
hold on
b1(1).FaceColor = col_C;  % bottom stack (blue)
b1(2).FaceColor = col_X;  % top stack (red)

% textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
ylim([0 2*10^4])
xtickangle( sub1 , 35 )
legend('Boreal west','Boreal east','location','northwest')
ylabel('Fire emissions [kilotonnes]')


%%%%%%%%%%%%%%%%%%%%%% Sub 2 Emissions intensity   %%%%%%%%%%%%%%%%%%%%%%%%

Emissions_boreal_west_y_by_BA =   (BA_boreal_west_y) ./ (500^2 ./ 10000); 

Emissions_boreal_east_y_by_BA =    (BA_boreal_east_y) ./ (500^2 ./ 10000); 

Emissions_boreal_west_y_by_BA(Emissions_boreal_west_y_by_BA == 0) = NaN ; 
Emissions_boreal_east_y_by_BA(Emissions_boreal_east_y_by_BA == 0) = NaN ; 

[Emissions_boreal_y_by_BA_pdf_west,xi] = ksdensity(reshape(Emissions_boreal_west_y_by_BA,[],1),linspace(0,100,1000)) ; 
[Emissions_boreal_y_by_BA_pdf_east,xi] = ksdensity(reshape(Emissions_boreal_east_y_by_BA,[],1),linspace(0,100,1000)) ; 

 
sub2 = subplot(1,2,2) ; 
plot(linspace(0,100,1000),Emissions_boreal_y_by_BA_pdf_west,'Color',col_C,'LineWidth',2)
hold on
plot(linspace(0,100,1000),Emissions_boreal_y_by_BA_pdf_east,'Color',col_X,'LineWidth',2)
legend('boreal west','boreal east','location','northeast','FontSize',12)
ylabel(sub2,'probability density [-]')
xlabel(sub2,'Emissions per BA [Mg / ha]')
title(sub2,'northern')

Fig_Panel.Position(4) = 14 ; 


saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_per_BA_borealWE_pdfs_25','svg')
saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_per_BA_borealWE_pdfs_25','png')
close 

exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_borealWE_pdfs_25.pdf', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_borealWE_pdfs_25.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_per_BA_borealWE_pdfs_25.png', 'ContentType', 'image');

% 
% 
% Emissions_tropical_west_y_by_BA =   (BA_tropical_west_y ) ./ (500^2 ./ 10000); 
% 
% Emissions_tropical_east_y_by_BA =    (BA_tropical_east_y) ./ (500^2 ./ 10000); 
% 
% Emissions_tropical_west_y_by_BA(Emissions_tropical_west_y_by_BA == 0) = NaN ; 
% Emissions_tropical_east_y_by_BA(Emissions_tropical_east_y_by_BA == 0) = NaN ; 
% 
% [Emissions_tropical_y_by_BA_pdf_west,xi] = ksdensity(reshape(Emissions_tropical_west_y_by_BA,[],1),linspace(0,200,1000)) ; 
% [Emissions_tropical_y_by_BA_pdf_east,xi] = ksdensity(reshape(Emissions_tropical_east_y_by_BA,[],1),linspace(0,200,1000)) ; 
% 
% 
% sub2 = subplot(2,2,4) ; 
% plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_west,'Color',col_C,'LineWidth',2)
% hold on
% plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_east,'Color',col_X,'LineWidth',2)
% legend('tropical west','tropical east','location','northeast','FontSize',12)
% ylabel(sub2,'probability density [-]')
% xlabel(sub2,'Emissions per BA [kilotonnes / ha]')
% title(sub2,'tropical')





%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 2023 NA fires were 15 Mega ha so 15 000 000 ha. If like 10% is on peat
%%% tha
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%5%%





0.004 * 1.5*10^6

figure
Emissions_sum_Hug_Mg_omginput_boreal_y_BA(Emissions_sum_Mg_omginput_boreal_y_BA == 0) = NaN ; 
histogram(Emissions_sum_Mg_omginput_boreal_y_BA)
hold on


figure
histogram(BA_boreal_west_y) ; hold on
histogram(BA_boreal_east_y)
xlim([0 3000])





%% New Panel with boreal east vs west differences do emissions BA and then proportion map and exp fits.


% load emissions east west 25
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_west_y') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_west_y') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_west_y') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_west_y') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_west_y_BA') ; 
% % east


cd('E:\Daten Baur\Matlab code')
col_C = hex2rgb('3399FF') ;
col_C_light = hex2rgb('9EC6F0') ; 
col_C_heavy = hex2rgb('0C7DE8');


Fig_Panel = figure('units','centimeters','position',[5 2 35 20])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(2,2,1) ; 
stacked_data = [Emissions_sum_Hug_Mg_omginput_boreal_west_y Emissions_sum_Hug_Mg_omginput_boreal_east_y] ; 
b1 = bar(Burn_date_minmax_year,stacked_data ./ 10^6 ,'stacked') ; 
hold on
b1(1).FaceColor = col_C_light;  % bottom stack (blue)
b1(2).FaceColor = col_C_heavy;  % top stack (red)

% textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
ylim(sub1,[0 30])
xtickangle( sub1 , 35 )
legend('North America','Eurasia','location','northwest')
ylabel('Fire emissions [TgC]')



sub2 = subplot(1,2,2) ; 
stacked_data = [Emissions_sum_Mg_omginput_boreal_west_y_BA Emissions_sum_Mg_omginput_boreal_east_y_BA] ; 
b1 = bar(Burn_date_minmax_year,stacked_data ./ 10^6 ,'stacked') ; 
hold on
b1(1).FaceColor = col_C_light;  % bottom stack (blue)
b1(2).FaceColor = col_C_heavy;  % top stack (red)

% textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
ylim(sub2,[0 2.5])
xtickangle( sub1 , 35 )
legend('North America','Eurasia','location','northwest')
ylabel('Burned area [million ha]')



%%%%%%%%%%%%%% sub 3 and sub32 for map of proportions %%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%% interpolate colorscale %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
bam_color_interp = NaN(256*2,3) ; 
bam_color_interp(1:256/2,:) = bam_color(1:256/2,:) ; 

bam_color_rest1 = interp1(1:128,bam_color(129:end,1),linspace(1,128,128*3)) ; 
bam_color_rest2 = interp1(1:128,bam_color(129:end,2),linspace(1,128,128*3)) ; 
bam_color_rest3 = interp1(1:128,bam_color(129:end,3),linspace(1,128,128*3)) ; 

bam_color_interp(129:end,1) = bam_color_rest1 ;
bam_color_interp(129:end,2) = bam_color_rest2 ;
bam_color_interp(129:end,3) = bam_color_rest3 ;

% plot(bam_color_interp)

%%%%%%%%%%%%%%%% Sub 3 Emissions tropic boreal cumulative %%%%%%%%%%%%%%%%%%


Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025(Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025 == 0) = NaN ; 
Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022(Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 == 0) = NaN ; 


Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025_per_yr = Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025 ./ 3 ; 
Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022_per_yr = Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 ./ 8 ; 


% xmap = Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025 ./ (Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 + Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025) ; 
xmap = Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025_per_yr ./ Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022_per_yr ; 




%%%%%%%%%%%%% ax 1 slice for boreal %%%%%%%%%%%%%%

sub3 = axes('Position', [0.08000    0.10    0.42    0.5]);
map3 = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, xmap); 
set(map3,'LineStyle','none')
shading flat
hold on
clim([0 20])
xticklabels('')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
% title(sub3,"2023-2025 per year emissions relative to 2015-2022 per year emissions")
title(sub3,"Annual average emissions in 2023-2025 relative to 2015-2022 annual average emissions")

% pbaspect([360 180 1])
fontsize(16,'points')
ylim([45 72])
xlim(sub3,[-150 100])
pbaspect([250 37 1])
load coastlines
geobackground2 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( map3 , "top" )

%%%%%%%%%%%%% ax 2 slice for tropical %%%%%%%%%%%%%%

sub32 = axes('Position', [0.0800    -0.04    0.42    0.5]);
map32 = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, xmap); 
set(map32,'LineStyle','none')
shading flat
hold on
clim([0 20])
 xlabel('longitude')
% xticklabels('')
ylabel('latitude')
plot(CoastlineLon, CoastlineLat,'Color','k');
hold on
% pbaspect([360 180 1])
fontsize(16,'points')
ylim(sub32,[-15 25])
xlim([-88 150])
pbaspect([360 50 1])
load coastlines
geobackground2 = geoshow(coastlat, coastlon, ...
        'DisplayType', 'polygon', ...
        'FaceColor', [0.8 0.8 0.8]);  
uistack( map32 , "top" )

hcb=colorbar(sub32);
ylabel(hcb,'Proportion','FontSize',18)
hcb.Position = [0.87   0.1150    0.0159    0.2605] ; 



sub2.Position(1) =  sub2.Position(1) -0.05 ; 
sub2.Position(2) =  sub1.Position(2)  ; 
sub2.Position(4) =  sub1.Position(4)  ; 


sub3.Position(1)  =  sub1.Position(1)  ; 
sub32.Position(1) =  sub1.Position(1)  ; 
sub3.Position(3)  =  0.7250  ; 
sub32.Position(3) =  0.7250 ; 

sub3.Position(2)  =  0.1  ; 
sub32.Position(2) = -0.1 ; 

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.38, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.38, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.385, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 


fontsize(Fig_Panel,14,'points')

% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_BA_boreal_eastwest_proportion_map_01','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_02\Emissions_BA_boreal_eastwest_proportion_map_01','png')
% close 

exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_BA_boreal_eastwest_proportion_map_04.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_BA_boreal_eastwest_proportion_map_04.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\Emissions_BA_boreal_eastwest_proportion_map_04.png', 'ContentType', 'image');

close







%% New Panel with anomalies to BA exponental fits for east and west boreal


% load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_zscore_boreal_west_annual')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\FWI_zscore_boreal_west_annual')
% load('F:\projects\peat_fire_emissions\data\data_for_panels\SM_ERA_zscore_boreal_west_annual')



Fig_Panel = figure('units','centimeters','position',[5 2 35 13])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
plot(SM_zscore_boreal_west_annual,Emissions_sum_Mg_omginput_boreal_west_y_BA ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(SM_zscore_boreal_west_annual(9:11),Emissions_sum_Mg_omginput_boreal_west_y_BA(9:11)./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('North America')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)

% curve fit
[xData, yData] = prepareCurveData( SM_zscore_boreal_west_annual, Emissions_sum_Mg_omginput_boreal_west_y_BA ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 
lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.05 lgd1.Position(3)-0.02 lgd1.Position(4)-0.03], 'String', "R^2 = 0.81") ; 
ylabel(sub1,'Total burned area [ million ha]')
xlabel(sub1,'average SM z-score [-]')


sub2 = subplot(1,2,2) ; 
plot(SM_zscore_boreal_east_annual,Emissions_sum_Mg_omginput_boreal_east_y_BA ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(SM_zscore_boreal_east_annual(9:11),Emissions_sum_Mg_omginput_boreal_east_y_BA(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('Eurasia')
xlim([-1 1])
ylim([0 0.04])
yticks(0:0.01:0.04)

% curve fit
[xData, yData] = prepareCurveData( SM_zscore_boreal_east_annual, Emissions_sum_Mg_omginput_boreal_east_y_BA ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend(sub2,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.05 lgd2.Position(3)-0.02 lgd2.Position(4)-0.03], 'String', "R^2 = 0.04") ; 
ylabel(sub2,'Total burned area [million ha]')
xlabel(sub2,'average SM z-score [-]')
% xlabel(sub2,'')
% xticklabels(sub2,'')


fontsize(Fig_Panel,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.88, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.88, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\BA_SM_zscore_exp_boreal_westeast_01.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\BA_SM_zscore_exp_boreal_westeast_01.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\BA_SM_zscore_exp_boreal_westeast_01.png', 'ContentType', 'image');

close


h = plot( fitresult2,'k','predfun');

% now with FWI
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



Fig_Panel = figure('units','centimeters','position',[5 2 35 13])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
plot(FWI_zscore_boreal_west_annual,Emissions_sum_Mg_omginput_boreal_west_y_BA ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(FWI_zscore_boreal_west_annual(9:11),Emissions_sum_Mg_omginput_boreal_west_y_BA(9:11)./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('North America')
xlim([-1 1])
ylim([0 1.6])
yticks(0:0.4:1.6)

% curve fit
[xData, yData] = prepareCurveData( FWI_zscore_boreal_west_annual, Emissions_sum_Mg_omginput_boreal_west_y_BA ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 
lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.05 lgd1.Position(3)-0.02 lgd1.Position(4)-0.03], 'String', "R^2 = 0.94") ; 
ylabel(sub1,'Total burned area [million ha]')
xlabel(sub1,'average FWI z-score [-]')


sub2 = subplot(1,2,2) ; 
plot(FWI_zscore_boreal_east_annual,Emissions_sum_Mg_omginput_boreal_east_y_BA ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(FWI_zscore_boreal_east_annual(9:11),Emissions_sum_Mg_omginput_boreal_east_y_BA(9:11) ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('Eurasia')
xlim([-1 1])
ylim([0 0.04])
yticks(0:0.01:0.04)

% curve fit
[xData, yData] = prepareCurveData( FWI_zscore_boreal_east_annual, Emissions_sum_Mg_omginput_boreal_east_y_BA ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend(sub2,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.05 lgd2.Position(3)-0.02 lgd2.Position(4)-0.03], 'String', "R^2 = 0.10") ; 
ylabel(sub2,'Total burned area [million ha]')
xlabel(sub2,'average FWI z-score [-]')
% xlabel(sub2,'')
% xticklabels(sub2,'')


fontsize(Fig_Panel,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.88, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.88, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\BA_FWI_zscore_exp_boreal_westeast_01.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\BA_FWI_zscore_exp_boreal_westeast_01.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\BA_FWI_zscore_exp_boreal_westeast_01.png', 'ContentType', 'image');

close


















%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Additional figure of SM and FWI seasonality
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear


cd('F:\projects\peat_fire_emissions\data\emissions_02')
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput25') ; 
load('F:\koeppen_geiger\processed\Gfed_500_biomes') ; 
load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array_25.mat')
load('F:\MODIS\MCD_peat\processed\EASE_lat_safe_array_25')   ;
load('F:\MODIS\MCD_peat\processed\EASE_lon_safe_array_25')   ;
load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array_25')   ;
load('F:\MODIS\MCD_peat\processed\MODIS_landcover_array')   ;
load('F:\MODIS\MCD_peat\processed\Koepp_G_landcover_array')   ;
Koepp_G_landcover_array(isnan(Koepp_G_landcover_array)) = [] ;


% this is allpeatlands data
load("F:\projects\peat_fire_emissions\data\allpeatlands50\istropical_mask_array.mat")
load("F:\projects\peat_fire_emissions\data\allpeatlands50\isboreal_west_mask_array.mat")
load("F:\projects\peat_fire_emissions\data\allpeatlands50\isboreal_mask_array.mat")
load("F:\projects\peat_fire_emissions\data\allpeatlands50\isboreal_east_mask_array.mat")


cd('F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands')
load('mvr_orgcorrect.mat')
load('FWI_all_peatlands50_array.mat')
% datetime_SMAP = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')
load("F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat")



load("F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands\SM_non_monthly_zscore_25.mat")
load("F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands\SM_monthly_zscore_25.mat")

load("F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands\FWI_non_monthly_zscore.mat")
load("F:\projects\peat_fire_emissions\data\SM_retrieval\Output_all_peatlands\FWI_monthly_zscore.mat")

load('F:\MODIS\MCD_peat\processed\SMAP_row_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_col_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lat_9km_peat50_array') ; 
load('F:\MODIS\MCD_peat\processed\SMAP_lon_9km_peat50_array') ; 






%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Calculate masks for boreal and tropical emissions

isboreal_mask_emission   = EASE_lat_safe_array > 40  ; 
istropical_mask_emission = EASE_lat_safe_array < 40 &  EASE_lat_safe_array > -20 ; 


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

isIndonesia_array =SMAP_lon_9km_peat50_array  > 60 ;
isAfrica_array = SMAP_lon_9km_peat50_array  < 60 ;

isUS_mask = EASE_lon_safe_array < 0 ; 
isAsia_mask = EASE_lon_safe_array > 0 ; 

isIndonesia_mask = EASE_lon_safe_array > 60 ; 
isAfrica_mask = EASE_lon_safe_array < 60 ; 


Emissions_boreal = Emissions_sum_Hug_Mg_omginput(isboreal_mask_emission,:) ; 
Emissions_tropical = Emissions_sum_Hug_Mg_omginput(istropical_mask_emission,:) ; 

Emissions_boreal_west = Emissions_sum_Hug_Mg_omginput(isboreal_mask_emission & isUS_mask,:) ; 
Emissions_boreal_east = Emissions_sum_Hug_Mg_omginput(isboreal_mask_emission & isAsia_mask,:) ; 

Emissions_tropical_west = Emissions_sum_Hug_Mg_omginput(istropical_mask_emission & isAfrica_mask,:) ; 
Emissions_tropical_east = Emissions_sum_Hug_Mg_omginput(istropical_mask_emission & isIndonesia_mask,:) ; 


Burndate_boreal = Burn_date_safe_array(isboreal_mask_emission,:) ; 

Burndate_boreal_west = Burn_date_safe_array(isboreal_mask_emission & isUS_mask,:) ; 
Burndate_boreal_east = Burn_date_safe_array(isboreal_mask_emission & isAsia_mask,:) ; 

Burndate_tropical = Burn_date_safe_array(istropical_mask_emission,:) ; 

Burndate_tropical_west =  Burn_date_safe_array(istropical_mask_emission & isAfrica_mask,:) ; 
Burndate_tropical_east =  Burn_date_safe_array(istropical_mask_emission & isIndonesia_mask,:) ; 



% here split FWI and SM they needs different boreal and tropical masks
SM_tropical = mvr_orgcorrect(logical(istropical_mask_array),:) ; 
SM_boreal = mvr_orgcorrect(logical(isboreal_mask_array),:) ; 

FWI_tropical = FWI_all_peatlands50_array(logical(istropical_mask_array),:) ; 
FWI_boreal = FWI_all_peatlands50_array(logical(isboreal_mask_array),:) ; 

SM_boreal_west = mvr_orgcorrect(logical(isboreal_west_mask_array),:) ; 
SM_boreal_east = mvr_orgcorrect(logical(isboreal_east_mask_array),:) ; 

FWI_boreal_west = FWI_all_peatlands50_array(logical(isboreal_west_mask_array),:) ; 
FWI_boreal_east = FWI_all_peatlands50_array(logical(isboreal_east_mask_array),:) ; 
FWI_boreal = FWI_all_peatlands50_array(logical(isboreal_mask_array),:) ; 



SM_tropical_west = mvr_orgcorrect(logical(istropical_mask_array) & isAfrica_array,:) ; 
SM_tropical_east = mvr_orgcorrect(logical(istropical_mask_array) & isIndonesia_array,:) ; 

FWI_tropical_west = FWI_all_peatlands50_array(logical(istropical_mask_array) & isAfrica_array,:) ; 
FWI_tropical_east = FWI_all_peatlands50_array(logical(istropical_mask_array) & isIndonesia_array,:) ; 

% here split FWI and SM zscore

SM_zscore_tropical = SM_monthly_zscore(logical(istropical_mask_array),:) ; 
SM_zscore_boreal = SM_monthly_zscore(logical(isboreal_mask_array),:) ; 

FWI_zscore_tropical = FWI_monthly_zscore(logical(istropical_mask_array),:) ; 
FWI_zscore_boreal = FWI_monthly_zscore(logical(isboreal_mask_array),:) ; 

SM_zscore_boreal_west = SM_monthly_zscore(logical(isboreal_west_mask_array),:) ; 
SM_zscore_boreal_east = SM_monthly_zscore(logical(isboreal_east_mask_array),:) ; 

FWI_zscore_boreal_west = FWI_monthly_zscore(logical(isboreal_west_mask_array),:) ; 
FWI_zscore_boreal_east = FWI_monthly_zscore(logical(isboreal_east_mask_array),:) ; 


SM_zscore_tropical_west = SM_monthly_zscore(logical(istropical_mask_array) & isAfrica_array,:) ; 
SM_zscore_tropical_east = SM_monthly_zscore(logical(istropical_mask_array) & isIndonesia_array,:) ; 

FWI_zscore_tropical_west = FWI_monthly_zscore(logical(istropical_mask_array) & isAfrica_array,:) ; 
FWI_zscore_tropical_east = FWI_monthly_zscore(logical(istropical_mask_array) & isIndonesia_array,:) ; 




% datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')

% datetime_SMAP = datetime_SMAP_10y ; 
[yallFWI, mallFWI, dallFWI] = ymd(FWI_datetime_2015_2025) ; 


Burn_date_minmax_month = (min(Burn_date_safe_array):calmonths(1):max(Burn_date_safe_array))' ; 
[yvecm, mvecm, dvecm] = ymd(Burn_date_minmax_month) ; 


Emissions_boreal_west_m =  NaN(length(Burn_date_minmax_month),1) ;
Emissions_boreal_east_m =  NaN(length(Burn_date_minmax_month),1) ;
Emissions_tropical_m =  NaN(length(Burn_date_minmax_month),1) ;

Emissions_tropical_west_m =  NaN(length(Burn_date_minmax_month),1) ;
Emissions_tropical_east_m =  NaN(length(Burn_date_minmax_month),1) ;


BA_boreal_west_m = NaN(length(Burn_date_minmax_month),1) ;
BA_boreal_east_m = NaN(length(Burn_date_minmax_month),1) ;
BA_tropical_m = NaN(length(Burn_date_minmax_month),1) ;

BA_tropical_west_m = NaN(length(Burn_date_minmax_month),1) ;
BA_tropical_east_m = NaN(length(Burn_date_minmax_month),1) ;



[yvecburndate_boreal, mvecburndate_boreal, dvecburndate_boreal] = ymd(Burndate_boreal) ; 
[yvecburndate_boreal_west, mvecburndate_boreal_west, dvecburndate_boreal_west] = ymd(Burndate_boreal_west) ; 
[yvecburndate_boreal_east, mvecburndate_boreal_east, dvecburndate_boreal_east] = ymd(Burndate_boreal_east) ; 
[yvecburndate_tropical, mvecburndate_tropical, dvecburndate_tropical] = ymd(Burndate_tropical) ; 
[yvecburndate_tropical_west, mvecburndate_tropical_west, dvecburndate_tropical_west] = ymd(Burndate_tropical_west) ; 
[yvecburndate_tropical_east, mvecburndate_tropical_east, dvecburndate_tropical_east] = ymd(Burndate_tropical_east) ; 





for i = 1:length(Burn_date_minmax_month)

    dummy_date = Burn_date_minmax_month(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = find(y == yvecm & m == mvecm) ;

    % boreal west
    Emissions_boreal_west_m(finda,:) = sum(Emissions_boreal_west(m == mvecburndate_boreal_west & y == yvecburndate_boreal_west) ) ; 

    % boreal east
    Emissions_boreal_east_m(finda,:) = sum(Emissions_boreal_east(m == mvecburndate_boreal_east & y == yvecburndate_boreal_east) ) ;     

    % tropical
    Emissions_tropical_m(finda,:) = sum(Emissions_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) ) ;     

    Emissions_tropical_west_m(finda,:) = sum(Emissions_tropical_west(m == mvecburndate_tropical_west & y == yvecburndate_tropical_west) ) ; 
    Emissions_tropical_east_m(finda,:) = sum(Emissions_tropical_east(m == mvecburndate_tropical_east & y == yvecburndate_tropical_east) ) ;

    % here without sum so we know BA
    BA_boreal_m(finda,1:length(Emissions_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) )) = (Emissions_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) ) ; 
    BA_boreal_west_m(finda,1:length(Emissions_boreal_west(m == mvecburndate_boreal_west & y == yvecburndate_boreal_west) )) = (Emissions_boreal_west(m == mvecburndate_boreal_west & y == yvecburndate_boreal_west) ) ; 
    BA_boreal_east_m(finda,1:length(Emissions_boreal_east(m == mvecburndate_boreal_east & y == yvecburndate_boreal_east) )) = (Emissions_boreal_east(m == mvecburndate_boreal_east & y == yvecburndate_boreal_east) ) ;
    BA_tropical_m(finda,1:length(Emissions_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical)) ) = (Emissions_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) ) ;   
    BA_tropical_west_m(finda,1:length(Emissions_tropical_west(m == mvecburndate_tropical_west & y == yvecburndate_tropical_west) )) = (Emissions_tropical_west(m == mvecburndate_tropical_west & y == yvecburndate_tropical_west) ) ; 
    BA_tropical_east_m(finda,1:length(Emissions_tropical_east(m == mvecburndate_tropical_east & y == yvecburndate_tropical_east) )) = (Emissions_tropical_east(m == mvecburndate_tropical_east & y == yvecburndate_tropical_east) ) ;

    
    i
end


BA_boreal_west_m(BA_boreal_west_m == 0) = NaN ; 
BA_boreal_east_m(BA_boreal_east_m == 0) = NaN ; 
BA_tropical_m(BA_tropical_m == 0) = NaN ; 
BA_tropical_west_m(BA_tropical_west_m == 0) = NaN ; 
BA_tropical_east_m(BA_tropical_east_m == 0) = NaN ; 
BA_boreal_m(BA_boreal_m == 0) = NaN ; 



% get seasonalities for SM and FWI
study_years = 2015:2025 ; 
[yall, mall, dall] = ymd(datetime_SMAP_11y) ; 


SM_boreal_west = movmean(SM_boreal_west,120,2,'omitnan') ; 
SM_boreal_east = movmean(SM_boreal_east,120,2,'omitnan') ; 
SM_boreal = movmean(SM_boreal,120,2,'omitnan') ;

SM_tropical = movmean(SM_tropical,120,2,'omitnan') ; 
SM_tropical_west = movmean(SM_tropical_west,120,2,'omitnan') ; 
SM_tropical_east = movmean(SM_tropical_east,120,2,'omitnan') ; 


FWI_boreal_west = movmean(FWI_boreal_west,120,2,'omitnan') ; 
FWI_boreal_east = movmean(FWI_boreal_east,120,2,'omitnan') ; 
FWI_boreal = movmean(FWI_boreal,120,2,'omitnan') ; 

FWI_tropical = movmean(FWI_tropical,120,2,'omitnan') ; 
FWI_tropical_west = movmean(FWI_tropical_west,120,2,'omitnan') ; 
FWI_tropical_east = movmean(FWI_tropical_east,120,2,'omitnan') ; 


SM_zscore_boreal_west = movmean(SM_zscore_boreal_west,120,2,'omitnan') ; 
SM_zscore_boreal_east = movmean(SM_zscore_boreal_east,120,2,'omitnan') ; 
SM_zscore_tropical = movmean(SM_zscore_tropical,120,2,'omitnan') ; 
SM_zscore_tropical_west = movmean(SM_zscore_tropical_west,120,2,'omitnan') ; 
SM_zscore_tropical_east = movmean(SM_zscore_tropical_east,120,2,'omitnan') ; 


FWI_zscore_boreal_west = movmean(FWI_zscore_boreal_west,120,2,'omitnan') ; 
FWI_zscore_boreal_east = movmean(FWI_zscore_boreal_east,120,2,'omitnan') ; 
FWI_zscore_tropical = movmean(FWI_zscore_tropical,120,2,'omitnan') ; 
FWI_zscore_tropical_west = movmean(FWI_zscore_tropical_west,120,2,'omitnan') ; 
FWI_zscore_tropical_east = movmean(FWI_zscore_tropical_east,120,2,'omitnan') ; 





SM_boreal_west(SM_boreal_west == 0) = NaN ; 
SM_boreal_east(SM_boreal_east == 0) = NaN ; 
SM_tropical(SM_tropical == 0) = NaN ; 

FWI_boreal(FWI_boreal == 0) = NaN ; 
FWI_boreal_west(FWI_boreal_west == 0) = NaN ; 
FWI_boreal_east(FWI_boreal_east == 0) = NaN ; 
FWI_tropical(FWI_tropical == 0) = NaN ; 

SM_zscore_boreal_west(SM_zscore_boreal_west == 0) = NaN ; 
SM_zscore_boreal_east(SM_zscore_boreal_east == 0) = NaN ; 
SM_zscore_tropical(SM_zscore_tropical == 0) = NaN ; 
FWI_zscore_boreal_west(FWI_zscore_boreal_west == 0) = NaN ; 
FWI_zscore_boreal_east(FWI_zscore_boreal_east == 0) = NaN ; 
FWI_zscore_tropical(FWI_zscore_tropical == 0) = NaN ; 








for i = 1:11

    dummy_year = study_years(i) ; 
    SMAP_year_match = find(yall == dummy_year) ; 
    SMAP_dates_curyear = datetime_SMAP_11y(SMAP_year_match) ; 
    SMAP_dates_curyear_day = day(SMAP_dates_curyear,'dayofyear') ;  

    FWI_year_match = find(yallFWI == dummy_year) ; 
    FWI_dates_curyear = FWI_datetime_2015_2025(FWI_year_match) ; 
    FWI_dates_curyear_day = day(FWI_dates_curyear,'dayofyear') ;  


    SM_boreal_west_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_boreal_west(:,SMAP_year_match),1,'omitnan') ;
    SM_boreal_east_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_boreal_east(:,SMAP_year_match),1,'omitnan') ;    
    SM_boreal_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_boreal(:,SMAP_year_match),1,'omitnan') ;   
    SM_tropical_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_tropical(:,SMAP_year_match),1,'omitnan') ;
  
    SM_tropical_west_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_tropical_west(:,SMAP_year_match),1,'omitnan') ;
    SM_tropical_east_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_tropical_east(:,SMAP_year_match),1,'omitnan') ;

    FWI_boreal_west_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_boreal_west(:,FWI_year_match),1,'omitnan') ;
    FWI_boreal_east_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_boreal_east(:,FWI_year_match),1,'omitnan') ;
    FWI_boreal_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_boreal(:,FWI_year_match),1,'omitnan') ;

    FWI_tropical_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_tropical(:,FWI_year_match),1,'omitnan') ;
    
    FWI_tropical_west_annual_cycle(i,SMAP_dates_curyear_day) = mean(FWI_tropical_west(:,SMAP_year_match),1,'omitnan') ;
    FWI_tropical_east_annual_cycle(i,SMAP_dates_curyear_day) = mean(FWI_tropical_east(:,SMAP_year_match),1,'omitnan') ;




    % here zscores
    SM_zscore_boreal_west_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_zscore_boreal_west(:,SMAP_year_match),1,'omitnan') ;
    SM_zscore_boreal_east_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_zscore_boreal_east(:,SMAP_year_match),1,'omitnan') ;    
    SM_zscore_tropical_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_zscore_tropical(:,SMAP_year_match),1,'omitnan') ;
  
    SM_zscore_tropical_west_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_zscore_tropical_west(:,SMAP_year_match),1,'omitnan') ;
    SM_zscore_tropical_east_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_zscore_tropical_east(:,SMAP_year_match),1,'omitnan') ;

    FWI_zscore_boreal_west_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_zscore_boreal_west(:,FWI_year_match),1,'omitnan') ;
    FWI_zscore_boreal_east_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_zscore_boreal_east(:,FWI_year_match),1,'omitnan') ;
    FWI_zscore_tropical_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_zscore_tropical(:,FWI_year_match),1,'omitnan') ;
    
    FWI_zscore_tropical_west_annual_cycle(i,SMAP_dates_curyear_day) = mean(FWI_zscore_tropical_west(:,SMAP_year_match),1,'omitnan') ;
    FWI_zscore_tropical_east_annual_cycle(i,SMAP_dates_curyear_day) = mean(FWI_zscore_tropical_east(:,SMAP_year_match),1,'omitnan') ;


    % here now medians
    SM_boreal_west_annual_cycle_median(i,SMAP_dates_curyear_day) = median(SM_boreal_west(:,SMAP_year_match),1,'omitnan') ;
    SM_boreal_east_annual_cycle_median(i,SMAP_dates_curyear_day) = median(SM_boreal_east(:,SMAP_year_match),1,'omitnan') ;    
    SM_tropical_annual_cycle_median(i,SMAP_dates_curyear_day) = median(SM_tropical(:,SMAP_year_match),1,'omitnan') ;
  
    SM_tropical_west_annual_cycle_median(i,SMAP_dates_curyear_day) = median(SM_tropical_west(:,SMAP_year_match),1,'omitnan') ;
    SM_tropical_east_annual_cycle_median(i,SMAP_dates_curyear_day) = median(SM_tropical_east(:,SMAP_year_match),1,'omitnan') ;

    FWI_boreal_west_annual_cycle_median(i,FWI_dates_curyear_day) = median(FWI_boreal_west(:,FWI_year_match),1,'omitnan') ;
    FWI_boreal_east_annual_cycle_median(i,FWI_dates_curyear_day) = median(FWI_boreal_east(:,FWI_year_match),1,'omitnan') ;
    FWI_tropical_annual_cycle_median(i,FWI_dates_curyear_day) = median(FWI_tropical(:,FWI_year_match),1,'omitnan') ;
    
    FWI_tropical_west_annual_cycle_median(i,SMAP_dates_curyear_day) = median(FWI_tropical_west(:,SMAP_year_match),1,'omitnan') ;
    FWI_tropical_east_annual_cycle_median(i,SMAP_dates_curyear_day) = median(FWI_tropical_east(:,SMAP_year_match),1,'omitnan') ;

    % prctile 25
    SM_boreal_west_annual_cycle_prctile25(i,SMAP_dates_curyear_day) = prctile(SM_boreal_west(:,SMAP_year_match),25,1) ;
    SM_boreal_east_annual_cycle_prctile25(i,SMAP_dates_curyear_day) = prctile(SM_boreal_east(:,SMAP_year_match),25,1) ;    
    SM_tropical_annual_cycle_prctile25(i,SMAP_dates_curyear_day) = prctile(SM_tropical(:,SMAP_year_match),25,1) ;
 
    SM_tropical_west_annual_cycle_prctile25(i,SMAP_dates_curyear_day) = prctile(SM_tropical_west(:,SMAP_year_match),25,1) ;
    SM_tropical_east_annual_cycle_prctile25(i,SMAP_dates_curyear_day) = prctile(SM_tropical_east(:,SMAP_year_match),25,1) ;

    FWI_boreal_west_annual_cycle_prctile25(i,FWI_dates_curyear_day) = prctile(FWI_boreal_west(:,FWI_year_match),25,1) ;
    FWI_boreal_east_annual_cycle_prctile25(i,FWI_dates_curyear_day) = prctile(FWI_boreal_east(:,FWI_year_match),25,1) ;
    FWI_tropical_annual_cycle_prctile25(i,FWI_dates_curyear_day) = prctile(FWI_tropical(:,FWI_year_match),25,1) ;
    
    FWI_tropical_west_annual_cycle_prctile25(i,SMAP_dates_curyear_day) = prctile(FWI_tropical_west(:,SMAP_year_match),25,1) ;
    FWI_tropical_east_annual_cycle_prctile25(i,SMAP_dates_curyear_day) = prctile(FWI_tropical_east(:,SMAP_year_match),25,1) ;


    % prctile 75
    SM_boreal_west_annual_cycle_prctile75(i,SMAP_dates_curyear_day) = prctile(SM_boreal_west(:,SMAP_year_match),75,1) ;
    SM_boreal_east_annual_cycle_prctile75(i,SMAP_dates_curyear_day) = prctile(SM_boreal_east(:,SMAP_year_match),75,1) ;    
    SM_tropical_annual_cycle_prctile75(i,SMAP_dates_curyear_day) = prctile(SM_tropical(:,SMAP_year_match),75,1) ;
  
    SM_tropical_west_annual_cycle_prctile75(i,SMAP_dates_curyear_day) = prctile(SM_tropical_west(:,SMAP_year_match),75,1) ;
    SM_tropical_east_annual_cycle_prctile75(i,SMAP_dates_curyear_day) = prctile(SM_tropical_east(:,SMAP_year_match),75,1) ;

    FWI_boreal_west_annual_cycle_prctile75(i,FWI_dates_curyear_day) = prctile(FWI_boreal_west(:,FWI_year_match),75,1) ;
    FWI_boreal_east_annual_cycle_prctile75(i,FWI_dates_curyear_day) = prctile(FWI_boreal_east(:,FWI_year_match),75,1) ;
    FWI_tropical_annual_cycle_prctile75(i,FWI_dates_curyear_day) = prctile(FWI_tropical(:,FWI_year_match),75,1) ;
    
    FWI_tropical_west_annual_cycle_prctile75(i,SMAP_dates_curyear_day) = prctile(FWI_tropical_west(:,SMAP_year_match),75,1) ;
    FWI_tropical_east_annual_cycle_prctile75(i,SMAP_dates_curyear_day) = prctile(FWI_tropical_east(:,SMAP_year_match),75,1) ;



i
end


SM_boreal_west_annual_cycle(SM_boreal_west_annual_cycle == 0) = NaN ; 
SM_boreal_east_annual_cycle(SM_boreal_east_annual_cycle == 0) = NaN ; 
SM_boreal_annual_cycle(SM_boreal_annual_cycle == 0) = NaN ; 
SM_tropical_annual_cycle(SM_tropical_annual_cycle == 0) = NaN ; 
SM_tropical_west_annual_cycle(SM_tropical_west_annual_cycle == 0) = NaN ; 
SM_tropical_east_annual_cycle(SM_tropical_east_annual_cycle == 0) = NaN ; 

FWI_boreal_west_annual_cycle(FWI_boreal_west_annual_cycle == 0) = NaN ; 
FWI_boreal_east_annual_cycle(FWI_boreal_east_annual_cycle == 0) = NaN ; 
FWI_boreal_annual_cycle(FWI_boreal_annual_cycle == 0) = NaN ; 

FWI_tropical_annual_cycle(FWI_tropical_annual_cycle == 0) = NaN ; 
FWI_tropical_west_annual_cycle(FWI_tropical_west_annual_cycle == 0) = NaN ; 
FWI_tropical_east_annual_cycle(FWI_tropical_east_annual_cycle == 0) = NaN ; 

SM_zscore_boreal_west_annual_cycle(SM_zscore_boreal_west_annual_cycle == 0) = NaN ; 
SM_zscore_boreal_east_annual_cycle(SM_zscore_boreal_east_annual_cycle == 0) = NaN ; 
SM_zscore_tropical_annual_cycle(SM_zscore_tropical_annual_cycle == 0) = NaN ; 
SM_zscore_tropical_west_annual_cycle(SM_zscore_tropical_west_annual_cycle == 0) = NaN ; 
SM_zscore_tropical_east_annual_cycle(SM_zscore_tropical_east_annual_cycle == 0) = NaN ; 

FWI_zscore_boreal_west_annual_cycle(FWI_zscore_boreal_west_annual_cycle == 0) = NaN ; 
FWI_zscore_boreal_east_annual_cycle(FWI_zscore_boreal_east_annual_cycle == 0) = NaN ; 
FWI_zscore_tropical_annual_cycle(FWI_zscore_tropical_annual_cycle == 0) = NaN ; 
FWI_zscore_tropical_west_annual_cycle(FWI_zscore_tropical_west_annual_cycle == 0) = NaN ; 
FWI_zscore_tropical_east_annual_cycle(FWI_zscore_tropical_east_annual_cycle == 0) = NaN ; 


SM_boreal_west_annual_cycle_median(SM_boreal_west_annual_cycle_median == 0) = NaN ; 
SM_boreal_east_annual_cycle_median(SM_boreal_east_annual_cycle_median == 0) = NaN ; 
SM_tropical_west_annual_cycle_median(SM_tropical_west_annual_cycle_median == 0) = NaN ; 
SM_tropical_east_annual_cycle_median(SM_tropical_east_annual_cycle_median == 0) = NaN ; 

SM_boreal_west_annual_cycle_prctile25(SM_boreal_west_annual_cycle_prctile25 == 0) = NaN ; 
SM_boreal_east_annual_cycle_prctile25(SM_boreal_east_annual_cycle_prctile25 == 0) = NaN ; 
SM_tropical_west_annual_cycle_prctile25(SM_tropical_west_annual_cycle_prctile25 == 0) = NaN ; 
SM_tropical_east_annual_cycle_prctile25(SM_tropical_east_annual_cycle_prctile25 == 0) = NaN ; 

SM_boreal_west_annual_cycle_prctile75(SM_boreal_west_annual_cycle_prctile75 == 0) = NaN ; 
SM_boreal_east_annual_cycle_prctile75(SM_boreal_east_annual_cycle_prctile75 == 0) = NaN ; 
SM_tropical_west_annual_cycle_prctile75(SM_tropical_west_annual_cycle_prctile75 == 0) = NaN ; 
SM_tropical_east_annual_cycle_prctile75(SM_tropical_east_annual_cycle_prctile75 == 0) = NaN ; 





%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% start with figures of seasonal cycle
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



Burn_date_minmax_month = (min(Burn_date_safe_array):calmonths(1):max(Burn_date_safe_array))' ; 
BA_boreal_west_m_sum = sum(~isnan(BA_boreal_west_m),2) ; 
BA_boreal_east_m_sum = sum(~isnan(BA_boreal_east_m),2) ;
BA_tropical_m_sum = sum(~isnan(BA_tropical_m),2) ;
BA_tropical_west_m_sum = sum(~isnan(BA_tropical_west_m),2) ; 
BA_tropical_east_m_sum = sum(~isnan(BA_tropical_east_m),2) ;
BA_boreal_m_sum = sum(~isnan(BA_boreal_m),2) ; 




[yall mall dall] = ymd(Burn_date_minmax_month) ; 
plot_window_months = datetime('14-Jan-2024'):calmonths(1):datetime('14-Dec-2024')  ;
year_plotting = datetime('01-Jan-2024'):days(1):datetime('31-Dec-2024')    ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 

SM_boreal_west_annual_cycle(:,~window_boreal) = NaN  ;
SM_boreal_east_annual_cycle(:,~window_boreal) = NaN  ;



%
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% SM seasonal cycle
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
for i = 1:11
    plot(year_plotting,SM_boreal_west_annual_cycle(i,:),'-','Color',col_C,'LineWidth',1.5)
    hold on
end
plot(year_plotting,SM_boreal_west_annual_cycle(9,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_boreal_west_annual_cycle(10,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_boreal_west_annual_cycle(11,:),'-','Color',col_X,'LineWidth',1.5)

xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub1,[0.2 0.5])
title('North America')
ylabel('average SM [cm^{3}/cm^{3}]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','','','2023-2025','location','northwest')


%%%%%%%%%%%%%%%%%%%%%%%%% Sub 2 boreal BA bars %%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(4,1,2) ; 

BA_23_24_sum = BA_boreal_west_m_sum(yall == 2023) + BA_boreal_west_m_sum(yall == 2024) + vertcat(BA_boreal_west_m_sum(yall == 2025),[0 0]') ; 
BA_rest_sum = vertcat([0 0 0]',BA_boreal_west_m_sum(yall == 2015)) + BA_boreal_west_m_sum(yall == 2016) + BA_boreal_west_m_sum(yall == 2017) + BA_boreal_west_m_sum(yall == 2018) + ...
    BA_boreal_west_m_sum(yall == 2019) + BA_boreal_west_m_sum(yall == 2020) + BA_boreal_west_m_sum(yall == 2021) + BA_boreal_west_m_sum(yall == 2022) ; 

bar_stack = [(BA_23_24_sum ./ sum(BA_23_24_sum(:))), (BA_rest_sum ./ sum(BA_rest_sum(:)))] ; 

b1 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub2.XTick = sub1.XTick ; 
b1(1).FaceColor = col_X;  % bottom stack (blue)
b1(2).FaceColor = col_C;  % top stack (red)
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub2.YAxisLocation = 'right';
ylabel(sub2,'Proportion of BA [-]')

% Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  
 set(sub1,'Units','centimeters','Position',[5 14+4.5 30 4]);
 set(sub2,'Units','centimeters','Position',[5 14 30 4]);



%%%%%%%%%%%%%%%%%%%%%%%%% Sub 3 tropical SM %%%%%%%%%%%%%%%%%%%%%
sub3 = subplot(4,1,3) ; 
for i = 1:11
    plot(year_plotting,SM_boreal_east_annual_cycle(i,:),'-','Color',col_C,'LineWidth',1.5)
    hold on
end
plot(year_plotting,SM_boreal_east_annual_cycle(9,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_boreal_east_annual_cycle(10,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_boreal_east_annual_cycle(11,:),'-','Color',col_X,'LineWidth',1.5)
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub3,[0.2 0.5])
title('Eurasia')
ylabel('average SM [cm^{3}/cm^{3}]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','2023-2025','location','northwest')

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 4 tropical BA bars %%%%%%%%%%%%%%%%%%%%%
sub4 = subplot(4,1,4) ; 

BA_23_24_sum = BA_boreal_east_m_sum(yall == 2023) + BA_boreal_east_m_sum(yall == 2024) + vertcat(BA_boreal_east_m_sum(yall == 2025),[0 0]') ; 
BA_rest_sum = vertcat([0 0 0]',BA_boreal_east_m_sum(yall == 2015)) + BA_boreal_east_m_sum(yall == 2016) + BA_boreal_east_m_sum(yall == 2017) + BA_boreal_east_m_sum(yall == 2018) + ...
    BA_boreal_east_m_sum(yall == 2019) + BA_boreal_east_m_sum(yall == 2020) + BA_boreal_east_m_sum(yall == 2021) + BA_boreal_east_m_sum(yall == 2022) ; 

bar_stack = [(BA_23_24_sum ./ sum(BA_23_24_sum(:))), (BA_rest_sum ./ sum(BA_rest_sum(:)))] ; 

b4 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub4.XTick = sub1.XTick ; 
b4(1).FaceColor = col_X;  % bottom stack (blue)
b4(2).FaceColor = col_C;  % top stack (red)
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub4.YAxisLocation = 'right';
ylabel(sub4,'Proportion of BA [-]')


 set(sub3,'Units','centimeters','Position',[5 3+4.5 30 4]);
 set(sub4,'Units','centimeters','Position',[5 3 30 4]);


fontsize(Fig_Panel,14,'points')

set(sub1, 'Units', 'normalized')
set(sub2, 'Units', 'normalized')
set(sub3, 'Units', 'normalized')
set(sub4, 'Units', 'normalized')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.20, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.165, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox",[sub3.Position(1), sub3.Position(2)+0.2, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub4.Position(1), sub4.Position(2)+0.165, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 


exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_avrg_annual_and_BA_West_East.png', 'ContentType', 'image');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_avrg_annual_and_BA_West_East.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_avrg_annual_and_BA_West_East.svg', 'ContentType', 'vector');

close







%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% SM seasonal cycle boreal and tropical
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

SM_boreal_annual_cycle(:,~window_boreal) = NaN  ;



Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
for i = 1:11
    plot(year_plotting,SM_boreal_annual_cycle(i,:),'-','Color',col_C,'LineWidth',1.5)
    hold on
end
plot(year_plotting,SM_boreal_annual_cycle(9,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_boreal_annual_cycle(10,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_boreal_annual_cycle(11,:),'-','Color',col_X,'LineWidth',1.5)

xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub1,[0.2 0.5])
title('northern')
ylabel('average SM [cm^{3}/cm^{3}]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','','','2023-2025','location','northeast')


%%%%%%%%%%%%%%%%%%%%%%%%% Sub 2 boreal BA bars %%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(4,1,2) ; 

BA_23_24_sum = BA_boreal_m_sum(yall == 2023) + BA_boreal_m_sum(yall == 2024) + vertcat(BA_boreal_m_sum(yall == 2025),[0 0]') ; 
BA_rest_sum = vertcat([0 0 0]',BA_boreal_m_sum(yall == 2015)) + BA_boreal_m_sum(yall == 2016) + BA_boreal_m_sum(yall == 2017) + BA_boreal_m_sum(yall == 2018) + ...
    BA_boreal_m_sum(yall == 2019) + BA_boreal_m_sum(yall == 2020) + BA_boreal_m_sum(yall == 2021) + BA_boreal_m_sum(yall == 2022) ; 

bar_stack = [(BA_23_24_sum ./ sum(BA_23_24_sum(:))), (BA_rest_sum ./ sum(BA_rest_sum(:)))] ; 

b1 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub2.XTick = sub1.XTick ; 
b1(1).FaceColor = col_X;  % bottom stack (blue)
b1(2).FaceColor = col_C;  % top stack (red)
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub2.YAxisLocation = 'right';
ylabel(sub2,'Proportion of BA [-]')

% Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  
 set(sub1,'Units','centimeters','Position',[5 14+4.5 30 4]);
 set(sub2,'Units','centimeters','Position',[5 14 30 4]);



%%%%%%%%%%%%%%%%%%%%%%%%% Sub 3 tropical SM %%%%%%%%%%%%%%%%%%%%%
sub3 = subplot(4,1,3) ; 
for i = 1:11
    plot(year_plotting,SM_tropical_annual_cycle(i,:),'-','Color',col_C,'LineWidth',1.5)
    hold on
end
plot(year_plotting,SM_tropical_annual_cycle(9,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_tropical_annual_cycle(10,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,SM_tropical_annual_cycle(11,:),'-','Color',col_X,'LineWidth',1.5)
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub3,[0.1 0.35])
title('tropical')
ylabel('average SM [cm^{3}/cm^{3}]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','2023-2025','location','northeast')

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 4 tropical BA bars %%%%%%%%%%%%%%%%%%%%%
sub4 = subplot(4,1,4) ; 

BA_23_24_sum = BA_tropical_m_sum(yall == 2023) + BA_tropical_m_sum(yall == 2024) + vertcat(BA_tropical_m_sum(yall == 2025),[0 0]') ; 
BA_rest_sum = vertcat([0 0 0]',BA_tropical_m_sum(yall == 2015)) + BA_tropical_m_sum(yall == 2016) + BA_tropical_m_sum(yall == 2017) + BA_tropical_m_sum(yall == 2018) + ...
    BA_tropical_m_sum(yall == 2019) + BA_tropical_m_sum(yall == 2020) + BA_tropical_m_sum(yall == 2021) + BA_tropical_m_sum(yall == 2022) ; 

bar_stack = [(BA_23_24_sum ./ sum(BA_23_24_sum(:))), (BA_rest_sum ./ sum(BA_rest_sum(:)))] ; 

b4 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub4.XTick = sub1.XTick ; 
b4(1).FaceColor = col_X;  % bottom stack (blue)
b4(2).FaceColor = col_C;  % top stack (red)
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub4.YAxisLocation = 'right';
ylabel(sub4,'Proportion of BA [-]')


 set(sub3,'Units','centimeters','Position',[5 3+4.5 30 4]);
 set(sub4,'Units','centimeters','Position',[5 3 30 4]);


fontsize(Fig_Panel,14,'points')

set(sub1, 'Units', 'normalized')
set(sub2, 'Units', 'normalized')
set(sub3, 'Units', 'normalized')
set(sub4, 'Units', 'normalized')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.20, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.165, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox",[sub3.Position(1), sub3.Position(2)+0.2, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub4.Position(1), sub4.Position(2)+0.165, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_avrg_annual_and_BA_boreal_tropical.png', 'ContentType', 'image');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_avrg_annual_and_BA_boreal_tropical.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_avrg_annual_and_BA_boreal_tropical.svg', 'ContentType', 'vector');

close




%%


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% FWI seasonal cycle boreal and tropical
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

FWI_boreal_annual_cycle(:,~window_boreal) = NaN  ;


Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
for i = 1:11
    plot(year_plotting,FWI_boreal_annual_cycle(i,:),'-','Color',col_C,'LineWidth',1.5)
    hold on
end
plot(year_plotting,FWI_boreal_annual_cycle(9,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,FWI_boreal_annual_cycle(10,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,FWI_boreal_annual_cycle(11,:),'-','Color',col_X,'LineWidth',1.5)

xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub1,[0 10])
title('northern')
ylabel('average FWI [-]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','','','2023-2025','location','northwest')


%%%%%%%%%%%%%%%%%%%%%%%%% Sub 2 boreal BA bars %%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(4,1,2) ; 

BA_23_24_sum = BA_boreal_m_sum(yall == 2023) + BA_boreal_m_sum(yall == 2024) + vertcat(BA_boreal_m_sum(yall == 2025),[0 0]') ; 
BA_rest_sum = vertcat([0 0 0]',BA_boreal_m_sum(yall == 2015)) + BA_boreal_m_sum(yall == 2016) + BA_boreal_m_sum(yall == 2017) + BA_boreal_m_sum(yall == 2018) + ...
    BA_boreal_m_sum(yall == 2019) + BA_boreal_m_sum(yall == 2020) + BA_boreal_m_sum(yall == 2021) + BA_boreal_m_sum(yall == 2022) ; 

bar_stack = [(BA_23_24_sum ./ sum(BA_23_24_sum(:))), (BA_rest_sum ./ sum(BA_rest_sum(:)))] ; 

b1 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub2.XTick = sub1.XTick ; 
b1(1).FaceColor = col_X;  % bottom stack (blue)
b1(2).FaceColor = col_C;  % top stack (red)
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub2.YAxisLocation = 'right';
ylabel(sub2,'Proportion of BA [-]')

% Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  
 set(sub1,'Units','centimeters','Position',[5 14+4.5 30 4]);
 set(sub2,'Units','centimeters','Position',[5 14 30 4]);



%%%%%%%%%%%%%%%%%%%%%%%%% Sub 3 tropical SM %%%%%%%%%%%%%%%%%%%%%
sub3 = subplot(4,1,3) ; 
for i = 1:11
    plot(year_plotting,FWI_tropical_annual_cycle(i,:),'-','Color',col_C,'LineWidth',1.5)
    hold on
end
plot(year_plotting,FWI_tropical_annual_cycle(9,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,FWI_tropical_annual_cycle(10,:),'-','Color',col_X,'LineWidth',1.5)
plot(year_plotting,FWI_tropical_annual_cycle(11,:),'-','Color',col_X,'LineWidth',1.5)
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub3,[0 10])
title('tropical')
ylabel('average FWI [-]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','2023-2025','location','northwest')

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 4 tropical BA bars %%%%%%%%%%%%%%%%%%%%%
sub4 = subplot(4,1,4) ; 

BA_23_24_sum = BA_tropical_m_sum(yall == 2023) + BA_tropical_m_sum(yall == 2024) + vertcat(BA_tropical_m_sum(yall == 2025),[0 0]') ; 
BA_rest_sum = vertcat([0 0 0]',BA_tropical_m_sum(yall == 2015)) + BA_tropical_m_sum(yall == 2016) + BA_tropical_m_sum(yall == 2017) + BA_tropical_m_sum(yall == 2018) + ...
    BA_tropical_m_sum(yall == 2019) + BA_tropical_m_sum(yall == 2020) + BA_tropical_m_sum(yall == 2021) + BA_tropical_m_sum(yall == 2022) ; 

bar_stack = [(BA_23_24_sum ./ sum(BA_23_24_sum(:))), (BA_rest_sum ./ sum(BA_rest_sum(:)))] ; 

b4 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub4.XTick = sub1.XTick ; 
b4(1).FaceColor = col_X;  % bottom stack (blue)
b4(2).FaceColor = col_C;  % top stack (red)
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub4.YAxisLocation = 'right';
ylabel(sub4,'Proportion of BA [-]')


 set(sub3,'Units','centimeters','Position',[5 3+4.5 30 4]);
 set(sub4,'Units','centimeters','Position',[5 3 30 4]);

fontsize(Fig_Panel,14,'points')



set(sub1, 'Units', 'normalized')
set(sub2, 'Units', 'normalized')
set(sub3, 'Units', 'normalized')
set(sub4, 'Units', 'normalized')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.20, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.165, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox",[sub3.Position(1), sub3.Position(2)+0.2, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub4.Position(1), sub4.Position(2)+0.165, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\FWI_avrg_annual_and_BA_boreal_tropical.png', 'ContentType', 'image');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\FWI_avrg_annual_and_BA_boreal_tropical.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\FWI_avrg_annual_and_BA_boreal_tropical.svg', 'ContentType', 'vector');

close







%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 3 Panel SM seasonality, FWI seasonality, and burned area
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

bam_color(end-30,:),
bam_color(30,:),




Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub1 SM boreal %%%%%%%%%%%%%%%%%%%%%
SM_boreal_annual_cycle(:,~window_boreal) = NaN  ;

sub1 = subplot(3,1,1) ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
for i = 1:11
    plot(year_plotting,SM_boreal_annual_cycle(i,:),'-','Color',bam_color(end-30,:),'LineWidth',1.5)
    hold on
end
plot(sub1,year_plotting,SM_boreal_annual_cycle(9,:),'-','Color',bam_color(30,:),'LineWidth',1.5)
plot(sub1,year_plotting,SM_boreal_annual_cycle(10,:),'-','Color',bam_color(30,:),'LineWidth',1.5)
plot(sub1,year_plotting,SM_boreal_annual_cycle(11,:),'-','Color',bam_color(30,:),'LineWidth',1.5)

xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub1,[0.25 0.5])
% title('boreal')
ylabel('average SM [cm^{3}/cm^{3}]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','','','2023-2025','location','northwest')

% annotate 2023-2025 years


%%%%%%%%%%%%%%%%%%%%%%%%% Sub2 FWI boreal %%%%%%%%%%%%%%%%%%%%%
FWI_boreal_annual_cycle(:,~window_boreal) = NaN  ;


sub2 = subplot(3,1,2) ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
for i = 1:11
    plot(year_plotting,FWI_boreal_annual_cycle(i,:),'-','Color',bam_color(end-30,:),'LineWidth',1.5)
    hold on
end
plot(sub2,year_plotting,FWI_boreal_annual_cycle(9,:),'-','Color',bam_color(30,:),'LineWidth',1.5)
plot(sub2,year_plotting,FWI_boreal_annual_cycle(10,:),'-','Color',bam_color(30,:),'LineWidth',1.5)
plot(sub2,year_plotting,FWI_boreal_annual_cycle(11,:),'-','Color',bam_color(30,:),'LineWidth',1.5)

xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub2,[0 10])
% title('boreal')
ylabel('average FWI [-]')
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
legend('2015-2022','','','','','','','','','','','','','2023-2025','location','northwest')

% annotate 2023-2025 years



%%%%%%%%%%%%%%%%%%%%%%%%% Sub3 boreal BA %%%%%%%%%%%%%%%%%%%%%

sub3 = subplot(3,1,3) ; 

BA_23_24_sum = BA_boreal_m_sum(yall == 2023) + BA_boreal_m_sum(yall == 2024) + vertcat(BA_boreal_m_sum(yall == 2025),[0 0]') ; 
BA_rest_sum = vertcat([0 0 0]',BA_boreal_m_sum(yall == 2015)) + BA_boreal_m_sum(yall == 2016) + BA_boreal_m_sum(yall == 2017) + BA_boreal_m_sum(yall == 2018) + ...
    BA_boreal_m_sum(yall == 2019) + BA_boreal_m_sum(yall == 2020) + BA_boreal_m_sum(yall == 2021) + BA_boreal_m_sum(yall == 2022) ; 

bar_stack = [(BA_23_24_sum ./ sum(BA_23_24_sum(:))), (BA_rest_sum ./ sum(BA_rest_sum(:)))] ; 

b1 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub3.XTick = sub1.XTick ; 
b1(1).FaceColor = bam_color(30,:);  % bottom stack (blue)
b1(2).FaceColor = bam_color(end-30,:);  % top stack (red)
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub3.YAxisLocation = 'right';
ylabel(sub3,'Proportion of BA [-]')




fontsize(Fig_Panel,14,'points')

exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_seasonality_boreal_02.png', 'ContentType', 'image');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_seasonality_boreal_02.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_seasonality_boreal_02.svg', 'ContentType', 'vector');

close







%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Seasonal trajectories plot version 2 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub1 SM boreal %%%%%%%%%%%%%%%%%%%%%
SM_boreal_annual_cycle(:,~window_boreal) = NaN  ;

sub1 = subplot(3,1,1) ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
for i = 1:11
    plot(year_plotting,SM_boreal_annual_cycle(i,:),'-','Color',bam_color(end-30,:),'LineWidth',1.5)
    hold on
end
plot(sub1,year_plotting,SM_boreal_annual_cycle(9,:),'-','Color',bam_color(10,:),'LineWidth',1.5)
plot(sub1,year_plotting,SM_boreal_annual_cycle(10,:),'-','Color',bam_color(40,:),'LineWidth',1.5)
plot(sub1,year_plotting,SM_boreal_annual_cycle(11,:),'-','Color',bam_color(70,:),'LineWidth',1.5)

xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub1,[0.25 0.5])
% title('boreal')
ylabel('average SM [cm^{3}/cm^{3}]')
xticklabels('')
legend('2015-2022','','','','','','','','','','','2023','2024','2025','location','northwest')

% annotate 2023-2025 years


%%%%%%%%%%%%%%%%%%%%%%%%% Sub2 FWI boreal %%%%%%%%%%%%%%%%%%%%%
FWI_boreal_annual_cycle(:,~window_boreal) = NaN  ;


sub2 = subplot(3,1,2) ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
for i = 1:11
    plot(year_plotting,FWI_boreal_annual_cycle(i,:),'-','Color',bam_color(end-30,:),'LineWidth',1.5)
    hold on
end
plot(sub2,year_plotting,FWI_boreal_annual_cycle(9,:),'-','Color',bam_color(10,:),'LineWidth',1.5)
plot(sub2,year_plotting,FWI_boreal_annual_cycle(10,:),'-','Color',bam_color(40,:),'LineWidth',1.5)
plot(sub2,year_plotting,FWI_boreal_annual_cycle(11,:),'-','Color',bam_color(70,:),'LineWidth',1.5)

xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
ylim(sub2,[0 10])
% title('boreal')
ylabel('average FWI [-]')
xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
legend('2015-2022','','','','','','','','','','','2023','2024','2025','location','northwest')

% annotate 2023-2025 years



%%%%%%%%%%%%%%%%%%%%%%%%% Sub3 boreal BA %%%%%%%%%%%%%%%%%%%%%

sub3 = subplot(3,1,3) ; 

BA_23_24_sum = BA_boreal_m_sum(yall == 2023) + BA_boreal_m_sum(yall == 2024) + vertcat(BA_boreal_m_sum(yall == 2025),[0 0]') ; 

BA_rest_sum = vertcat([0 0 0]',BA_boreal_m_sum(yall == 2015)) + BA_boreal_m_sum(yall == 2016) + BA_boreal_m_sum(yall == 2017) + BA_boreal_m_sum(yall == 2018) + ...
    BA_boreal_m_sum(yall == 2019) + BA_boreal_m_sum(yall == 2020) + BA_boreal_m_sum(yall == 2021) + BA_boreal_m_sum(yall == 2022) ; 


BA_23_sum = BA_boreal_m_sum(yall == 2023)  ; 
BA_24_sum = BA_boreal_m_sum(yall == 2024)  ; 
BA_25_sum = vertcat(BA_boreal_m_sum(yall == 2025),[0 0]')  ; 


bar_stack = [(BA_23_sum ./ sum(BA_23_sum(:))), (BA_24_sum ./ sum(BA_24_sum(:))), (BA_25_sum ./ sum(BA_25_sum(:))) ...
    (BA_rest_sum ./ sum(BA_rest_sum(:))), ] ; 



b1 = bar(plot_window_months,bar_stack,'grouped') ; 
ylim([0 0.8])
% xticks()
xlim([datetime('01-Jan-2024') datetime('31-Dec-2024')])
sub3.XTick = sub1.XTick ; 
b1(1).FaceColor = bam_color(10,:);  % bottom stack (blue)
b1(2).FaceColor = bam_color(40,:);  % bottom stack (blue)
b1(3).FaceColor = bam_color(70,:);  % bottom stack (blue)
b1(4).FaceColor = bam_color(end-30,:);  % top stack (red)

legend('2023','2024','2025','2015-2022')

xticklabels({'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'});   % new labels
sub3.YAxisLocation = 'right';
ylabel(sub3,'Proportion of BA [-]')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2) + 0.25, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)  + 0.25, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)  + 0.25, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 


fontsize(Fig_Panel,16,'points')

exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_seasonality_boreal_03.png', 'ContentType', 'image');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_seasonality_boreal_03.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_and_FWI_seasonality_boreal_03.svg', 'ContentType', 'vector');

close








%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% calculations for numbers used in publication
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


Baseline_emissions_ratio_boreal_total = Emissions_sum_Hug_Mg_omginput_boreal_y ./  (Emissions_sum_Hug_Mg_omginput_boreal_y + Emissions_sum_Hug_Mg_omginput_tropical_y) ; 
Baseline_emissions_ratio_boreal_total(1:8)
Baseline_emissions_ratio_boreal_total(9:11)


Emissions_Tgram_boreal = Emissions_sum_Hug_Mg_omginput_boreal_y ./ 10^6 ; 
Emissions_Tgram_tropical = Emissions_sum_Hug_Mg_omginput_tropical_y ./ 10^6 ; 
Emissions_Tgram_total = Emissions_Tgram_boreal + Emissions_Tgram_tropical ; 
mean(Emissions_Tgram_boreal(9:11)) / mean(Emissions_Tgram_boreal(1:8))


Emissions_sum_Mg_omginput_boreal_y_BA(Emissions_sum_Mg_omginput_boreal_y_BA == 0) = NaN ; 
Emissions_sum_Mg_omginput_tropical_y_BA(Emissions_sum_Mg_omginput_tropical_y_BA == 0) = NaN ; 

BA_boreal_y = sum(~isnan(Emissions_sum_Mg_omginput_boreal_y_BA),2,'omitnan') .* 25 ; 
BA_tropical_y = sum(~isnan(Emissions_sum_Mg_omginput_tropical_y_BA),2,'omitnan') .* 25 ; 
b2 = bar(Burn_date_minmax_year,[BA_boreal_y BA_tropical_y]  ,'stacked') ; 
BA_boreal_y ./ BA_tropical_y
BA_boreal_y ./ (BA_boreal_y+BA_tropical_y) 

mean(BA_boreal_y(9:11)) / mean(BA_boreal_y(1:8))


% coef of variation products
 
l1 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_omginput_boreal_y ./ 1000 ,'-o','Color',col_C,'LineWidth',2) ; 
l2 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_omginput_boreal_y ./ 1000 ,'-o','Color',col_L,'LineWidth',2) ; 
l3 = plot(Burn_date_minmax_year_02,Emissions_sum_Hug_Mg_Era1_boreal_y ./ 1000 ,'-o','Color',col_K,'LineWidth',2) ; 
l4 = plot(Burn_date_minmax_year_02,Emissions_sum_Mg_Era1_boreal_y ./ 1000 ,'-o','Color',col_T,'LineWidth',2) ; 
l5 = plot(Burn_date_minmax_year_02(1:end-3),Emissions_Mg_GFED_sum_y_boreal(1:end-2) ./ 1000 ,'-o','Color',col_B,'LineWidth',2) ; 

All_products_emissions = [Emissions_sum_Hug_Mg_omginput_boreal_y ./ 1000, Emissions_sum_Mg_omginput_boreal_y ./ 1000,...
   Emissions_sum_Hug_Mg_Era1_boreal_y ./ 1000, Emissions_sum_Mg_Era1_boreal_y ./ 1000,...
   vertcat(Emissions_Mg_GFED_sum_y_boreal,0) ./ 1000] ; 

coef_of_var_products = std(All_products_emissions,1,2) ./ mean(All_products_emissions,2) ; 
mean(coef_of_var_products) 



% anomalies averages of maps 


mean(SM_monthly_zscore_23_25_map(EASE_2_0_lat_9km > 40 ),'omitnan')
std(SM_monthly_zscore_23_25_map(EASE_2_0_lat_9km > 40 ),1,'omitnan')

mean(SM_monthly_zscore_15_22_map(EASE_2_0_lat_9km > 40 ),'omitnan')
std(SM_monthly_zscore_15_22_map(EASE_2_0_lat_9km > 40 ),1,'omitnan')

mean(SM_monthly_zscore_23_25_map(EASE_2_0_lat_9km < 40  & EASE_2_0_lat_9km > -20),'omitnan')





%% Do INversions figure for 20% and 50%
cd('F:\projects\peat_fire_emissions\data_peatML_10percent\inversions')

annual_flux_by_region_peat20 = readtable('annual_flux_by_region_peat20.csv') ; 
annual_flux_by_region_peat50 = readtable('annual_flux_by_region_peat50.csv') ; 



Flux_20 = annual_flux_by_region_peat20.flux_post_TgC ; 
Flux_50 = annual_flux_by_region_peat50.flux_post_TgC ; 

year20 = annual_flux_by_region_peat20.year ; 
year50 = annual_flux_by_region_peat50.year ; 

region20 = annual_flux_by_region_peat20.region ; 
region50 = annual_flux_by_region_peat50.region ; 
region20 = string(region20) ; 
region50 = string(region50) ; 



% fitlm(stacked_data_BA(:,2),     Flux_50(region50 == 'Northern') )

% fitlm(stacked_data_BA(:,2),     Flux_20(region20 == 'Northern') )




stacked_data_20 = [Flux_20(region20 == 'Northern') ,    Flux_20(region20 == 'Tropical') ] ; 
stacked_data_50 = [Flux_50(region50 == 'Northern') ,    Flux_50(region50 == 'Tropical') ] ; 

testflux50 = Flux_50(region50 == 'Northern') ; 
mean(testflux50(1:8)) ; std(testflux50(1:8))


Fig_Panel = figure('units','centimeters','position',[5 2 30 20])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(2,1,1) ; 

b1 = bar(Burn_date_minmax_year,stacked_data_50 ,'stacked') ; 
hold on
b1(1).FaceColor = col_C;  % bottom stack (blue)
b1(2).FaceColor = col_X;  % top stack (red)
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
 ylim([-200 400])
xtickangle( sub1 , 35 )
legend('Northern','Tropics','location','northeast')
ylabel('Peatland carbon flux [TgC]')
title('50% peat cover')

%%%%%%%%%%%%%%%%%%% Sub 2 BA boreal tropical diff   %%%%%%%%%%%%%%%%%%%
% Panel 1 Burned area
sub2 = subplot(2,1,2) ; 

b2 = bar(Burn_date_minmax_year,stacked_data_20  ,'stacked') ; 
hold on
b2(1).FaceColor = col_C;  % bottom stack (blue)
b2(2).FaceColor = col_X;  % top stack (red)
ylim([0 14])
xticklabels(num2str(ymd(Burn_date_minmax_year)))
xtickangle( sub2 , 35 )
legend('Northern','Tropics','location','northeast')
ylabel('Peatland carbon flux [TgC]')
title('20% peat cover')
ylim([-200 400])

fontsize(Fig_Panel,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.385, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.385, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 

exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Inversions_Sub_Panel_20_50_01.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Inversions_Sub_Panel_20_50_01.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Inversions_Sub_Panel_20_50_01.png', 'ContentType', 'image');

close















