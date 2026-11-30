%% MJB clean version for emissions calculations

clear



% load all components needed
load('F:\koeppen_geiger\processed\Gfed_500_biomes') ; 

% load look up tables for CC
load('F:\koeppen_geiger\processed\CC_array_GFED500_min')
load('F:\koeppen_geiger\processed\CC_array_GFED500_max')

% load my own cook on the splitting into Stem leaf and grass biomass
load('F:\koeppen_geiger\processed\AGB_stem_leaf_grass_ratio')   ;


% load AGB and BGB (MG/ha)
load('F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_Spawn_before_fire_array.mat')
load('F:\ABGCD\ESA_CCI\processed\MOD_burn_BGB_Spawn_before_fire_array.mat')
load('F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_before_fire_array.mat')


% load peat Wadyastuti
cd('F:\peat_stock\processed')
load('MOD_burn_Peatgrids_C_stock_before_fire_array.mat')

load('F:\peat_stock\processed\MOD_burn_Peatgrids_BD0015_before_fire_array')
load('F:\peat_stock\processed\MOD_burn_Peatgrids_BD1530_before_fire_array')
load('F:\peat_stock\processed\MOD_burn_Peatgrids_BD3060_before_fire_array')

load('F:\peat_stock\processed\MOD_burn_Peatgrids_CC0015_before_fire_array')
load('F:\peat_stock\processed\MOD_burn_Peatgrids_CC1530_before_fire_array')
load('F:\peat_stock\processed\MOD_burn_Peatgrids_CC3060_before_fire_array')

load('MOD_burn_Peatgrids_thickness_cm_before_fire_array.mat')

load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array.mat')
load('F:\MODIS\MCD_peat\processed\MOD_peat_burn_peat_perc_array')  ;



% load peat Hugelius
load('F:\peat_stock\processed\Hugelius_ref.mat')
load('F:\peat_stock\processed\Hugelius_Peatgrids_thickness_cm_before_fire_array.mat')
load('F:\peat_stock\processed\Hugelius_SOC_before_fire_array.mat')

% allso convert to Mg / m³  SOC in hg_per_sqm
Hugelius_Peatgrids_bulkdens_before_fire_array = (Hugelius_SOC_before_fire_array ./ (Hugelius_Peatgrids_thickness_cm_before_fire_array ./ 100)) ./ 10000 ; 


% load GFED emissions in 'g C m^-2 month^-1'
cd('F:\MODIS\MCD_peat\processed')

load('F:\MODIS\MCD_peat\processed\Gfed500_Burn_peat_perc_array')   ;
load('F:\MODIS\MCD_peat\processed\Gfed500_AG_ToT_array')   ;
load('F:\MODIS\MCD_peat\processed\Gfed500_BG_ToT_array')   ;
load('F:\MODIS\MCD_peat\processed\Gfed500_BA_array')   ;
load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array')   ;
load('F:\MODIS\MCD_peat\processed\Gfed500_Burn_date_safe_array.mat')


% load SM associated with each fire. 
cd('F:\projects\peat_fire_emissions\data\SM_retrieval')
% load('SM_MTDCA2_noflag_fire_safe_14_d_Gfed_fill.mat')
% load('SM_MTDCA2_flag_fire_safe_14_d_Gfed_fill.mat')

% load new MTDAC omg input
load('SM_omginput_fire_safe_14_d_fill') ; 
load('SM_SCA_fire_safe_14_d_fill') ; 

% load ERA 5 SM 
load('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_1_fire_safe')
load('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_2_fire_safe')
load('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_3_fire_safe')
load('F:\projects\peat_fire_emissions\data\SM_retrieval\volumetric_soil_water_4_fire_safe')



cd('E:\Daten Baur\Matlab code')
theta_function = @theta_z_function ; 


%% calculate moisture scalars

moisture_scalar_omginput = SM_omginput_fire_safe_14_d_fill ./ 0.45 ; 
moisture_scalar_omginput(moisture_scalar_omginput < 0.1) = 0.1 ; 
moisture_scalar_omginput(moisture_scalar_omginput > 1) = 1 ; 

% moisture scalar for ERA5 SM
moisture_scalar_Era_1 = volumetric_soil_water_1_fire_safe ./ 0.45 ; 
moisture_scalar_Era_1(moisture_scalar_Era_1 < 0.1) = 0.1 ; 
moisture_scalar_Era_1(moisture_scalar_Era_1 > 1) = 1 ; 

Biomes_GFED500 = vertcat("Forest boreal", "Sparse boreal forest","Tundra","Forest tropical",...
    "Forest temperate","Temperate mosaic","Shrublands tropical","Shrublands temperate",...
    "Grasslands temperate","Grasslands tropical","Savanna woody","Savanna open",...
    "Croplands tropical", "Croplands temperate", "Croplands boreal","Wetlands","Urban") ; 

CC_class_cols = vertcat("Stem", "CWD","Grass","Fine litter","Leaf","Root") ; 


%% output arrays


% i =234 


Emissions_peat_Mg_omginput = NaN(285301,1) ;
Emissions_peat_Mg_Era1 = NaN(285301,1) ;

Emissions_peat_Hug_Mg_omginput = NaN(285301,1) ;
Emissions_peat_Hug_Mg_Era1 = NaN(285301,1) ;

Emissions_AGB_omginput = NaN(285301,1) ;  
Emissions_AGB_Era1 = NaN(285301,1) ;  

Mean_GFED500_burn_percent = mean(Gfed500_Burn_peat_perc_array) ./ 100 ; 
Mean_MOD_burn_percent = mean(MOD_peat_burn_peat_perc_array) ./ 100 ; 



%% calculate emission arrays


for i = 1:length(Gfed_500_biomes)


    dummy_class = Gfed_500_biomes(i,:) ; 
    dummy_class_name = Biomes_GFED500(dummy_class) ;

    CC_min_dummy = CC_array_GFED500_min(dummy_class,:) ;
    CC_max_dummy = CC_array_GFED500_max(dummy_class,:) ;


    SM_scalar_dummy_omginput =   moisture_scalar_omginput(i,:) ; 
    SM_scalar_dummy_Era_1 = moisture_scalar_Era_1(i,:) ; 

    % scale all linearily based on SM scalar
    CC_actual_omginput = (CC_max_dummy - CC_min_dummy) .* (1-SM_scalar_dummy_omginput) + CC_min_dummy ;  
    CC_actual_Era1 = (CC_max_dummy - CC_min_dummy) .* (1-SM_scalar_dummy_Era_1) + CC_min_dummy ;     

    % now get MOD AGB in in Mg/ha
    AGB_dummy = MOD_burn_AGB_before_fire_array(i,:) ;
    AGB_dummy_m2 = AGB_dummy / 10000 ; 
    AGB_Spawn_dummy = MOD_burn_AGB_Spawn_before_fire_array(i,:) ;    

    % now get BGB
    BGB_Spawn_dummy = MOD_burn_BGB_Spawn_before_fire_array(i,:) ; 

    % peat Widyastuti is in Mg C / m²
    Peat_stock_dummy = MOD_burn_Peatgrids_C_stock_before_fire_array(i,:) ;
    % change to per ha
    Peat_stock_dummy_pHa = Peat_stock_dummy ./ 0.0001 ; 

    % Widyastuti bulk density 
    BD0015_dummy = MOD_burn_Peatgrids_BD0015_before_fire_array(i,:) ; 
    BD1530_dummy = MOD_burn_Peatgrids_BD1530_before_fire_array(i,:) ; 
    BD3060_dummy = MOD_burn_Peatgrids_BD3060_before_fire_array(i,:) ; 
    % Carbon content
    CC0015_dummy = MOD_burn_Peatgrids_CC0015_before_fire_array(i,:) ; 
    CC1530_dummy = MOD_burn_Peatgrids_CC1530_before_fire_array(i,:) ; 
    CC3060_dummy = MOD_burn_Peatgrids_CC3060_before_fire_array(i,:) ;  

    % thickness cm 
    peat_thickness_dummy = MOD_burn_Peatgrids_thickness_cm_before_fire_array(i,:) ;  

    % separate AGB into Stem vs leaf
    AGB_ratio_dummy = AGB_stem_leaf_grass_ratio(dummy_class,:) ; 
    AGB_separated_m2 = AGB_dummy_m2 .* AGB_ratio_dummy ; 
    AGB_Spawn_separated = AGB_Spawn_dummy .* AGB_ratio_dummy ; 


    % apply correct CC factors
    CC_actual_pools_omginput =   CC_actual_omginput(:,[1 2 5]) ;  
    CC_actual_pools_Era1 =   CC_actual_Era1(:,[1 2 5]) ;     

    % burn depth soil/peat following Van Wees for tropics
    Peat_burn_depth_omginput_tropic = (-51 .* SM_scalar_dummy_omginput + 57) ./100 ;
    Peat_burn_depth_Era1_tropic = (-51 .* SM_scalar_dummy_Era_1 + 57) ./100 ;

    Peat_burn_depth_omginput_boreal = (-20 .* SM_scalar_dummy_omginput + 20) ./100 ;  
    Peat_burn_depth_Era1_boreal = (-20 .* SM_scalar_dummy_Era_1 + 20) ./100 ;  




    % select one peat depth depending on class
    if dummy_class == 4 || dummy_class == 7 || (dummy_class >= 10 && dummy_class <= 13)

        peat_burn_depth_omginput_selected = Peat_burn_depth_omginput_tropic ;
        peat_burn_depth_Era1_selected = Peat_burn_depth_Era1_tropic ;        

    else
  
        peat_burn_depth_omginput_selected = Peat_burn_depth_omginput_boreal ;
        peat_burn_depth_Era1_selected = Peat_burn_depth_Era1_boreal ;        

    end


    % also select burn depth based on simple lat decisions




    %====================== Calculate emissions ===========================
    % peat emission units is: m * kgC / m³ Mg C / m² * m²
    % The amount of burned SOC per 500m grid cell was calculated by multiplying 
    % the burn depth by a peat carbon bulk density of 54 kgCm−3 (Page et al., 2011) 
    % and the fraction of peatland in the grid cell. Should be in kg then
    
    CC_peat = 0.5 ;% following Baker

    % BD in Mg / m³ only average based on actual burn depth here
    % plot X = depth considered, Y = cumulative stock, basically CDF
    % function of the stock easy link between burn depth and stock affected


    % mean_BD = mean([BD0015_dummy,BD1530_dummy BD3060_dummy]) ;
    % CC in mass/mass
    % mean_CC = mean([CC0015_dummy,CC1530_dummy CC3060_dummy]) ;  

     mean_BD_Hugelius = Hugelius_Peatgrids_bulkdens_before_fire_array(i,:) ;    

     if isnan(mean_BD_Hugelius)
         mean_BD_Hugelius = 0.06 ; 
     end

     mean_BD_Gfed = 0.06 ; 
        
    
     % mean_BD = 0.06 ; 
     % does the mean CC need more thought? just 100%
     mean_CC = 100 ; 

     cur_peat_percentage_MOD = MOD_peat_burn_peat_perc_array(i,:) ./ 100 ; 
    % Scale emissions by the average peat percentage? Ot by the peat
    % percentage per pixel
    %   Units =      m   *  Mg/m³    * [-]  * [-] * m²  all per day
    SOC_burned_GfedBD_omginput   = peat_burn_depth_omginput_selected .* mean_BD_Gfed.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_GfedBD_Era1   = peat_burn_depth_Era1_selected .* mean_BD_Gfed.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_HugBD_omginput   = peat_burn_depth_omginput_selected .* mean_BD_Hugelius.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_HugBD_Era1   = peat_burn_depth_Era1_selected .* mean_BD_Hugelius.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 


    % Amount of AGB burned also in Mg/m² . CC is [-], therefore we still
    % need to multiply by area of 500m^2 DO we need mean percentage of peat
    % in the pixel for scaling aboveground burns? probably not?
    AGB_burned_omginput_Mg =  sum(AGB_separated_m2 .* CC_actual_pools_omginput .*  500^2) ; %.* Mean_MOD_burn_percent) ;     
    AGB_burned_Era1_Mg =  sum(AGB_separated_m2 .* CC_actual_pools_Era1 .*  500^2) ; %.* Mean_MOD_burn_percent) ;     


    % Save biomass burned in arrays

    Emissions_peat_Mg_omginput(i,:) = SOC_burned_GfedBD_omginput ;  
    Emissions_peat_Mg_Era1(i,:) = SOC_burned_GfedBD_Era1 ;     

    Emissions_peat_Hug_Mg_omginput(i,:) = SOC_burned_HugBD_omginput ;  
    Emissions_peat_Hug_Mg_Era1(i,:) = SOC_burned_HugBD_Era1 ;        

    Emissions_AGB_omginput(i,:) = AGB_burned_omginput_Mg ; 
    Emissions_AGB_Era1(i,:) = AGB_burned_Era1_Mg ; 

i
end


Emissions_sum_Mg_omginput = Emissions_peat_Mg_omginput + Emissions_AGB_omginput ; 
Emissions_sum_Hug_Mg_omginput = Emissions_peat_Hug_Mg_omginput + Emissions_AGB_omginput ; 

Emissions_sum_Mg_Era1 = Emissions_peat_Mg_Era1 + Emissions_AGB_Era1 ; 
Emissions_sum_Hug_Mg_Era1 = Emissions_peat_Hug_Mg_Era1 + Emissions_AGB_Era1 ; 



save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput25','Emissions_sum_Mg_omginput','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput25','Emissions_sum_Hug_Mg_omginput','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era125','Emissions_sum_Mg_Era1','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era125','Emissions_sum_Hug_Mg_Era1','-v7.3') ; 





%% aggregate to month and year right away
clear

load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput25') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput25') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era125') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era125') ; 
load("F:\MODIS\MCD_peat\processed\EASE_lat_safe_array_25.mat")
load("F:\MODIS\MCD_peat\processed\EASE_lon_safe_array_25.mat")



load('F:\koeppen_geiger\processed\Gfed_500_biomes') ; 
load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array.mat')


Emissions_sum_Mg_omginput_boreal = NaN(200000,1) ; 
Emissions_sum_Mg_omginput_tropical = NaN(200000,1) ; 
Emissions_sum_Mg_omginput_boreal_west = NaN(200000,1) ; 
Emissions_sum_Mg_omginput_boreal_east = NaN(200000,1) ; 

Emissions_sum_Hug_Mg_omginput_boreal = NaN(200000,1) ; 
Emissions_sum_Hug_Mg_omginput_tropical = NaN(200000,1) ; 
Emissions_sum_Hug_Mg_omginput_boreal_west = NaN(200000,1) ; 
Emissions_sum_Hug_Mg_omginput_boreal_east = NaN(200000,1) ; 

Emissions_sum_Mg_Era1_boreal = NaN(200000,1) ; 
Emissions_sum_Mg_Era1_tropical = NaN(200000,1) ; 
Emissions_sum_Mg_Era1_boreal_west = NaN(200000,1) ; 
Emissions_sum_Mg_Era1_boreal_east = NaN(200000,1) ; 

Emissions_sum_Hug_Mg_Era1_boreal = NaN(200000,1) ; 
Emissions_sum_Hug_Mg_Era1_tropical = NaN(200000,1) ; 
Emissions_sum_Hug_Mg_Era1_boreal_west = NaN(200000,1) ; 
Emissions_sum_Hug_Mg_Era1_boreal_east = NaN(200000,1) ; 


Burn_date_safe_array_tropical = NaT(200000,1) ; 
Burn_date_safe_array_boreal = NaT(200000,1) ; 
Burn_date_safe_array_boreal_west = NaT(200000,1) ; 
Burn_date_safe_array_boreal_east = NaT(200000,1) ; 


boreal_lat_lon_array =  NaN(200000,2) ; 
tropical_lat_lon_array =  NaN(200000,2) ; 
boreal_west_lat_lon_array =  NaN(200000,2) ; 
boreal_east_lat_lon_array =  NaN(200000,2) ; 




counter_tropic = 1 ; 
counter_boreal = 1 ; 

for i = 1:length(Emissions_sum_Mg_omginput)


     dummy_class = Gfed_500_biomes(i,:) ; 
     dummy_date = Burn_date_safe_array(i,:) ; 
     dummy_lat = EASE_lat_safe_array(i,:) ; 
     dummy_lon = EASE_lon_safe_array(i,:) ;      

    % select one peat depth depending on class
    if dummy_lat < 40 && dummy_lat > -20
    % tropic

    Emissions_sum_Mg_omginput_tropical(counter_tropic) = Emissions_sum_Mg_omginput(i,:) ;
    Emissions_sum_Hug_Mg_omginput_tropical(counter_tropic) = Emissions_sum_Hug_Mg_omginput(i,:) ;
    Emissions_sum_Mg_Era1_tropical(counter_tropic) = Emissions_sum_Mg_Era1(i,:) ;
    Emissions_sum_Hug_Mg_Era1_tropical(counter_tropic) = Emissions_sum_Hug_Mg_Era1(i,:) ;
    Burn_date_safe_array_tropical(counter_tropic) = dummy_date ;
    tropical_lat_lon_array(counter_tropic,1) = dummy_lat  ;
    tropical_lat_lon_array(counter_tropic,2) = dummy_lon  ;

    counter_tropic = counter_tropic + 1 ; 

    else
    end

    if dummy_lat > 40
    % boreal

    Emissions_sum_Mg_omginput_boreal(counter_boreal) = Emissions_sum_Mg_omginput(i,:) ;
    Emissions_sum_Hug_Mg_omginput_boreal(counter_boreal) = Emissions_sum_Hug_Mg_omginput(i,:) ;
    Emissions_sum_Mg_Era1_boreal(counter_boreal) = Emissions_sum_Mg_Era1(i,:) ;
    Emissions_sum_Hug_Mg_Era1_boreal(counter_boreal) = Emissions_sum_Hug_Mg_Era1(i,:) ;
    Burn_date_safe_array_boreal(counter_boreal) = dummy_date ;
    boreal_lat_lon_array(counter_boreal,1) = dummy_lat  ;
    boreal_lat_lon_array(counter_boreal,2) = dummy_lon  ;

    counter_boreal= counter_boreal + 1 ; 

    else
    end

    % this kicks out some peatlands in NZ
 
i
end


Emissions_sum_Mg_omginput_tropical(isnan(Emissions_sum_Mg_omginput_tropical)) = [] ; 
Emissions_sum_Hug_Mg_omginput_tropical(isnan(Emissions_sum_Hug_Mg_omginput_tropical)) = [] ; 
Emissions_sum_Mg_Era1_tropical(isnan(Emissions_sum_Mg_Era1_tropical)) = [] ; 
Emissions_sum_Hug_Mg_Era1_tropical(isnan(Emissions_sum_Hug_Mg_Era1_tropical)) = [] ; 
Burn_date_safe_array_tropical(isnat(Burn_date_safe_array_tropical)) = [] ; 


Emissions_sum_Mg_omginput_boreal(isnan(Emissions_sum_Mg_omginput_boreal)) = [] ; 
Emissions_sum_Hug_Mg_omginput_boreal(isnan(Emissions_sum_Hug_Mg_omginput_boreal)) = [] ; 
Emissions_sum_Mg_Era1_boreal(isnan(Emissions_sum_Mg_Era1_boreal)) = [] ; 
Emissions_sum_Hug_Mg_Era1_boreal(isnan(Emissions_sum_Hug_Mg_Era1_boreal)) = [] ; 
Burn_date_safe_array_boreal(isnat(Burn_date_safe_array_boreal)) = [] ; 



plot(boreal_lat_lon_array(:,2),boreal_lat_lon_array(:,1),'*r')
hold on
plot(tropical_lat_lon_array(:,2),tropical_lat_lon_array(:,1),'*b')



%%%%%%%%%%%% here loop for boreal west and east %%%%%%%%%%%


counter_boreal_west = 1 ; 
counter_boreal_east = 1 ;


for i = 1:length(Emissions_sum_Mg_omginput)


     dummy_date = Burn_date_safe_array(i,:) ; 
     dummy_lat = EASE_lat_safe_array(i,:) ; 
     dummy_lon = EASE_lon_safe_array(i,:) ;      

 



    if dummy_lat > 40 && dummy_lon && dummy_lon < -30
    % boreal

    Emissions_sum_Mg_omginput_boreal_west(counter_boreal_west) = Emissions_sum_Mg_omginput(i,:) ;
    Emissions_sum_Hug_Mg_omginput_boreal_west(counter_boreal_west) = Emissions_sum_Hug_Mg_omginput(i,:) ;
    Emissions_sum_Mg_Era1_boreal_west(counter_boreal_west) = Emissions_sum_Mg_Era1(i,:) ;
    Emissions_sum_Hug_Mg_Era1_boreal_west(counter_boreal_west) = Emissions_sum_Hug_Mg_Era1(i,:) ;
    Burn_date_safe_array_boreal_west(counter_boreal_west) = dummy_date ;
    boreal_lat_lon_array_west(counter_boreal_west,1) = dummy_lat  ;
    boreal_lat_lon_array_west(counter_boreal_west,2) = dummy_lon  ;

    counter_boreal_west= counter_boreal_west + 1 ; 

    else
    end


    if dummy_lat > 40 && dummy_lon && dummy_lon > -30
    % boreal

    Emissions_sum_Mg_omginput_boreal_east(counter_boreal_east) = Emissions_sum_Mg_omginput(i,:) ;
    Emissions_sum_Hug_Mg_omginput_boreal_east(counter_boreal_east) = Emissions_sum_Hug_Mg_omginput(i,:) ;
    Emissions_sum_Mg_Era1_boreal_east(counter_boreal_east) = Emissions_sum_Mg_Era1(i,:) ;
    Emissions_sum_Hug_Mg_Era1_boreal_east(counter_boreal_east) = Emissions_sum_Hug_Mg_Era1(i,:) ;
    Burn_date_safe_array_boreal_east(counter_boreal_east) = dummy_date ;
    boreal_lat_lon_array_east(counter_boreal_east,1) = dummy_lat  ;
    boreal_lat_lon_array_east(counter_boreal_east,2) = dummy_lon  ;

    counter_boreal_east= counter_boreal_east + 1 ; 

    else
    end


    % this kicks out some peatlands in NZ
 
i
end


Emissions_sum_Mg_omginput_boreal_west(isnan(Emissions_sum_Mg_omginput_boreal_west)) = [] ; 
Emissions_sum_Hug_Mg_omginput_boreal_west(isnan(Emissions_sum_Hug_Mg_omginput_boreal_west)) = [] ; 
Emissions_sum_Mg_Era1_boreal_west(isnan(Emissions_sum_Mg_Era1_boreal_west)) = [] ; 
Emissions_sum_Hug_Mg_Era1_boreal_west(isnan(Emissions_sum_Hug_Mg_Era1_boreal_west)) = [] ; 
Burn_date_safe_array_boreal_west(isnat(Burn_date_safe_array_boreal_west)) = [] ; 


Emissions_sum_Mg_omginput_boreal_east(isnan(Emissions_sum_Mg_omginput_boreal_east)) = [] ; 
Emissions_sum_Hug_Mg_omginput_boreal_east(isnan(Emissions_sum_Hug_Mg_omginput_boreal_east)) = [] ; 
Emissions_sum_Mg_Era1_boreal_east(isnan(Emissions_sum_Mg_Era1_boreal_east)) = [] ; 
Emissions_sum_Hug_Mg_Era1_boreal_east(isnan(Emissions_sum_Hug_Mg_Era1_boreal_east)) = [] ; 
Burn_date_safe_array_boreal_east(isnat(Burn_date_safe_array_boreal_east)) = [] ; 


plot(boreal_lat_lon_array_east(:,2),boreal_lat_lon_array_east(:,1),'*r')
hold on
plot(boreal_lat_lon_array_west(:,2),boreal_lat_lon_array_west(:,1),'*b')











%% now aggregate to month

Burn_date_minmax_month = (min(Burn_date_safe_array):calmonths(1):max(Burn_date_safe_array))' ; 
Burn_date_minmax_year = (min(Burn_date_safe_array):calyears(1):max(Burn_date_safe_array))' ; 

Emissions_sum_Mg_omginput_tropical_m = NaN(length(Burn_date_minmax_month),1) ;
Emissions_sum_Hug_Mg_omginput_tropical_m = NaN(length(Burn_date_minmax_month),1) ;
Emissions_sum_Mg_Era1_tropical_m = NaN(length(Burn_date_minmax_month),1) ;
Emissions_sum_Hug_Mg_Era1_tropical_m = NaN(length(Burn_date_minmax_month),1) ;

Emissions_sum_Mg_omginput_boreal_m = NaN(length(Burn_date_minmax_month),1) ;
Emissions_sum_Hug_Mg_omginput_boreal_m = NaN(length(Burn_date_minmax_month),1) ;
Emissions_sum_Mg_Era1_boreal_m = NaN(length(Burn_date_minmax_month),1) ;
Emissions_sum_Hug_Mg_Era1_boreal_m = NaN(length(Burn_date_minmax_month),1) ;



Emissions_sum_Mg_omginput_tropical_y = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_omginput_tropical_y  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Mg_Era1_tropical_y  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_Era1_tropical_y  = NaN(length(Burn_date_minmax_year),1) ;

Emissions_sum_Mg_omginput_boreal_y = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_omginput_boreal_y  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Mg_Era1_boreal_y  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_Era1_boreal_y  = NaN(length(Burn_date_minmax_year),1) ;


Emissions_sum_Mg_omginput_boreal_y_BA = NaN(length(Burn_date_minmax_year),10000) ;
Emissions_sum_Mg_omginput_tropical_y_BA = NaN(length(Burn_date_minmax_year),10000) ;

Emissions_sum_Mg_omginput_boreal_m_BA = NaN(length(Burn_date_minmax_month),10000) ;
Emissions_sum_Mg_omginput_tropical_m_BA = NaN(length(Burn_date_minmax_month),10000) ; 

% monthly aggregates here
% [yvec, mvec, dvec] = ymd(Burn_date_minmax) ;
[yvecm, mvecm, dvecm] = ymd(Burn_date_minmax_month) ; 

[yvecburndate_boreal, mvecburndate_boreal, dvecburndate_boreal] = ymd(Burn_date_safe_array_boreal) ; 
[yvecburndate_tropical, mvecburndate_tropical, dvecburndate_tropical] = ymd(Burn_date_safe_array_tropical) ; 

[yvecburndate_boreal_west, mvecburndate_boreal_west, dvecburndate_boreal_west] = ymd(Burn_date_safe_array_boreal_west) ; 
[yvecburndate_boreal_east, mvecburndate_boreal_east, dvecburndate_boreal_east] = ymd(Burn_date_safe_array_boreal_east) ; 


for i = 1:length(Burn_date_minmax_month)

    dummy_date = Burn_date_minmax_month(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = find(y == yvecm & m == mvecm) ;

    % boreal
    Emissions_sum_Mg_omginput_boreal_m(finda,:) = sum(Emissions_sum_Mg_omginput_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) ) ; 
    Emissions_sum_Hug_Mg_omginput_boreal_m(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) ) ; 
    Emissions_sum_Mg_Era1_boreal_m(finda,:) = sum(Emissions_sum_Mg_Era1_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) ) ; 
    Emissions_sum_Hug_Mg_Era1_boreal_m(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) ) ; 

    % tropical
    Emissions_sum_Mg_omginput_tropical_m(finda,:) = sum(Emissions_sum_Mg_omginput_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) ) ; 
    Emissions_sum_Hug_Mg_omginput_tropical_m(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) ) ; 
    Emissions_sum_Mg_Era1_tropical_m(finda,:) = sum(Emissions_sum_Mg_Era1_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) ) ; 
    Emissions_sum_Hug_Mg_Era1_tropical_m(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) ) ; 

    % here without sum so we know BA
    Emissions_sum_Mg_omginput_boreal_m_BA(finda,1:length(Emissions_sum_Mg_omginput_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) )) = (Emissions_sum_Mg_omginput_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) ) ; 
    Emissions_sum_Mg_omginput_tropical_m_BA(finda,1:length(Emissions_sum_Mg_omginput_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) )) = (Emissions_sum_Mg_omginput_tropical(m == mvecburndate_tropical & y == yvecburndate_tropical) ) ; 
i
end






[yvecy, mvecy, dvecy] = ymd(Burn_date_minmax_year) ; 

for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = find(y == yvecy) ;

    % boreal
    Emissions_sum_Mg_omginput_boreal_y(finda,:) = sum(Emissions_sum_Mg_omginput_boreal(y == yvecburndate_boreal) ) ; 
    Emissions_sum_Hug_Mg_omginput_boreal_y(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_boreal(y == yvecburndate_boreal) ) ; 
    Emissions_sum_Mg_Era1_boreal_y(finda,:) = sum(Emissions_sum_Mg_Era1_boreal(y == yvecburndate_boreal) ) ; 
    Emissions_sum_Hug_Mg_Era1_boreal_y(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_boreal(y == yvecburndate_boreal) ) ; 

    % tropical
    Emissions_sum_Mg_omginput_tropical_y(finda,:) = sum(Emissions_sum_Mg_omginput_tropical(y == yvecburndate_tropical) ) ; 
    Emissions_sum_Hug_Mg_omginput_tropical_y(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_tropical(y == yvecburndate_tropical) ) ; 
    Emissions_sum_Mg_Era1_tropical_y(finda,:) = sum(Emissions_sum_Mg_Era1_tropical(y == yvecburndate_tropical) ) ; 
    Emissions_sum_Hug_Mg_Era1_tropical_y(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_tropical(y == yvecburndate_tropical) ) ; 


    % boreal west
    Emissions_sum_Mg_omginput_boreal_west_y(finda,:) = sum(Emissions_sum_Mg_omginput_boreal_west(y == yvecburndate_boreal_west) ) ; 
    Emissions_sum_Hug_Mg_omginput_boreal_west_y(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_boreal_west(y == yvecburndate_boreal_west) ) ; 
    Emissions_sum_Mg_Era1_boreal_west_y(finda,:) = sum(Emissions_sum_Mg_Era1_boreal_west(y == yvecburndate_boreal_west) ) ; 
    Emissions_sum_Hug_Mg_Era1_boreal_west_y(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_boreal_west(y == yvecburndate_boreal_west) ) ; 

    % boreal east
    Emissions_sum_Mg_omginput_boreal_east_y(finda,:) = sum(Emissions_sum_Mg_omginput_boreal_east(y == yvecburndate_boreal_east) ) ; 
    Emissions_sum_Hug_Mg_omginput_boreal_east_y(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_boreal_east(y == yvecburndate_boreal_east) ) ; 
    Emissions_sum_Mg_Era1_boreal_east_y(finda,:) = sum(Emissions_sum_Mg_Era1_boreal_east(y == yvecburndate_boreal_east) ) ; 
    Emissions_sum_Hug_Mg_Era1_boreal_east_y(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_boreal_east(y == yvecburndate_boreal_east) ) ; 



    % here without sum so we know BA
    Emissions_sum_Mg_omginput_boreal_y_BA(finda,1:length(Emissions_sum_Mg_omginput_boreal(y == yvecburndate_boreal) )) = (Emissions_sum_Hug_Mg_omginput_boreal(y == yvecburndate_boreal) ) ; 
    Emissions_sum_Mg_omginput_tropical_y_BA(finda,1:length(Emissions_sum_Mg_omginput_tropical(y == yvecburndate_tropical) )) = (Emissions_sum_Hug_Mg_omginput_tropical(y == yvecburndate_tropical) ) ; 

    Emissions_sum_Mg_omginput_boreal_west_y_BA(finda,1:length(Emissions_sum_Mg_omginput_boreal_west(y == yvecburndate_boreal_west) )) = (Emissions_sum_Hug_Mg_omginput_boreal_west(y == yvecburndate_boreal_west) ) ; 
    Emissions_sum_Mg_omginput_boreal_east_y_BA(finda,1:length(Emissions_sum_Mg_omginput_boreal_east(y == yvecburndate_boreal_east) )) = (Emissions_sum_Hug_Mg_omginput_boreal_east(y == yvecburndate_boreal_east) ) ; 
    



    %%%%%%%%%%%%%% here aggregate the boreal east west stuff

    
i
end





save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_y_25','Emissions_sum_Mg_omginput_boreal_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_y_25','Emissions_sum_Hug_Mg_omginput_boreal_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_y_25','Emissions_sum_Mg_Era1_boreal_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_y_25','Emissions_sum_Hug_Mg_Era1_boreal_y','-v7.3') ; 

save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_y_25','Emissions_sum_Mg_omginput_tropical_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_tropical_y_25','Emissions_sum_Hug_Mg_omginput_tropical_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_tropical_y_25','Emissions_sum_Mg_Era1_tropical_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_tropical_y_25','Emissions_sum_Hug_Mg_Era1_tropical_y','-v7.3') ; 

save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_m_25','Emissions_sum_Mg_omginput_boreal_m','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_m_25','Emissions_sum_Hug_Mg_omginput_boreal_m','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_m_25','Emissions_sum_Mg_Era1_boreal_m','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_m_25','Emissions_sum_Hug_Mg_Era1_boreal_m','-v7.3') ; 

save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_m_25','Emissions_sum_Mg_omginput_tropical_m','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_tropical_m_25','Emissions_sum_Hug_Mg_omginput_tropical_m','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_tropical_m_25','Emissions_sum_Mg_Era1_tropical_m','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_tropical_m_25','Emissions_sum_Hug_Mg_Era1_tropical_m','-v7.3') ; 

save('F:\projects\peat_fire_emissions\data\emissions_02\Burn_date_minmax_month_25','Burn_date_minmax_month','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Burn_date_minmax_year_25','Burn_date_minmax_year','-v7.3') ; 

save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_y_BA_25','Emissions_sum_Mg_omginput_boreal_y_BA','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_y_BA_25','Emissions_sum_Mg_omginput_tropical_y_BA','-v7.3') ; 


save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_m_BA_25','Emissions_sum_Mg_omginput_boreal_m_BA','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_m_BA_25','Emissions_sum_Mg_omginput_tropical_m_BA','-v7.3') ; 

%%%%%%%%%% boreal east west
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_west_y','Emissions_sum_Mg_omginput_boreal_west_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_west_y','Emissions_sum_Hug_Mg_omginput_boreal_west_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_west_y','Emissions_sum_Mg_Era1_boreal_west_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_west_y','Emissions_sum_Hug_Mg_Era1_boreal_west_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_west_y_BA','Emissions_sum_Mg_omginput_boreal_west_y_BA','-v7.3') ; 
% east
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_east_y','Emissions_sum_Mg_omginput_boreal_east_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_east_y','Emissions_sum_Hug_Mg_omginput_boreal_east_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1_boreal_east_y','Emissions_sum_Mg_Era1_boreal_east_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1_boreal_east_y','Emissions_sum_Hug_Mg_Era1_boreal_east_y','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_east_y_BA','Emissions_sum_Mg_omginput_boreal_east_y_BA','-v7.3') ; 








Burn_date_minmax_month = (min(Burn_date_safe_array):calmonths(1):max(Burn_date_safe_array))' ; 
Burn_date_minmax_year = (min(Burn_date_safe_array):calyears(1):max(Burn_date_safe_array))' ; 


% save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_Mg_GFED_sum_y_boreal','Emissions_Mg_GFED_sum_y_boreal','-v7.3') ; 
% save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_Mg_GFED_sum_y_tropical','Emissions_Mg_GFED_sum_y_tropical','-v7.3') ; 
% save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_Mg_GFED_sum_m_boreal','Emissions_Mg_GFED_sum_m_boreal','-v7.3') ; 
% save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_Mg_GFED_sum_m_tropical','Emissions_Mg_GFED_sum_m_tropical','-v7.3') ; 





%% same aggregation but normalize by samples aka burned area



Burn_date_minmax_month = (min(Burn_date_safe_array):calmonths(1):max(Burn_date_safe_array))' ; 
Burn_date_minmax_year = (min(Burn_date_safe_array):calyears(1):max(Burn_date_safe_array))' ; 


Emissions_sum_Mg_omginput_tropical_y_relBA = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_omginput_tropical_y_relBA  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Mg_Era1_tropical_y_relBA  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_Era1_tropical_y_relBA  = NaN(length(Burn_date_minmax_year),1) ;

Emissions_sum_Mg_omginput_boreal_y_relBA = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_omginput_boreal_y_relBA  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Mg_Era1_boreal_y_relBA  = NaN(length(Burn_date_minmax_year),1) ;
Emissions_sum_Hug_Mg_Era1_boreal_y_relBA  = NaN(length(Burn_date_minmax_year),1) ;

% monthly aggregates here
% [yvec, mvec, dvec] = ymd(Burn_date_minmax) ;
[yvecm, mvecm, dvecm] = ymd(Burn_date_minmax_month) ; 

[yvecburndate_boreal, mvecburndate_boreal, dvecburndate_boreal] = ymd(Burn_date_safe_array_boreal) ; 
[yvecburndate_tropical, mvecburndate_tropical, dvecburndate_tropical] = ymd(Burn_date_safe_array_tropical) ; 

[yvecy, mvecy, dvecy] = ymd(Burn_date_minmax_year) ; 

for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = find(y == yvecy) ;

    % boreal
    Emissions_sum_Mg_omginput_boreal_y_relBA(finda,:) = sum(Emissions_sum_Mg_omginput_boreal(y == yvecburndate_boreal) ) ./ length(Emissions_sum_Mg_omginput_boreal(y == yvecburndate_boreal) ) ; 
    Emissions_sum_Hug_Mg_omginput_boreal_y_relBA(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_boreal(y == yvecburndate_boreal))./ length(Emissions_sum_Hug_Mg_omginput_boreal(y == yvecburndate_boreal) ) ; 
    Emissions_sum_Mg_Era1_boreal_y_relBA(finda,:) = sum(Emissions_sum_Mg_Era1_boreal(y == yvecburndate_boreal))./ length(Emissions_sum_Mg_Era1_boreal(y == yvecburndate_boreal)  ) ; 
    Emissions_sum_Hug_Mg_Era1_boreal_y_relBA(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_boreal(y == yvecburndate_boreal))./ length(Emissions_sum_Hug_Mg_Era1_boreal(y == yvecburndate_boreal)  ) ; 

    % tropical
    Emissions_sum_Mg_omginput_tropical_y_relBA(finda,:) = sum(Emissions_sum_Mg_omginput_tropical(y == yvecburndate_tropical))./ length(Emissions_sum_Mg_omginput_tropical(y == yvecburndate_tropical)  ) ; 
    Emissions_sum_Hug_Mg_omginput_tropical_y_relBA(finda,:) = sum(Emissions_sum_Hug_Mg_omginput_tropical(y == yvecburndate_tropical))./ length(Emissions_sum_Hug_Mg_omginput_tropical(y == yvecburndate_tropical)  ) ; 
    Emissions_sum_Mg_Era1_tropical_y_relBA(finda,:) = sum(Emissions_sum_Mg_Era1_tropical(y == yvecburndate_tropical))./ length(Emissions_sum_Mg_Era1_tropical(y == yvecburndate_tropical)  ) ; 
    Emissions_sum_Hug_Mg_Era1_tropical_y_relBA(finda,:) = sum(Emissions_sum_Hug_Mg_Era1_tropical(y == yvecburndate_tropical))./ length(Emissions_sum_Hug_Mg_Era1_tropical(y == yvecburndate_tropical)  ) ; 
    
i
end


















%% plotting info

% 
% set(0, 'DefaultAxesFontSize',16)
% % set(0,'defaultlinelinewidth',2)
% set(0, 'DefaultAxesFontName','Helvetica')
% set(0,'DefaultAxesTitleFontWeight','normal')
% 
% 
% 
% cd('E:\Daten Baur\Matlab code')
% col_L = hex2rgb('808080') ; 
% col_L_light = hex2rgb('CDCDCD') ; 
% 
% col_C = hex2rgb('3399FF') ;
% col_C_light = hex2rgb('80E6FF') ; 
% 
% col_X = hex2rgb('FF3333') ;
% col_X_light = hex2rgb('FF8080') ; 
% 
% 
% lons_2_5 = (-180+1.25):2.5:(180-1.25)   ; 
% lons_2_5 = repmat(lons_2_5,[72, 1]) ; 
% 
% lats_2_5 = fliplr((-90+1.25):2.5:(90-1.25))   ; 
% lats_2_5 = repmat(lats_2_5',[1, 144]) ; 
% 
% cd('E:\Daten Baur\Matlab files\means_über_zeitreihe')
% load('Coastlines.mat')
% cd('E:\Daten Baur\Matlab code\redblue')
% redblue_color = redblue(100) ; 
% bam_color = crameri('bam') ;
% tokyo_color = crameri('tokyo') ;
% imola_color = crameri('imola') ;
% cork_color = crameri('cork') ;
% batlow_color = crameri('batlow') ;
% batlowW_color = crameri('batlowW') ; 
% 
% 
% 
% 
% %% load emissions data
% clear
% 
% cd('F:\projects\peat_fire_emissions\data\emissions_02')
% 
% 
% files = dir('*.mat');
% for k = 1:numel(files)
%     load(files(k).name);
% end
% 



%% figures of emissions



% 
% 
% stacked_data = [Emissions_sum_Mg_omginput_boreal_y Emissions_sum_Mg_omginput_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Fire emissions [kilotonnes]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_omginput_y','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_omginput_y','jpg')
% close 
% 
% 
% 
% stacked_data = [Emissions_sum_Hug_Mg_omginput_boreal_y Emissions_sum_Hug_Mg_omginput_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Fire emissions Hugelius [kilotonnes]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_omginput_y','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_omginput_y','jpg')
% close 

% 
% 
% 
% 
% stacked_data = [Emissions_sum_Mg_Era1_boreal_y Emissions_sum_Mg_Era1_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Fire emissions Era 5 [kilotonnes]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_Era1_y','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_Era1_y','jpg')
% close 
% 
% 
% 
% 
% 
% stacked_data = [Emissions_sum_Hug_Mg_Era1_boreal_y Emissions_sum_Hug_Mg_Era1_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Fire emissions Hugelius & Era 5 [kilotonnes]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_Era1_y','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_Era1_y','jpg')
% close 
% 
% 
% 
% 
% 
% stacked_data = [Emissions_Mg_GFED_sum_y_boreal Emissions_Mg_GFED_sum_y_tropical] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Fire emissions GFED [kilotonnes]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_Mg_GFED_sum_y','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_Mg_GFED_sum_y','jpg')
% close 
% 
% 
% 
% %% figures of emissions relative to BA
% 
% stacked_data = [Emissions_sum_Mg_omginput_boreal_y_relBA Emissions_sum_Mg_omginput_tropical_y_relBA] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ./ 1000 ,'stacked') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 6])
% legend('Emissions boreal','Emissions tropics','location','northwest')
% ylabel('Fire emissions normalized by [kilotonnes]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_omginput_y','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_omginput_y','jpg')
% close 
% 
% 
% 
% 
% 



%% now do some spatial aggregation plots
clear

cd('F:\MODIS\MCD_peat\processed')
load('SMAP_col_9km_safe_array.mat')
load('SMAP_row_9km_safe_array.mat')
load('Burn_date_safe_array.mat')
load('EASE_lat_safe_array.mat')
load('EASE_lon_safe_array.mat')

load('Gfed500_EASE_lon_safe_array.mat')
load('Gfed500_EASE_lat_safe_array.mat')


% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era1') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era1') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_total_GFED500.mat')

load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput25') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput25') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era125') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era125') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_total_GFED500.mat')






lons_2_5 = (-180+1.25):2.5:(180-1.25)   ; 
lons_2_5 = repmat(lons_2_5,[72, 1]) ; 

lats_2_5 = fliplr((-90+1.25):2.5:(90-1.25))   ; 
lats_2_5 = repmat(lats_2_5',[1, 144]) ; 




Emissions_sum_Mg_omginput_2_5_sum_2015_2022 = zeros(72,144) ;
Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 = zeros(72,144) ;
Emissions_sum_Mg_Era1_2_5_sum_2015_2022 = zeros(72,144) ;
Emissions_sum_Hug_Mg_Era1_2_5_sum_2015_2022 = zeros(72,144) ;
Emissions_sum_GFED500_2_5_sum_2015_2022 = zeros(72,144) ;

Emissions_sum_Mg_omginput_2_5_sum_2023_2025 = zeros(72,144) ;
Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025 = zeros(72,144) ;
Emissions_sum_Mg_Era1_2_5_sum_2023_2025 = zeros(72,144) ;
Emissions_sum_Hug_Mg_Era1_2_5_sum_2023_2025 = zeros(72,144) ;
Emissions_sum_GFED500_2_5_sum_2023_2025 = zeros(72,144) ;




%%%%%%%%%%%%% EMissions pre 2023 %%%%%%%%%%%%%%%%%%%%%%%
for i = 1:length(Emissions_sum_Mg_omginput)

    dummy_burndate = Burn_date_safe_array(i,:) ; 



    dummy_lat = EASE_lat_safe_array(i,:) ; 
    dummy_lon = EASE_lon_safe_array(i,:) ;    

    
    [rowfind, colfind] = find(abs(lats_2_5 - dummy_lat) .* abs(lons_2_5 - dummy_lon) ...
        ==  min(abs(lats_2_5 - dummy_lat) .* abs(lons_2_5 - dummy_lon),[],'all')  ) ;

    if dummy_burndate > datetime('01-Jan-2023') && dummy_burndate < datetime('01-Jan-2026')

   Emissions_sum_Mg_omginput_2_5_sum_2023_2025(rowfind,colfind) =  Emissions_sum_Mg_omginput_2_5_sum_2023_2025(rowfind,colfind) + Emissions_sum_Mg_omginput(i,:) ; 
   Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025(rowfind,colfind) =  Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025(rowfind,colfind) + Emissions_sum_Hug_Mg_omginput(i,:) ;    
   Emissions_sum_Mg_Era1_2_5_sum_2023_2025(rowfind,colfind) =  Emissions_sum_Mg_Era1_2_5_sum_2023_2025(rowfind,colfind) + Emissions_sum_Mg_Era1(i,:) ;  
   Emissions_sum_Hug_Mg_Era1_2_5_sum_2023_2025(rowfind,colfind) =  Emissions_sum_Hug_Mg_Era1_2_5_sum_2023_2025(rowfind,colfind) + Emissions_sum_Hug_Mg_Era1(i,:) ;  

       
    else

   Emissions_sum_Mg_omginput_2_5_sum_2015_2022(rowfind,colfind) =  Emissions_sum_Mg_omginput_2_5_sum_2015_2022(rowfind,colfind) + Emissions_sum_Mg_omginput(i,:) ; 
   Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022(rowfind,colfind) =  Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022(rowfind,colfind) + Emissions_sum_Hug_Mg_omginput(i,:) ;    
   Emissions_sum_Mg_Era1_2_5_sum_2015_2022(rowfind,colfind) =  Emissions_sum_Mg_Era1_2_5_sum_2015_2022(rowfind,colfind) + Emissions_sum_Mg_Era1(i,:) ;  
   Emissions_sum_Hug_Mg_Era1_2_5_sum_2015_2022(rowfind,colfind) =  Emissions_sum_Hug_Mg_Era1_2_5_sum_2015_2022(rowfind,colfind) + Emissions_sum_Hug_Mg_Era1(i,:) ;  

    end
i
end




save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022','Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025','Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2025','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2024','Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2024','-v7.3') ; 




% 
% 
% 
% for i = 1:length(Emissions_sum_Mg_omginput)
% 
%     dummy_lat = EASE_lat_safe_array(i,:) ; 
%     dummy_lon = EASE_lon_safe_array(i,:) ;    
% 
% 
%     [rowfind, colfind] = find(abs(lats_2_5 - dummy_lat) .* abs(lons_2_5 - dummy_lon) ...
%         ==  min(abs(lats_2_5 - dummy_lat) .* abs(lons_2_5 - dummy_lon),[],'all')  ) ;
% 
%    Emissions_sum_Mg_omginput_2_5_sum(rowfind,colfind) =  Emissions_sum_Mg_omginput_2_5_sum(rowfind,colfind) + Emissions_sum_Mg_omginput(i,:) ; 
%    Emissions_sum_Hug_Mg_omginput_2_5_sum(rowfind,colfind) =  Emissions_sum_Hug_Mg_omginput_2_5_sum(rowfind,colfind) + Emissions_sum_Hug_Mg_omginput(i,:) ;    
%    Emissions_sum_Mg_Era1_2_5_sum(rowfind,colfind) =  Emissions_sum_Mg_Era1_2_5_sum(rowfind,colfind) + Emissions_sum_Mg_Era1(i,:) ;  
%    Emissions_sum_Hug_Mg_Era1_2_5_sum(rowfind,colfind) =  Emissions_sum_Hug_Mg_Era1_2_5_sum(rowfind,colfind) + Emissions_sum_Hug_Mg_Era1(i,:) ;  
% 
% i
% end
% 
% 
% 
% 
% Emissions_sum_Mg_omginput_2_5_sum(Emissions_sum_Mg_omginput_2_5_sum == 0) = NaN ; 
% Emissions_sum_Hug_Mg_omginput_2_5_sum(Emissions_sum_Hug_Mg_omginput_2_5_sum == 0) = NaN ; 
% Emissions_sum_Mg_Era1_2_5_sum(Emissions_sum_Mg_Era1_2_5_sum == 0) = NaN ; 
% Emissions_sum_Hug_Mg_Era1_2_5_sum(Emissions_sum_Hug_Mg_Era1_2_5_sum == 0) = NaN ; 
% 
% 
% for i = 1:length(Emissions_total_GFED500)
% 
%     dummy_lat = Gfed500_EASE_lat_safe_array(i,:) ; 
%     dummy_lon = Gfed500_EASE_lon_safe_array(i,:) ;    
% 
%     [rowfind, colfind] = find(abs(lats_2_5 - dummy_lat) .* abs(lons_2_5 - dummy_lon) ...
%         ==  min(abs(lats_2_5 - dummy_lat) .* abs(lons_2_5 - dummy_lon),[],'all')  ) ;
% 
%    Emissions_sum_GFED500_2_5_sum(rowfind,colfind) =  Emissions_sum_GFED500_2_5_sum(rowfind,colfind) + Emissions_total_GFED500(i,:) ;  
% 
% i
% end
% 
% Emissions_sum_GFED500_2_5_sum(Emissions_sum_GFED500_2_5_sum == 0) = NaN ; 
% 

% 
% 
% 
% Fig1 = figure('units','centimeters','position',[10 3 39 20])  ;
% h = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, Emissions_sum_Mg_omginput_2_5_sum ./1000); 
% set(h,'LineStyle','none')
% shading flat
% hold on
% clim([0 3000])
% % colormap(batlowW_color)
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb=colorbar;
% ylabel(hcb,'Fire emissions [kilotonnes]','FontSize',18)
% title('')
% xlabel('longitude')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% pbaspect([360 180 1])
% fontsize(16,'points')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_omginput_2_5_sum','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_omginput_2_5_sum','jpg')
% close 
% 
% 
% 
% Fig1 = figure('units','centimeters','position',[10 3 39 20])  ;
% h = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, Emissions_sum_Hug_Mg_omginput_2_5_sum ./1000); 
% set(h,'LineStyle','none')
% shading flat
% hold on
% clim([0 3000])
% % colormap(batlowW_color)
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb=colorbar;
% ylabel(hcb,'Fire emissions Hugelius [kilotonnes]','FontSize',18)
% title('')
% xlabel('longitude')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% pbaspect([360 180 1])
% fontsize(16,'points')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_omginput_2_5_sum','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_omginput_2_5_sum','jpg')
% close 
% 
% 
% 
% Fig1 = figure('units','centimeters','position',[10 3 39 20])  ;
% h = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, Emissions_sum_Mg_Era1_2_5_sum ./1000); 
% set(h,'LineStyle','none')
% shading flat
% hold on
% clim([0 3000])
% % colormap(batlowW_color)
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb=colorbar;
% ylabel(hcb,'Fire emissions Era 5 [kilotonnes]','FontSize',18)
% title('')
% xlabel('longitude')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% pbaspect([360 180 1])
% fontsize(16,'points')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_Era1_2_5_sum','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Mg_Era1_2_5_sum','jpg')
% close 
% 
% 
% 
% 
% Fig1 = figure('units','centimeters','position',[10 3 39 20])  ;
% h = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, Emissions_sum_Hug_Mg_Era1_2_5_sum ./1000); 
% set(h,'LineStyle','none')
% shading flat
% hold on
% clim([0 3000])
% % colormap(batlowW_color)
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb=colorbar;
% ylabel(hcb,'Fire emissions Hugelius & Era 5 [kilotonnes]','FontSize',18)
% title('')
% xlabel('longitude')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% pbaspect([360 180 1])
% fontsize(16,'points')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_Era1_2_5_sum','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Hug_Mg_Era1_2_5_sum','jpg')
% close 
% 
% 
% 
% 
% Fig1 = figure('units','centimeters','position',[10 3 39 20])  ;
% h = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, Emissions_sum_GFED500_2_5_sum ./1000); 
% set(h,'LineStyle','none')
% shading flat
% hold on
% clim([0 3000])
% % colormap(batlowW_color)
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb=colorbar;
% ylabel(hcb,'Fire emissions GFED 500 [kilotonnes]','FontSize',18)
% title('')
% xlabel('longitude')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% pbaspect([360 180 1])
% fontsize(16,'points')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Gfed500_2_5_sum','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Gfed500_2_5_sum','jpg')
% close 
% 
% 




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% difference from pre 2023 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 

% 
% xmap = Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2024 ./1000 - Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 ./1000 ; 
% 
% 
% Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2024(Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2024 == 0) = NaN ; 
% Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022(Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 == 0) = NaN ; 
% 
% 
% Fig1 = figure('units','centimeters','position',[10 3 39 20])  ;
% subplot(2,1,1)
% h = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, Emissions_sum_Hug_Mg_omginput_2_5_sum_2015_2022 ./ 1000); 
% set(h,'LineStyle','none')
% shading flat
% hold on
% clim([0 1000])
% % colormap(batlowW_color)
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb=colorbar;
% ylabel(hcb,'Fire emissions [kilotonnes]','FontSize',18)
% title('2015-2022')
% xlabel('longitude')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% pbaspect([360 180 1])
% fontsize(16,'points')
% 
% subplot(2,1,2)
% h = pcolor(lons_2_5 - 1.25, lats_2_5 + 1.25, Emissions_sum_Hug_Mg_omginput_2_5_sum_2023_2024 ./ 1000); 
% set(h,'LineStyle','none')
% shading flat
% hold on
% clim([0 1000])
% % colormap(batlowW_color)
% set(gca, 'Color', [0.8 0.8 0.8]);
% hcb=colorbar;
% ylabel(hcb,'Fire emissions [kilotonnes]','FontSize',18)
% title('2023-2024')
% xlabel('longitude')
% ylabel('latitude')
% plot(CoastlineLon, CoastlineLat,'Color','k');
% hold on
% pbaspect([360 180 1])
% fontsize(16,'points')
% 
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_2_5_2023_2024_comparison','svg')
% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_2_5_2023_2024_comparison','jpg')
% close 
% 
% 
% 
% 
% 





% maybe use this later for grey background so the colors are easier to see
% exportgraphics(Fig1, 'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_sum_Gfed500_2_5_sum.png', ...
%     'BackgroundColor', 'none');





%% aggregate SM and VOD anomalies in the same way?
% clear 
% 
% cd('F:\projects\peat_fire_emissions\data\SM_retrieval')
% load('SM_zscore_omginput_fire_safe_14_d_fill.mat')
% load('VOD_zscore_omginput_fire_safe_14_d_fill.mat')
% load('volumetric_soil_water_1_zscore_fire_safe.mat')
% load("F:\MODIS\MCD_peat\processed\EASE_lat_safe_array_25.mat")
% load("F:\MODIS\MCD_peat\processed\EASE_lon_safe_array_25.mat")
% 
% 
% load('F:\MODIS\MCD_peat\processed\FWI_zscore_fire_safe_array_25.mat')
% 
% 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput25') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput25') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era125') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era125') ; 
% 
% load('F:\koeppen_geiger\processed\Gfed_500_biomes') ; 
% load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array.mat')
% 
% 
% SM_zscore_omginput_boreal = NaN(200000,1) ; 
% SM_zscore_omginput_tropical = NaN(200000,1) ; 
% SM_zscore_ERA_boreal = NaN(200000,1) ; 
% SM_zscore_ERA_tropical = NaN(200000,1) ; 
% VOD_zscore_omginput_boreal = NaN(200000,1) ; 
% VOD_zscore_omginput_tropical = NaN(200000,1) ; 
% FWI_zscore_omginput_tropical = NaN(200000,1) ; 
% FWI_zscore_omginput_boreal = NaN(200000,1) ; 
% 
% 
% Burn_date_safe_array_boreal = NaT(200000,1) ; 
% Burn_date_safe_array_tropical = NaT(200000,1) ; 
% 
% counter_tropic = 1 ; 
% counter_boreal = 1 ; 
% 
% for i = 1:length(Emissions_sum_Mg_omginput)
% 
%      dummy_class = Gfed_500_biomes(i,:) ; 
%      dummy_date = Burn_date_safe_array(i,:) ; 
%      dummy_lat = EASE_lat_safe_array(i,:) ; 
%      dummy_lon = EASE_lon_safe_array(i,:) ;    
% 
%     % select one peat depth depending on class
%     if dummy_lat < 40 && dummy_lat > -20
% 
%     SM_zscore_omginput_tropical(counter_tropic) = SM_zscore_omginput_fire_safe(i,:) ;
%     VOD_zscore_omginput_tropical(counter_tropic) = VOD_zscore_omginput_fire_safe(i,:) ;
%     FWI_zscore_omginput_tropical(counter_tropic) = FWI_zscore_fire_safe_array(i,:) ;
%     Burn_date_safe_array_tropical(counter_tropic) = dummy_date ;
%     SM_zscore_ERA_tropical(counter_tropic) = volumetric_soil_water_1_zscore_fire_safe(i,:) ;    
%     counter_tropic = counter_tropic + 1 ; 
%     else
%     end
% 
% 
%     if dummy_lat > 40
%     SM_zscore_omginput_boreal(counter_boreal) = SM_zscore_omginput_fire_safe(i,:) ;
%     VOD_zscore_omginput_boreal(counter_boreal) = VOD_zscore_omginput_fire_safe(i,:) ;
%     FWI_zscore_omginput_boreal(counter_boreal) = FWI_zscore_fire_safe_array(i,:) ;
%     Burn_date_safe_array_boreal(counter_boreal) = dummy_date ;
%     SM_zscore_ERA_boreal(counter_boreal) = volumetric_soil_water_1_zscore_fire_safe(i,:) ;
%     counter_boreal= counter_boreal + 1 ; 
%     else
%     end
% 
% i
% end
% 
% 
% 
% Burn_date_minmax_month = (min(Burn_date_safe_array):calmonths(1):max(Burn_date_safe_array))' ; 
% Burn_date_minmax_year = (min(Burn_date_safe_array):calyears(1):max(Burn_date_safe_array))' ; 
% 
% 
% SM_zscore_omginput_boreal_y = NaN(length(Burn_date_minmax_year),1) ;
% SM_zscore_omginput_tropical_y = NaN(length(Burn_date_minmax_year),1) ;
% VOD_zscore_omginput_boreal_y = NaN(length(Burn_date_minmax_year),1) ;
% VOD_zscore_omginput_tropical_y = NaN(length(Burn_date_minmax_year),1) ;
% FWI_zscore_omginput_boreal_y = NaN(length(Burn_date_minmax_year),1) ;
% FWI_zscore_omginput_tropical_y = NaN(length(Burn_date_minmax_year),1) ;
% SM_zscore_ERA_boreal_y = NaN(length(Burn_date_minmax_year),1) ;
% SM_zscore_ERA_tropical_y = NaN(length(Burn_date_minmax_year),1) ;
% 
% 
% [yvecm, mvecm, dvecm] = ymd(Burn_date_minmax_month) ; 
% [yvecburndate_boreal, mvecburndate_boreal, dvecburndate_boreal] = ymd(Burn_date_safe_array_boreal) ; 
% [yvecburndate_tropical, mvecburndate_tropical, dvecburndate_tropical] = ymd(Burn_date_safe_array_tropical) ; 
% [yvecy, mvecy, dvecy] = ymd(Burn_date_minmax_year) ; 
% 
% 
% 
% 
% for i = 1:length(Burn_date_minmax_year)
% 
%     dummy_date = Burn_date_minmax_year(i,:) ;
%     [y m d]= ymd(dummy_date) ;
%     finda = find(y == yvecy) ;
% 
%     % boreal
%     SM_zscore_omginput_boreal_y(finda,:)  = mean(SM_zscore_omginput_boreal(y == yvecburndate_boreal),'omitnan') ; 
%     VOD_zscore_omginput_boreal_y(finda,:) = mean(VOD_zscore_omginput_boreal(y == yvecburndate_boreal),'omitnan') ; 
%     FWI_zscore_omginput_boreal_y(finda,:) = mean(FWI_zscore_omginput_boreal(y == yvecburndate_boreal),'omitnan') ;  
%     SM_zscore_ERA_boreal_y(finda,:)  = mean(SM_zscore_ERA_boreal(y == yvecburndate_boreal),'omitnan') ; 
% 
% 
%     % % tropical
%     SM_zscore_omginput_tropical_y(finda,:)  = mean(SM_zscore_omginput_tropical(y == yvecburndate_tropical),'omitnan') ; 
%     VOD_zscore_omginput_tropical_y(finda,:) = mean(VOD_zscore_omginput_tropical(y == yvecburndate_tropical),'omitnan') ;   
%     FWI_zscore_omginput_tropical_y(finda,:) = mean(FWI_zscore_omginput_tropical(y == yvecburndate_tropical),'omitnan') ;  
%     SM_zscore_ERA_tropical_y(finda,:)  = mean(SM_zscore_ERA_tropical(y == yvecburndate_tropical),'omitnan') ;   
% 
% 
% 
%     SM_zscore_omginput_boreal_y_all(finda,1:length(SM_zscore_omginput_boreal(y == yvecburndate_boreal)))  = (SM_zscore_omginput_boreal(y == yvecburndate_boreal)) ; 
%     SM_zscore_ERA_boreal_y_all(finda,1:length(SM_zscore_ERA_boreal(y == yvecburndate_boreal)))  = (SM_zscore_ERA_boreal(y == yvecburndate_boreal)) ;     
%     VOD_zscore_omginput_boreal_y_all(finda,1:length(VOD_zscore_omginput_boreal(y == yvecburndate_boreal))) = (VOD_zscore_omginput_boreal(y == yvecburndate_boreal)) ; 
%     FWI_zscore_omginput_borealy(finda,1:length(FWI_zscore_omginput_boreal(y == yvecburndate_boreal))) = (FWI_zscore_omginput_boreal(y == yvecburndate_boreal)) ; 
% 
%     % tropical
%     SM_zscore_omginput_tropical_y_all(finda,1:length(SM_zscore_omginput_tropical(y == yvecburndate_tropical)))  = (SM_zscore_omginput_tropical(y == yvecburndate_tropical)) ; 
%     SM_zscore_ERA_tropical_y_all(finda,1:length(SM_zscore_ERA_tropical(y == yvecburndate_tropical)))  = (SM_zscore_ERA_tropical(y == yvecburndate_tropical)) ;    
%     VOD_zscore_omginput_tropical_y_all(finda,1:length(VOD_zscore_omginput_tropical(y == yvecburndate_tropical))) = (VOD_zscore_omginput_tropical(y == yvecburndate_tropical)) ;   
%     FWI_zscore_omginput_tropical_y_all(finda,1:length(FWI_zscore_omginput_tropical(y == yvecburndate_tropical))) = (FWI_zscore_omginput_tropical(y == yvecburndate_tropical)) ; 
% 
% 
% 
% i
% end
% 
% 
% 
% 
% 
% SM_zscore_omginput_boreal_y_all(SM_zscore_omginput_boreal_y_all == 0) = NaN ; 
% VOD_zscore_omginput_boreal_y_all(VOD_zscore_omginput_boreal_y_all == 0) = NaN ; 
% SM_zscore_omginput_tropical_y_all(SM_zscore_omginput_tropical_y_all == 0) = NaN ; 
% VOD_zscore_omginput_tropical_y_all (VOD_zscore_omginput_tropical_y_all == 0) = NaN ; 
% FWI_zscore_omginput_borealy(FWI_zscore_omginput_borealy == 0) = NaN ; 
% FWI_zscore_omginput_tropical_y (FWI_zscore_omginput_tropical_y == 0) = NaN ; 
% SM_zscore_ERA_boreal_y_all(SM_zscore_ERA_boreal_y_all == 0) = NaN ; 
% SM_zscore_ERA_tropical_y_all(SM_zscore_ERA_tropical_y_all == 0) = NaN ; 
% 
% 
% %%%%%%%% SM %%%%%%%%%%% 
% 
% stacked_data = [SM_zscore_omginput_boreal_y SM_zscore_omginput_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ,'grouped') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% yticks([-2:0.5:0.5]) ;
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([-2 0.5])
% legend('boreal','tropics','location','southeast')
% ylabel('Average SM Z-score [-]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_SM_zscore_relm','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_SM_zscore_relm','jpg')
% close 
% 
% %%%%%%%%%%%% SM ERA  %%%%%%%%%%%
% 
% stacked_data = [SM_zscore_ERA_boreal_y SM_zscore_ERA_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ,'grouped') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% yticks([-2:0.5:1]) ;
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([-2 1])
% legend('boreal','tropics','location','southeast')
% ylabel('Average SM Z-score [-]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_SM_ERA_zscore_relm','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_SM_ERA_zscore_relm','jpg')
% close 
% 
% 
% %%%%%%% VOD %%%%%%%%%%%  
% stacked_data = [VOD_zscore_omginput_boreal_y VOD_zscore_omginput_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ,'grouped') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
%  yticks([-0.8:0.4:0.8]) ;
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([-0.8 0.8])
% legend('boreal','tropics','location','southeast')
% ylabel('Average VOD Z-score [-]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_VOD_zscore_relm','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_VOD_zscore_relm','jpg')
% close 
% 
% 
% 
% 
% %%%%%%%%%%%%%  FWI %%%%%%%%%%%%%%%%%%%%5
% 
% 
% stacked_data = [FWI_zscore_omginput_boreal_y FWI_zscore_omginput_tropical_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ,'grouped') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
%  yticks([-1:0.5:2]) ;
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([-1 2])
% legend('boreal','tropics','location','southeast')
% ylabel('Average FWI Z-score [-]')
% fontsize(Fig_Panel,18,'points')
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_FWI_zscore','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\SM_and_VOD\Annual_FWI_zscore','jpg')
% close 
% 



%% Same annual aggregation but add west and east as a category

% care this is only for burned pixels, not the full area

clear 

cd('F:\projects\peat_fire_emissions\data\SM_retrieval')
load('SM_zscore_omginput_fire_safe_14_d_fill.mat')
load('VOD_zscore_omginput_fire_safe_14_d_fill.mat')
load('volumetric_soil_water_1_zscore_fire_safe.mat')

load('F:\MODIS\MCD_peat\processed\FWI_zscore_fire_safe_array_25.mat')

load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput25') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput25') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_Era125') ; 
load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_Era125') ; 

load('F:\koeppen_geiger\processed\Gfed_500_biomes') ; 
load('F:\MODIS\MCD_peat\processed\Burn_date_safe_array_25.mat')

load("F:\MODIS\MCD_peat\processed\EASE_lat_safe_array_25.mat")
load("F:\MODIS\MCD_peat\processed\EASE_lon_safe_array_25.mat")




SM_zscore_omginput_boreal_west = NaN(200000,1) ; 
SM_zscore_omginput_tropical_west = NaN(200000,1) ; 
SM_zscore_ERA_boreal_west = NaN(200000,1) ; 
SM_zscore_ERA_tropical_west = NaN(200000,1) ; 
VOD_zscore_omginput_boreal_west = NaN(200000,1) ; 
VOD_zscore_omginput_tropical_west = NaN(200000,1) ; 
FWI_zscore_omginput_tropical_west = NaN(200000,1) ; 
FWI_zscore_omginput_boreal_west = NaN(200000,1) ; 


SM_zscore_omginput_boreal_east = NaN(200000,1) ; 
SM_zscore_omginput_tropical_east = NaN(200000,1) ; 
SM_zscore_ERA_boreal_east = NaN(200000,1) ; 
SM_zscore_ERA_tropical_east = NaN(200000,1) ; 
VOD_zscore_omginput_boreal_east = NaN(200000,1) ; 
VOD_zscore_omginput_tropical_east = NaN(200000,1) ; 
FWI_zscore_omginput_tropical_east = NaN(200000,1) ; 
FWI_zscore_omginput_boreal_east = NaN(200000,1) ; 


BA_boreal_west =  NaN(200000,1) ; 
BA_tropical_west =  NaN(200000,1) ; 
BA_boreal_east =  NaN(200000,1) ; 
BA_tropical_east =  NaN(200000,1) ; 


Burn_date_safe_array_boreal_east = NaT(200000,1) ; 
Burn_date_safe_array_tropical_east = NaT(200000,1) ; 
Burn_date_safe_array_boreal_west = NaT(200000,1) ; 
Burn_date_safe_array_tropical_west = NaT(200000,1) ; 




counter_tropic_west = 1 ; 
counter_boreal_west = 1 ; 
counter_tropic_east = 1 ; 
counter_boreal_east = 1 ; 



for i = 1:length(Emissions_sum_Mg_omginput)

     dummy_class = Gfed_500_biomes(i,:) ; 
     dummy_date = Burn_date_safe_array(i,:) ; 
     dummy_lat = EASE_lat_safe_array(i,:) ; 
     dummy_lon = EASE_lon_safe_array(i,:) ;

     istropical =   dummy_lat < 40 && dummy_lat > -20 ; 
     isboreal =    dummy_lat > 40  ;      
     iswest = dummy_lon < -30 ; 


    % select one peat depth depending on class
    if istropical & iswest

    SM_zscore_omginput_tropical_west(counter_tropic_west) = SM_zscore_omginput_fire_safe(i,:) ;
    VOD_zscore_omginput_tropical_west(counter_tropic_west) = VOD_zscore_omginput_fire_safe(i,:) ;
    FWI_zscore_omginput_tropical_west(counter_tropic_west) = FWI_zscore_fire_safe_array(i,:) ;
    Burn_date_safe_array_tropical_west(counter_tropic_west) = dummy_date ;
    SM_zscore_ERA_tropical_west(counter_tropic_west) = volumetric_soil_water_1_zscore_fire_safe(i,:) ; 
    BA_tropical_west(counter_tropic_west) = Emissions_sum_Hug_Mg_omginput(i,:) ;     
    counter_tropic_west = counter_tropic_west + 1 ; 
    else
    end

  
    if istropical & ~iswest
    SM_zscore_omginput_tropical_east(counter_tropic_east) = SM_zscore_omginput_fire_safe(i,:) ;
    VOD_zscore_omginput_tropical_east(counter_tropic_east) = VOD_zscore_omginput_fire_safe(i,:) ;
    FWI_zscore_omginput_tropical_east(counter_tropic_east) = FWI_zscore_fire_safe_array(i,:) ;
    Burn_date_safe_array_tropical_east(counter_tropic_east) = dummy_date ;
    SM_zscore_ERA_tropical_east(counter_tropic_east) = volumetric_soil_water_1_zscore_fire_safe(i,:) ;  
    BA_tropical_east(counter_tropic_east) = Emissions_sum_Hug_Mg_omginput(i,:) ;  
    counter_tropic_east = counter_tropic_east + 1 ; 
    else
    end
 

    if isboreal & iswest

    SM_zscore_omginput_boreal_west(counter_tropic_west) = SM_zscore_omginput_fire_safe(i,:) ;
    VOD_zscore_omginput_boreal_west(counter_tropic_west) = VOD_zscore_omginput_fire_safe(i,:) ;
    FWI_zscore_omginput_boreal_west(counter_tropic_west) = FWI_zscore_fire_safe_array(i,:) ;
    Burn_date_safe_array_boreal_west(counter_tropic_west) = dummy_date ;
    SM_zscore_ERA_boreal_west(counter_tropic_west) = volumetric_soil_water_1_zscore_fire_safe(i,:) ; 
    BA_boreal_west(counter_tropic_west) = Emissions_sum_Hug_Mg_omginput(i,:) ;  
    counter_tropic_west = counter_tropic_west + 1 ; 
    else
    end

  
    if isboreal & ~iswest
    SM_zscore_omginput_boreal_east(counter_tropic_east) = SM_zscore_omginput_fire_safe(i,:) ;
    VOD_zscore_omginput_boreal_east(counter_tropic_east) = VOD_zscore_omginput_fire_safe(i,:) ;
    FWI_zscore_omginput_boreal_east(counter_tropic_east) = FWI_zscore_fire_safe_array(i,:) ;
    Burn_date_safe_array_boreal_east(counter_tropic_east) = dummy_date ;
    SM_zscore_ERA_boreal_east(counter_tropic_east) = volumetric_soil_water_1_zscore_fire_safe(i,:) ;    
    BA_boreal_east(counter_tropic_east) = Emissions_sum_Hug_Mg_omginput(i,:) ;  
    counter_tropic_east = counter_tropic_east + 1 ; 
    else
    end

i
end




save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west','BA_tropical_west')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east','BA_tropical_east')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west','BA_boreal_west')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east','BA_boreal_east')




Burn_date_minmax_month = (min(Burn_date_safe_array):calmonths(1):max(Burn_date_safe_array))' ; 
Burn_date_minmax_year = (min(Burn_date_safe_array):calyears(1):max(Burn_date_safe_array))' ; 


SM_zscore_omginput_boreal_west_y = NaN(length(Burn_date_minmax_year),1) ; 
SM_zscore_omginput_tropical_west_y = NaN(length(Burn_date_minmax_year),1) ; 
SM_zscore_ERA_boreal_west_y = NaN(length(Burn_date_minmax_year),1) ; 
SM_zscore_ERA_tropical_west_y = NaN(length(Burn_date_minmax_year),1) ; 
VOD_zscore_omginput_boreal_west_y = NaN(length(Burn_date_minmax_year),1) ; 
VOD_zscore_omginput_tropical_west_y = NaN(length(Burn_date_minmax_year),1) ; 
FWI_zscore_omginput_tropical_west_y = NaN(length(Burn_date_minmax_year),1) ; 
FWI_zscore_omginput_boreal_west_y = NaN(length(Burn_date_minmax_year),1) ; 

SM_zscore_omginput_boreal_east_y = NaN(length(Burn_date_minmax_year),1) ; 
SM_zscore_omginput_tropical_east_y = NaN(length(Burn_date_minmax_year),1) ; 
SM_zscore_ERA_boreal_east_y = NaN(length(Burn_date_minmax_year),1) ; 
SM_zscore_ERA_tropical_east_y = NaN(length(Burn_date_minmax_year),1) ; 
VOD_zscore_omginput_boreal_east_y = NaN(length(Burn_date_minmax_year),1) ; 
VOD_zscore_omginput_tropical_east_y = NaN(length(Burn_date_minmax_year),1) ; 
FWI_zscore_omginput_tropical_east_y = NaN(length(Burn_date_minmax_year),1) ; 
FWI_zscore_omginput_boreal_east_y = NaN(length(Burn_date_minmax_year),1) ; 

BA_boreal_west_y =  NaN(length(Burn_date_minmax_year),10000) ; 
BA_tropical_west_y =  NaN(length(Burn_date_minmax_year),10000) ; 
BA_boreal_east_y =  NaN(length(Burn_date_minmax_year),10000) ; 
BA_tropical_east_y =  NaN(length(Burn_date_minmax_year),10000) ; 




[yvecm, mvecm, dvecm] = ymd(Burn_date_minmax_month) ; 

[yvecburndate_boreal_east, mvecburndate_boreal_east, dvecburndate_boreal_east] = ymd(Burn_date_safe_array_boreal_east) ; 
[yvecburndate_tropical_east, mvecburndate_tropical_east, dvecburndate_tropical_east] = ymd(Burn_date_safe_array_tropical_east) ; 

[yvecburndate_boreal_west, mvecburndate_boreal_west, dvecburndate_boreal_west] = ymd(Burn_date_safe_array_boreal_west) ; 
[yvecburndate_tropical_west, mvecburndate_tropical_west, dvecburndate_tropical_west] = ymd(Burn_date_safe_array_tropical_west) ; 

[yvecy, mvecy, dvecy] = ymd(Burn_date_minmax_year) ; 



for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = find(y == yvecy) ;

    % boreal
    SM_zscore_omginput_boreal_west_y(finda,:)  = mean(SM_zscore_omginput_boreal_west(y == yvecburndate_boreal_west),'omitnan') ; 
    VOD_zscore_omginput_boreal_west_y(finda,:) = mean(VOD_zscore_omginput_boreal_west(y == yvecburndate_boreal_west),'omitnan') ; 
    FWI_zscore_omginput_boreal_west_y(finda,:) = mean(FWI_zscore_omginput_boreal_west(y == yvecburndate_boreal_west),'omitnan') ;  
    SM_zscore_ERA_boreal_west_y(finda,:)  = mean(SM_zscore_ERA_boreal_west(y == yvecburndate_boreal_west),'omitnan') ; 
    BA_boreal_west_y(finda,1:length(BA_boreal_west(y == yvecburndate_boreal_west) )) = (BA_boreal_west(y == yvecburndate_boreal_west) ) ; 

     
    % % tropical
    SM_zscore_omginput_tropical_west_y(finda,:)  = mean(SM_zscore_omginput_tropical_west(y == yvecburndate_tropical_west),'omitnan') ; 
    VOD_zscore_omginput_tropical_west_y(finda,:) = mean(VOD_zscore_omginput_tropical_west(y == yvecburndate_tropical_west),'omitnan') ;   
    FWI_zscore_omginput_tropical_west_y(finda,:) = mean(FWI_zscore_omginput_tropical_west(y == yvecburndate_tropical_west),'omitnan') ;  
    SM_zscore_ERA_tropical_west_y(finda,:)  = mean(SM_zscore_ERA_tropical_west(y == yvecburndate_tropical_west),'omitnan') ;   
    BA_tropical_west_y(finda,1:length(BA_tropical_west(y == yvecburndate_tropical_west) )) = (BA_tropical_west(y == yvecburndate_tropical_west) ) ; 


    % boreal east
    SM_zscore_omginput_boreal_east_y(finda,:)  = mean(SM_zscore_omginput_boreal_east(y == yvecburndate_boreal_east),'omitnan') ; 
    VOD_zscore_omginput_boreal_east_y(finda,:) = mean(VOD_zscore_omginput_boreal_east(y == yvecburndate_boreal_east),'omitnan') ; 
    FWI_zscore_omginput_boreal_east_y(finda,:) = mean(FWI_zscore_omginput_boreal_east(y == yvecburndate_boreal_east),'omitnan') ;  
    SM_zscore_ERA_boreal_east_y(finda,:)  = mean(SM_zscore_ERA_boreal_east(y == yvecburndate_boreal_east),'omitnan') ; 
    BA_boreal_east_y(finda,1:length(BA_boreal_east(y == yvecburndate_boreal_east) )) = (BA_boreal_east(y == yvecburndate_boreal_east) ) ; 

     
    % % tropical east
    SM_zscore_omginput_tropical_east_y(finda,:)  = mean(SM_zscore_omginput_tropical_east(y == yvecburndate_tropical_east),'omitnan') ; 
    VOD_zscore_omginput_tropical_east_y(finda,:) = mean(VOD_zscore_omginput_tropical_east(y == yvecburndate_tropical_east),'omitnan') ;   
    FWI_zscore_omginput_tropical_east_y(finda,:) = mean(FWI_zscore_omginput_tropical_east(y == yvecburndate_tropical_east),'omitnan') ;  
    SM_zscore_ERA_tropical_east_y(finda,:)  = mean(SM_zscore_ERA_tropical_east(y == yvecburndate_tropical_east),'omitnan') ;   
    BA_tropical_east_y(finda,1:length(BA_tropical_east(y == yvecburndate_tropical_east) )) = (BA_tropical_east(y == yvecburndate_tropical_east) ) ; 


i
end



SM_zscore_omginput_boreal_west_y(SM_zscore_omginput_boreal_west_y == 0) = NaN ; 
VOD_zscore_omginput_boreal_west_y(VOD_zscore_omginput_boreal_west_y == 0) = NaN ; 
FWI_zscore_omginput_boreal_west_y(FWI_zscore_omginput_boreal_west_y == 0) = NaN ; 
SM_zscore_ERA_boreal_west_y (SM_zscore_ERA_boreal_west_y == 0) = NaN ; 

SM_zscore_omginput_tropical_west_y(SM_zscore_omginput_tropical_west_y == 0) = NaN ; 
VOD_zscore_omginput_tropical_west_y (VOD_zscore_omginput_tropical_west_y == 0) = NaN ; 
FWI_zscore_omginput_tropical_west_y(FWI_zscore_omginput_tropical_west_y == 0) = NaN ; 
SM_zscore_ERA_tropical_west_y(SM_zscore_ERA_tropical_west_y == 0) = NaN ; 

SM_zscore_omginput_boreal_east_y(SM_zscore_omginput_boreal_east_y == 0) = NaN ; 
VOD_zscore_omginput_boreal_east_y(VOD_zscore_omginput_boreal_east_y == 0) = NaN ; 
FWI_zscore_omginput_boreal_east_y(FWI_zscore_omginput_boreal_east_y == 0) = NaN ; 
SM_zscore_ERA_boreal_east_y (SM_zscore_ERA_boreal_east_y == 0) = NaN ; 

SM_zscore_omginput_tropical_east_y(SM_zscore_omginput_tropical_east_y == 0) = NaN ; 
VOD_zscore_omginput_tropical_east_y (VOD_zscore_omginput_tropical_east_y == 0) = NaN ; 
FWI_zscore_omginput_tropical_east_y(FWI_zscore_omginput_tropical_east_y == 0) = NaN ; 
SM_zscore_ERA_tropical_east_y(SM_zscore_ERA_tropical_east_y == 0) = NaN ; 


BA_boreal_west_y(BA_boreal_west_y == 0) = NaN ; 
BA_tropical_west_y(BA_tropical_west_y == 0) = NaN ; 
BA_boreal_east_y(BA_boreal_east_y == 0) = NaN ; 
BA_tropical_east_y(BA_tropical_east_y == 0) = NaN ; 


BA_boreal_west_y_sum = sum(~isnan(BA_boreal_west_y),2) ; 
BA_tropical_west_y_sum = sum(~isnan(BA_tropical_west_y),2) ;
BA_boreal_east_y_sum = sum(~isnan(BA_boreal_east_y),2) ;
BA_tropical_east_y_sum = sum(~isnan(BA_tropical_east_y),2) ;

% BA_boreal_west_y_sum = BA_boreal_west_y_sum .*500^2 ./ 10000 ; 
% BA_tropical_west_y_sum = BA_tropical_west_y_sum .*500^2 ./ 10000 ;
% BA_boreal_east_y_sum = BA_boreal_east_y_sum .*500^2 ./ 10000 ;
% BA_tropical_east_y_sum = BA_tropical_east_y_sum .*500^2 ./ 10000 ;


BA_boreal_west_y_emission_sum = sum((BA_boreal_west_y),2,'omitnan') ;%./ 1000  ; 
BA_tropical_west_y_emission_sum = sum((BA_tropical_west_y),2,'omitnan');% ./ 1000 ;
BA_boreal_east_y_emission_sum = sum((BA_boreal_east_y),2,'omitnan');% ./ 1000 ;
BA_tropical_east_y_emission_sum = sum((BA_tropical_east_y),2,'omitnan') ;%./ 1000 ;

% 
% (BA_boreal_west_y_emission_sum ./ 1000)
% 
% BA_tropical_west_y_emission_sum ./ 1000
% 
% plot(Emissions_sum_Hug_Mg_omginput_boreal_y ./ 1000)
% hold on
% plot((BA_boreal_west_y_emission_sum ./ 1000) + (BA_boreal_east_y_emission_sum ./ 1000))


save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y_sum','BA_boreal_west_y_sum')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y_sum','BA_tropical_west_y_sum')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y_sum','BA_boreal_east_y_sum')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y_sum','BA_tropical_east_y_sum')

save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y_emission_sum','BA_boreal_west_y_emission_sum')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y_emission_sum','BA_tropical_west_y_emission_sum')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y_emission_sum','BA_boreal_east_y_emission_sum')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y_emission_sum','BA_tropical_east_y_emission_sum')

save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_west_y','BA_boreal_west_y')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_west_y','BA_tropical_west_y')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_boreal_east_y','BA_boreal_east_y')
save('F:\projects\peat_fire_emissions\data\data_for_panels\BA_tropical_east_y','BA_tropical_east_y')












% 
% 
% 
% stacked_data = [SM_zscore_omginput_boreal_west_y SM_zscore_omginput_boreal_east_y] ; 
% Fig_Panel = figure('units','centimeters','position',[10 2 40 20])  ;
% b1 = bar(Burn_date_minmax_year,stacked_data ,'grouped') ; 
% hold on
% b1(1).FaceColor = col_C;  % bottom stack (blue)
% b1(2).FaceColor = col_X;  % top stack (red)
% 
% yticks([-2:0.5:0.5]) ;
% 
% xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([-2 0.5])
% legend('boreal west','boreal east','location','southeast')
% ylabel('Average SM Z-score [-]')
% fontsize(Fig_Panel,18,'points')
% 
% 
% 
% plot(SM_zscore_omginput_boreal_west_y,BA_boreal_west_y_sum,'o','MarkerFaceColor',col_C,'MarkerSize',20,'MarkerEdgeColor','k')
% hold on
% plot(SM_zscore_omginput_boreal_west_y(9:11),BA_boreal_west_y_sum(9:11),'o','MarkerFaceColor',col_X,'MarkerSize',20,'MarkerEdgeColor','k')
% title('boreal')
% xlim([-1.2 1.2])
% ylim([0 15.5*10^5])
% % curve fit
% [xData, yData] = prepareCurveData( SM_zscore_omginput_boreal_west_y, BA_boreal_west_y_sum );
% ft = fittype( 'exp1' );
% opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
% opts.Display = 'Off';
% [fitresult2, gof2] = fit( xData, yData, ft, opts );
% h = plot( fitresult2,'-k');
% h.LineWidth = 2 ; 
% lgd = legend('2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
% annotation('textbox', [lgd.Position(1) lgd.Position(2)-0.15 lgd.Position(3) lgd.Position(4)], 'String', num2str(gof2.rsquare)) ; 
% ylabel('Total burned area [ha]')
% ylabel('Total burned area [ha]')
% xlabel('average SM z-score [-]')
% 
% 
% 
% figure
% plot(SM_zscore_omginput_boreal_east_y,BA_boreal_east_y_sum,'o','MarkerFaceColor',col_C,'MarkerSize',20,'MarkerEdgeColor','k')
% hold on
% plot(SM_zscore_omginput_boreal_east_y(9:11),BA_boreal_east_y_sum(9:11),'o','MarkerFaceColor',col_X,'MarkerSize',20,'MarkerEdgeColor','k')
% title('boreal')
% xlim([-1.2 1.2])
% ylim([0 15.5*10^5])
% % curve fit
% [xData, yData] = prepareCurveData( SM_zscore_omginput_boreal_east_y, BA_boreal_east_y_sum );
% ft = fittype( 'exp1' );
% opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
% opts.Display = 'Off';
% [fitresult2, gof2] = fit( xData, yData, ft, opts );
% h = plot( fitresult2,'-k');
% h.LineWidth = 2 ; 
% lgd = legend('2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
% annotation('textbox', [lgd.Position(1) lgd.Position(2)-0.15 lgd.Position(3) lgd.Position(4)], 'String', num2str(gof2.rsquare)) ; 
% ylabel('Total burned area [ha]')
% ylabel('Total burned area [ha]')
% xlabel('average SM z-score [-]')
% 
% 
% 
% 
% 
% 



















%% Scatterplot of BA vs emissions maybe color by SM zscore annual
% clear
% 
% 
% 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_y_25') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_boreal_y_25') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_y_25') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Hug_Mg_omginput_tropical_y_25') ; 
% 
% 
% 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Burn_date_minmax_month_25') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Burn_date_minmax_year_25') ; 
% 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_boreal_y_BA_25') ; 
% load('F:\projects\peat_fire_emissions\data\emissions_02\Emissions_sum_Mg_omginput_tropical_y_BA_25') ; 
% 
% 
% % plot(sum(Emissions_sum_Mg_omginput_boreal_y_BA,2,'omitnan')./ 10^6) 
% % hold on
% % plot(sum(BA_boreal_west_y,2,'omitnan')./ 10^6) 
% 
% 
% Emissions_sum_Mg_omginput_boreal_y_BA = sum(~isnan(Emissions_sum_Mg_omginput_boreal_y_BA),2) ; 
% Emissions_sum_Mg_omginput_tropical_y_BA = sum(~isnan(Emissions_sum_Mg_omginput_tropical_y_BA),2) ; 
% 
% 
% Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;
% %%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%
% sub1 = subplot(2,1,1) ; 
% plot(Emissions_sum_Mg_omginput_boreal_y_BA,Emissions_sum_Hug_Mg_omginput_boreal_y ./ 1000,'o','MarkerFaceColor',col_C,'MarkerSize',20)
% hold on
% plot(Emissions_sum_Mg_omginput_boreal_y_BA(9:10),Emissions_sum_Hug_Mg_omginput_boreal_y(9:10) ./ 1000,'o','MarkerFaceColor',col_X,'MarkerSize',20)
% xlabel('Total burned area [ha]')
% ylabel('Fire emissions [kilotonnes]')
% title('boreal')
%  xlim([0 7*10^4])
%  ylim([0 12*10^4])
% 
% % curve fitt
% % [xData, yData] = prepareCurveData( Emissions_sum_Mg_omginput_boreal_y_BA, Emissions_sum_Hug_Mg_omginput_boreal_y ./ 1000 );
% % ft = fittype( 'exp1' );
% % opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
% % opts.Display = 'Off';
% % opts.StartPoint = [3982471.82388957 3.55451324629815e-05];
% % [fitresult, gof] = fit( xData, yData, ft, opts );
% % h = plot( fitresult,'-k');
% % h.LineWidth = 2 ; 
% 
% legend('2015-2022','2023-2024','fitted curve','location','northwest')
% 
% sub2 = subplot(2,1,2) ; 
% plot(Emissions_sum_Mg_omginput_tropical_y_BA,Emissions_sum_Hug_Mg_omginput_tropical_y ./ 1000,'o','MarkerFaceColor',col_C,'MarkerSize',20)
% hold on
% plot(Emissions_sum_Mg_omginput_tropical_y_BA(9:10),Emissions_sum_Hug_Mg_omginput_tropical_y(9:10) ./ 1000,'o','MarkerFaceColor',col_X,'MarkerSize',20)
% xlabel('Total burned area [ha]')
% ylabel('Fire emissions [kilotonnes]')
% title('tropical')
%  xlim([0 7*10^4])
%  ylim([0 12*10^4])
% 
% % curve fit
% % [xData, yData] = prepareCurveData( Emissions_sum_Mg_omginput_tropical_y_BA, Emissions_sum_Hug_Mg_omginput_tropical_y./ 1000 );
% % ft = fittype( 'exp1' );
% % opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
% % opts.Display = 'Off';
% % opts.StartPoint = [3982471.82388957 3.55451324629815e-05];
% % [fitresult, gof] = fit( xData, yData, ft, opts );
% % h = plot( fitresult,'-k');
% % h.LineWidth = 2 ; 
% 
% legend('2015-2022','2023-2024','fitted curve','location','northwest')
% fontsize(Fig_Panel,16,'points')
% 
% 
% 
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_vs_BA_y','svg')
% saveas(Fig_Panel,'F:\projects\peat_fire_emissions\figures\emissions_02\Emissions_vs_BA_y','jpg')
% close 
% 
% 
% 























