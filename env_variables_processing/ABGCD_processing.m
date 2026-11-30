%% MJB 26-May-2025 process aboveground carbon from ESA CCI 1000m resolution, 2015-2021
% not available post 2021 but shouldn't matter.
clear

cd('F:\ABGCD\ESA_CCI\1000m')



AGB_testinfo = ncinfo('ESACCI-BIOMASS-L4-AGB-MERGED-1000m-fv6.0.nc') ; 






%% load AGB first, maybe use change layers later to specify and locate changes from fire and double check them
cd('F:\ABGCD\ESA_CCI\1000m')

lon_ESA_CCI_AGB = ncread('ESACCI-BIOMASS-L4-AGB-MERGED-1000m-fv6.0.nc','lon') ; 
lat_ESA_CCI_AGB = ncread('ESACCI-BIOMASS-L4-AGB-MERGED-1000m-fv6.0.nc','lat') ; 

AGB_ESA_CCI_times = ncread('ESACCI-BIOMASS-L4-AGB-MERGED-1000m-fv6.0.nc','time') ; 
AGB_ESA_CCI_times = datetime('01-Jan-1990') + days(AGB_ESA_CCI_times) ; 


  % 10×1 datetime array
  % 
  %1  01-Jan-2007
  %2  01-Jan-2010
  %3  01-Jan-2015
  %4  01-Jan-2016
  %5  01-Jan-2017
  %6  01-Jan-2018
  %7  01-Jan-2019
  %8  01-Jan-2020
  %9  01-Jan-2021
  %10  01-Jan-2022



AGB_ESA_CCI_100m_2022 = ncread('ESACCI-BIOMASS-L4-AGB-MERGED-1000m-fv6.0.nc','agb',[1 1 10],[Inf Inf 1]) ; 
AGB_ESA_CCI_100m_2022 = AGB_ESA_CCI_100m_2022' ; 
AGB_ESA_CCI_100m_2022(AGB_ESA_CCI_100m_2022 <= 0 | AGB_ESA_CCI_100m_2022 > 10000) = NaN ; 



save('F:\ABGCD\ESA_CCI\processed\lon_ESA_CCI_AGB','lon_ESA_CCI_AGB','-v7.3')   ;
save('F:\ABGCD\ESA_CCI\processed\lat_ESA_CCI_AGB','lat_ESA_CCI_AGB','-v7.3')   ;
save('F:\ABGCD\ESA_CCI\processed\AGB_ESA_CCI_times','AGB_ESA_CCI_times','-v7.3')   ;



% just save in lat and lon, later loop to find the associated MODIS 500 m
% burn pixel and SMAP EASE pixel match etc. 

save('F:\ABGCD\ESA_CCI\processed\AGB_ESA_CCI_100m_2022','AGB_ESA_CCI_100m_2022','-v7.3')   ;
clear AGB_ESA_CCI_100m_2022





%% now match with fire on peatland pixels
clear

cd('F:\MODIS\MCD_peat\processed')

load('Burn_date_safe_array.mat')
load('F:\ABGCD\ESA_CCI\processed\lon_ESA_CCI_AGB')     ;
load('F:\ABGCD\ESA_CCI\processed\lat_ESA_CCI_AGB')     ;
load('F:\ABGCD\ESA_CCI\processed\AGB_ESA_CCI_times')   ;

load('F:\MODIS\MCD_peat\processed\MOD_lat_safe_array_25')   ;
load('F:\MODIS\MCD_peat\processed\MOD_lon_safe_array_25')   ;



cd('F:\ABGCD\ESA_CCI\processed')
list_AGB_files = string(ls('*AGB_ESA_CCI_100m*')) ;
load('AGB_ESA_CCI_times.mat')
AGB_ESA_CCI_times(1:2) = [] ; 


MOD_burn_AGB_before_fire_array = NaN(size(Burn_date_safe_array,1),1) ; 
MOD_burn_AGB_Spawn_before_fire_array = NaN(size(Burn_date_safe_array,1),1) ; 
MOD_burn_BGB_Spawn_before_fire_array = NaN(size(Burn_date_safe_array,1),1) ; 
j_search_for_fill = NaN(265225,1) ; 

AGB_Spawn = matfile('F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed\AGB_Spawn.mat') ; 
BGB_Spawn = matfile('F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed\BGB_Spawn.mat') ; 

for i = 1:length(Burn_date_safe_array)

    dummy_date = Burn_date_safe_array(i,:) ; 
    dummy_lat_MOD = MOD_lat_safe_array(i,:) ; 
    dummy_lon_MOD = MOD_lon_safe_array(i,:) ; 

    [M, lat_index_AGB] = min(abs(dummy_lat_MOD - lat_ESA_CCI_AGB)) ; 
    [M, lon_index_AGB] = min(abs(dummy_lon_MOD - lon_ESA_CCI_AGB)) ; 
    dummy_year = ymd(dummy_date) ;
    % use closest year? Or closest pre fire year 
    [M,year_index] = min(abs(dummy_year - ymd(AGB_ESA_CCI_times))) ; 

    AGB_correct_year = matfile(list_AGB_files(year_index)) ; 
    AGB_varnames = fieldnames(AGB_correct_year);
    % AGB is in Mg/ha
    MOD_AGB_value = AGB_correct_year.(AGB_varnames{2})(lat_index_AGB,lon_index_AGB) ; 



    if isnan(MOD_AGB_value)

           for j = 1:3000
             AGB_buffer = AGB_correct_year.(AGB_varnames{2})(lat_index_AGB-j:lat_index_AGB+j,lon_index_AGB-j:lon_index_AGB+j) ;
             if sum(~isnan(AGB_buffer(:))) >= 100
                 AGB_buffer = fillmissing2(AGB_buffer,'linear') ;

                AGB_val = AGB_buffer(j+1,j+1)  ; 
                j_search_for_fill(i,:) = j ; 
                MOD_AGB_value = AGB_val ; 

                break
             end

           end
 
    end

    MOD_burn_AGB_before_fire_array(i,:) = MOD_AGB_value ;
    MOD_burn_AGB_Spawn_before_fire_array(i,:) = AGB_Spawn.AGB_Spawn(lat_index_AGB,lon_index_AGB) ;
    MOD_burn_BGB_Spawn_before_fire_array(i,:) = BGB_Spawn.BGB_Spawn(lat_index_AGB,lon_index_AGB) ;

 i
end


 

sum(isnan(MOD_burn_AGB_before_fire_array))


histogram(MOD_burn_AGB_before_fire_array,100)
hold on
histogram(MOD_burn_AGB_Spawn_before_fire_array,100)


save('F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_before_fire_array','MOD_burn_AGB_before_fire_array','-v7.3')
save('F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_Spawn_before_fire_array','MOD_burn_AGB_Spawn_before_fire_array','-v7.3')
save('F:\ABGCD\ESA_CCI\processed\MOD_burn_BGB_Spawn_before_fire_array','MOD_burn_BGB_Spawn_before_fire_array','-v7.3')



%% process Spawn the same way and also use for underground BM


cd('F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\data')

lon_ESA_CCI_AGB = repmat(lon_ESA_CCI_AGB',[18000,1]) ; 
lat_ESA_CCI_AGB = repmat(lat_ESA_CCI_AGB,[1,36000]) ; 

[BGB_Spawn,Spawn_Ref] = readgeoraster('belowground_biomass_carbon_2010.tif') ; 
[BGB_Spawn,Spawn_RefB] = georesize(BGB_Spawn,Spawn_Ref,0.3) ; 
BGB_Spawn = single(BGB_Spawn) ; 

[Geogrid_Spawn_lat, Geogrid_Spawn_lon] = geographicGrid(Spawn_RefB) ; 

BGB_Spawn = interp2( Geogrid_Spawn_lon, Geogrid_Spawn_lat, BGB_Spawn,lon_ESA_CCI_AGB, lat_ESA_CCI_AGB,"linear") ;



save('F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed\BGB_Spawn','BGB_Spawn','-v7.3')



BGB_Spawn(BGB_Spawn == 0) = NaN ; 


%% some explanatory plots
clear 

cd('F:\ABGCD\Spawn_2010\Global_Maps_C_Density_2010_1763\processed')
load('AGB_Spawn.mat')
load('BGB_Spawn.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\Coastlines.mat')

load('F:\ABGCD\ESA_CCI\processed\lon_ESA_CCI_AGB')     ;
load('F:\ABGCD\ESA_CCI\processed\lat_ESA_CCI_AGB')     ;
% lon_ESA_CCI_AGB = repmat(lon_ESA_CCI_AGB',[18000,1]) ; 
% lat_ESA_CCI_AGB = repmat(lat_ESA_CCI_AGB,[1,36000]) ; 


clear AGB_Spawn BGB_Spawn AGB_ESA_CCI_100m_2015


cd('F:\ABGCD\ESA_CCI\processed')
load('AGB_ESA_CCI_100m_2015.mat')




Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% subplot(1,2,1)
h1 = imagesc(lon_ESA_CCI_AGB,lat_ESA_CCI_AGB, AGB_Spawn) ;
set(gca,'YDir','normal')
hold on
colormap('parula') 
clim([0  400])
hcb=colorbar;
ylabel(hcb,'AGB  Spawn 2010 ([Mg C / ha])','FontSize',18)
xlabel('longitude')
ylabel('latitude')
xticks(-160:80:160)
yticks(-80:40:80)
pbaspect([360 180 1])
plot(CoastlineLon, CoastlineLat,'Color','k');

% 
% subplot(1,2,2)
% histogram(BGB_Spawn,100)
% xlim([0 400])
% xlabel('AGB  ([Mg C / ha])')
% ylabel('count')
% pbaspect([360 180 1])
legend('AGB ESA CCI','AGB Spawn')

fontsize(Fig_Panel,16,'points') ; 

saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\AGB_Spawn_vs_ESACCI_histos','svg')
close 



saveas(gcf,'F:\projects\peat_fire_emissions\figures\AGB_Spawn_vs_ESACCI_histos','svg')





















%%

























