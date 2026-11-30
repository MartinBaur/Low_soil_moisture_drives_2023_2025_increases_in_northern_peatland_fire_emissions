%% MJB 26-06-2026 Calculate emissions for 10% peatland pipeline


clear 



%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                          Load data 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



% load look up tables for CC
load('F:\koeppen_geiger\processed\CC_array_GFED500_min')
load('F:\koeppen_geiger\processed\CC_array_GFED500_max')

% load my own cook on the splitting into Stem leaf and grass biomass
load('F:\koeppen_geiger\processed\AGB_stem_leaf_grass_ratio')   ;


% load updated GFED biomes
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Gfed_500_biomes')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Peat_ML_Gfed_500_biomes')   ;


% load AGB

load('F:\ABGCD\ESA_CCI\processed\Peat_ML_MOD_burn_AGB_before_fire_array')
load('F:\ABGCD\ESA_CCI\processed\Peat_ML_MOD_burn_AGB_Spawn_before_fire_array')
load('F:\ABGCD\ESA_CCI\processed\Peat_ML_MOD_burn_BGB_Spawn_before_fire_array')

load('F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_before_fire_array')
load('F:\ABGCD\ESA_CCI\processed\MOD_burn_AGB_Spawn_before_fire_array')
load('F:\ABGCD\ESA_CCI\processed\MOD_burn_BGB_Spawn_before_fire_array')



% load peat thickness and SOC from  Hugelius for peat bulk density clac
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Hugelius_Peatgrids_thickness_cm_before_fire_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Hugelius_SOC_before_fire_array')   ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Hugelius_Peatgrids_thickness_cm_before_fire_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Hugelius_SOC_before_fire_array')   ;


% allso convert to Mg / m³  SOC in hg_per_sqm
Hugelius_Peatgrids_bulkdens_before_fire_array = (Hugelius_SOC_before_fire_array ./ (Hugelius_Peatgrids_thickness_cm_before_fire_array ./ 100)) ./ 10000 ; 
Peat_ML_Hugelius_Peatgrids_bulkdens_before_fire_array = (Peat_ML_Hugelius_SOC_before_fire_array ./ (Peat_ML_Hugelius_Peatgrids_thickness_cm_before_fire_array ./ 100)) ./ 10000 ; 


% load landcover biomes list
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Gfed_500_biomes')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\Peat_ML_Gfed_500_biomes')   ;


% load GFED 500 emissions and fire timing
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_EASE_lat_safe_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_EASE_lon_safe_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_Burn_date_safe_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_Burn_peat_perc_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_AG_ToT_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_BG_ToT_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_BA_array')   ;



% load SM 14d mean also filled with biome mean of no data
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10_PML_Gfed_fill')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\SM_MTDCA2_fire_safe_p10_Gfed_fill')   ;



% load SM from ERA
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\volumetric_soil_water_1_fire_safe')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\volumetric_soil_water_1_fire_safe_PML')   ;


% load fire information 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_peat_burn_peat_perc_array_final')


% load PML fire information
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peart_ML_peat_burn_peat_perc_array_final')



% load biome classes
Biomes_GFED500 = vertcat("Forest boreal", "Sparse boreal forest","Tundra","Forest tropical",...
    "Forest temperate","Temperate mosaic","Shrublands tropical","Shrublands temperate",...
    "Grasslands temperate","Grasslands tropical","Savanna woody","Savanna open",...
    "Croplands tropical", "Croplands temperate", "Croplands boreal","Wetlands","Urban") ; 

CC_class_cols = vertcat("Stem", "CWD","Grass","Fine litter","Leaf","Root") ; 




%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                          start calculation 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                          moisture scalar                                %


% normal
moisture_scalar_omginput = SM_MTDCA2_fire_safe_p10_Gfed_fill ./ 0.45 ; 
moisture_scalar_omginput(moisture_scalar_omginput < 0.1) = 0.1 ; 
moisture_scalar_omginput(moisture_scalar_omginput > 1) = 1 ; 

% PML
moisture_scalar_omginput_PML = SM_MTDCA2_fire_safe_p10_PML_Gfed_fill ./ 0.45 ; 
moisture_scalar_omginput_PML(moisture_scalar_omginput_PML < 0.1) = 0.1 ; 
moisture_scalar_omginput_PML(moisture_scalar_omginput_PML > 1) = 1 ; 

% ERA
moisture_scalar_Era_1 = volumetric_soil_water_1_fire_safe ./ 0.45 ; 
moisture_scalar_Era_1(moisture_scalar_Era_1 < 0.1) = 0.1 ; 
moisture_scalar_Era_1(moisture_scalar_Era_1 > 1) = 1 ; 

% ERA PML
moisture_scalar_Era_1_PML = volumetric_soil_water_1_fire_safe_PML ./ 0.45 ; 
moisture_scalar_Era_1_PML(moisture_scalar_Era_1_PML < 0.1) = 0.1 ; 
moisture_scalar_Era_1_PML(moisture_scalar_Era_1_PML > 1) = 1 ; 



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                          Output arrays                                 %


% normal
Emissions_Mg = NaN(10534261,1) ;
Emissions_Mg_Era1 = NaN(10534261,1) ;
Emissions_Mg_Hug = NaN(10534261,1) ;
Emissions_Mg_Hug_Era1 = NaN(10534261,1) ;

% PML
Emissions_Mg_PML = NaN(10978073,1) ;
Emissions_Mg_Era1_PML = NaN(10978073,1) ;
Emissions_Mg_Hug_PML = NaN(10978073,1) ;
Emissions_Mg_Hug_Era1_PML = NaN(10978073,1) ;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                         Peat percentage filtering                       %

Mean_GFED500_burn_percent = mean(Gfed500_Burn_peat_perc_array) ./ 100 ; 
Mean_MOD_burn_percent = mean(MOD_peat_burn_peat_perc_array) ./ 100 ; 









%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                         start calculation loop  normal                  %


% normal loop
for i = 1:length(MOD_peat_burn_peat_perc_array)


    dummy_class = Gfed_500_biomes(i,:) ; 
    dummy_class_name = Biomes_GFED500(dummy_class) ;

    CC_min_dummy = CC_array_GFED500_min(dummy_class,:) ;
    CC_max_dummy = CC_array_GFED500_max(dummy_class,:) ;

    SM_scalar_dummy_omginput =   moisture_scalar_omginput(i,:) ; 
    SM_scalar_dummy_Era_1 = moisture_scalar_Era_1(i,:) ; 

    CC_actual_omginput = (CC_max_dummy - CC_min_dummy) .* (1-SM_scalar_dummy_omginput) + CC_min_dummy ;  
    CC_actual_Era1 = (CC_max_dummy - CC_min_dummy) .* (1-SM_scalar_dummy_Era_1) + CC_min_dummy ; 


    AGB_dummy = MOD_burn_AGB_before_fire_array(i,:) ;
    AGB_dummy_m2 = AGB_dummy / 10000 ; 
    AGB_Spawn_dummy = MOD_burn_AGB_Spawn_before_fire_array(i,:) ;   

    BGB_Spawn_dummy = MOD_burn_BGB_Spawn_before_fire_array(i,:) ; 

    % no Widyastuti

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


    CC_peat = 0.5 ;% following Baker
 

     mean_BD_Hugelius = Hugelius_Peatgrids_bulkdens_before_fire_array(i,:) ;    

     if isnan(mean_BD_Hugelius)
         mean_BD_Hugelius = 0.06 ; 
     end

     mean_BD_Gfed = 0.06 ;           
     mean_CC = 100 ; 

     cur_peat_percentage_MOD = MOD_peat_burn_peat_perc_array(i,:) ./ 100 ; 

    SOC_burned_GfedBD_omginput   = peat_burn_depth_omginput_selected .* mean_BD_Gfed.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_GfedBD_Era1   = peat_burn_depth_Era1_selected .* mean_BD_Gfed.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_HugBD_omginput   = peat_burn_depth_omginput_selected .* mean_BD_Hugelius.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_HugBD_Era1   = peat_burn_depth_Era1_selected .* mean_BD_Hugelius.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 


    % Amount of AGB burned also in Mg/m² . CC is [-], therefore we still
    % need to multiply by area of 500m^2 DO we need mean percentage of peat
    % in the pixel for scaling aboveground burns? probably not?
    AGB_burned_omginput_Mg =  sum(AGB_separated_m2 .* CC_actual_pools_omginput .*  500^2) ; %.* Mean_MOD_burn_percent) ;     
    AGB_burned_Era1_Mg =  sum(AGB_separated_m2 .* CC_actual_pools_Era1 .*  500^2) ; %.* Mean_MOD_burn_percent) ;     


 
    Emissions_Mg(i,:) = SOC_burned_GfedBD_omginput + AGB_burned_omginput_Mg;  
    Emissions_Mg_Era1(i,:) = SOC_burned_GfedBD_Era1 + AGB_burned_Era1_Mg;     

    Emissions_Mg_Hug(i,:) =  SOC_burned_HugBD_omginput + AGB_burned_omginput_Mg;  
    Emissions_Mg_Hug_Era1(i,:) = SOC_burned_HugBD_Era1 + AGB_burned_Era1_Mg;           


i

end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg','Emissions_Mg','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1','Emissions_Mg_Era1','-v7.3')   ;

save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug','Emissions_Mg_Hug','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1','Emissions_Mg_Hug_Era1','-v7.3')   ;




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                     start calculation loop  PML                         %

% PML loop
for i = 1:length(Peart_ML_peat_burn_peat_perc_array)


    dummy_class = Peat_ML_Gfed_500_biomes(i,:) ; 
    dummy_class_name = Biomes_GFED500(dummy_class) ;

    CC_min_dummy = CC_array_GFED500_min(dummy_class,:) ;
    CC_max_dummy = CC_array_GFED500_max(dummy_class,:) ;

    SM_scalar_dummy_omginput_PML =   moisture_scalar_omginput_PML(i,:) ; 
    SM_scalar_dummy_Era_1_PML = moisture_scalar_Era_1_PML(i,:) ; 

    CC_actual_omginput = (CC_max_dummy - CC_min_dummy) .* (1-SM_scalar_dummy_omginput_PML) + CC_min_dummy ;  
    CC_actual_Era1 = (CC_max_dummy - CC_min_dummy) .* (1-SM_scalar_dummy_Era_1_PML) + CC_min_dummy ; 


    AGB_dummy = Peat_ML_MOD_burn_AGB_before_fire_array(i,:) ;
    AGB_dummy_m2 = AGB_dummy / 10000 ; 
    AGB_Spawn_dummy = Peat_ML_MOD_burn_AGB_Spawn_before_fire_array(i,:) ;   

    BGB_Spawn_dummy = Peat_ML_MOD_burn_BGB_Spawn_before_fire_array(i,:) ; 

    % no Widyastuti

    % separate AGB into Stem vs leaf
    AGB_ratio_dummy = AGB_stem_leaf_grass_ratio(dummy_class,:) ; 
    AGB_separated_m2 = AGB_dummy_m2 .* AGB_ratio_dummy ; 
    AGB_Spawn_separated = AGB_Spawn_dummy .* AGB_ratio_dummy ; 


    % apply correct CC factors
    CC_actual_pools_omginput =   CC_actual_omginput(:,[1 2 5]) ;  
    CC_actual_pools_Era1 =   CC_actual_Era1(:,[1 2 5]) ;     

    % burn depth soil/peat following Van Wees for tropics
    Peat_burn_depth_omginput_tropic_PML = (-51 .* SM_scalar_dummy_omginput_PML + 57) ./100 ;
    Peat_burn_depth_Era1_tropic_PML = (-51 .* SM_scalar_dummy_Era_1_PML + 57) ./100 ;

    Peat_burn_depth_omginput_boreal_PML = (-20 .* SM_scalar_dummy_omginput_PML + 20) ./100 ;  
    Peat_burn_depth_Era1_boreal_PML = (-20 .* SM_scalar_dummy_Era_1_PML + 20) ./100 ; 




    % select one peat depth depending on class
    if dummy_class == 4 || dummy_class == 7 || (dummy_class >= 10 && dummy_class <= 13)

        peat_burn_depth_omginput_selected = Peat_burn_depth_omginput_tropic_PML ;
        peat_burn_depth_Era1_selected = Peat_burn_depth_Era1_tropic_PML ;        

    else
  
        peat_burn_depth_omginput_selected = Peat_burn_depth_omginput_boreal_PML ;
        peat_burn_depth_Era1_selected = Peat_burn_depth_Era1_boreal_PML ;        

    end


    CC_peat = 0.5 ;% following Baker
 

     mean_BD_Hugelius = Peat_ML_Hugelius_Peatgrids_bulkdens_before_fire_array(i,:) ;    

     if isnan(mean_BD_Hugelius)
         mean_BD_Hugelius = 0.06 ; 
     end

     mean_BD_Gfed = 0.06 ;           
     mean_CC = 100 ; 

     cur_peat_percentage_MOD = Peart_ML_peat_burn_peat_perc_array(i,:) ./ 100 ; 

    SOC_burned_GfedBD_omginput   = peat_burn_depth_omginput_selected .* mean_BD_Gfed.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_GfedBD_Era1   = peat_burn_depth_Era1_selected .* mean_BD_Gfed.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_HugBD_omginput   = peat_burn_depth_omginput_selected .* mean_BD_Hugelius.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 
    SOC_burned_HugBD_Era1   = peat_burn_depth_Era1_selected .* mean_BD_Hugelius.*  (mean_CC/100) .* 500^2 .* CC_peat .* cur_peat_percentage_MOD ; 


    % Amount of AGB burned also in Mg/m² . CC is [-], therefore we still
    % need to multiply by area of 500m^2 DO we need mean percentage of peat
    % in the pixel for scaling aboveground burns? probably not?
    AGB_burned_omginput_Mg =  sum(AGB_separated_m2 .* CC_actual_pools_omginput .*  500^2) ; %.* Mean_MOD_burn_percent) ;     
    AGB_burned_Era1_Mg =  sum(AGB_separated_m2 .* CC_actual_pools_Era1 .*  500^2) ; %.* Mean_MOD_burn_percent) ;     


 
    Emissions_Mg_PML(i,:) = SOC_burned_GfedBD_omginput + AGB_burned_omginput_Mg;  
    Emissions_Mg_Era1_PML(i,:) = SOC_burned_GfedBD_Era1 + AGB_burned_Era1_Mg;     

    Emissions_Mg_Hug_PML(i,:) =  SOC_burned_HugBD_omginput + AGB_burned_omginput_Mg;  
    Emissions_Mg_Hug_Era1_PML(i,:) = SOC_burned_HugBD_Era1 + AGB_burned_Era1_Mg;           


i

end





save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_PML','Emissions_Mg_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1_PML','Emissions_Mg_Era1_PML','-v7.3')   ;

save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_PML','Emissions_Mg_Hug_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1_PML','Emissions_Mg_Hug_Era1_PML','-v7.3')   ;







%% now aggregate to year and spatially etc.
% maybe not split but just use ancil vectors for spatial subsets? Only
% process a certain peat percentage .. lets say 20% 


clear

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1_PML')   ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1')   ;


% load fire information 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_peat_burn_peat_perc_array_final')
% load PML fire information
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peart_ML_peat_burn_peat_perc_array_final')


% load locations
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final')


Burn_date_safe_array = datetime(Burn_date_safe_array) ; 
% aggregate all to year normal peat
Burn_date_minmax_year = (min(Burn_date_safe_array):calyears(1):max(Burn_date_safe_array))' ; 
[yvecy, mvecy, dvecy] = ymd(Burn_date_safe_array) ; 



Emissions_Mg(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Era1(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_Era1(MOD_peat_burn_peat_perc_array < 20) = NaN ; 


for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = (y == yvecy) ;
  

    % all
    Emissions_sum_Mg_y(i,:) = sum(Emissions_Mg(finda,:) ) ; 
    Emissions_sum_Mg_Hug_y(i,:) = sum(Emissions_Mg_Hug(finda,:) ) ; 
    Emissions_sum_Mg_Era_y(i,:) = sum(Emissions_Mg_Era1(finda,:) ) ; 
    Emissions_sum_Mg_Hug_Era_y(i,:) = sum(Emissions_Mg_Hug_Era1(finda,:) ) ; 

    % here without sum so we know BA
    BA_sum_y(i,:) =  sum(finda & ~isnan(Emissions_Mg_Hug)) ; 

    
i
end

save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_y','Emissions_sum_Mg_y','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_Hug_y','Emissions_sum_Mg_Hug_y','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_Era_y','Emissions_sum_Mg_Era_y','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_Hug_Era_y','Emissions_sum_Mg_Hug_Era_y','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_sum_y','BA_sum_y','-v7.3')   ;


% PML

% aggregate all to year normal peat
Burn_date_minmax_year = (min(Peat_ML_Burn_date_safe_array_final):calyears(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yvecy, mvecy, dvecy] = ymd(Peat_ML_Burn_date_safe_array_final) ; 


Emissions_Mg_PML(Peart_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Era1_PML(Peart_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_PML(Peart_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_Era1_PML(Peart_ML_peat_burn_peat_perc_array < 20) = NaN ; 

for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = (y == yvecy) ;
    finda_short = finda ; 
    finda_short(~finda_short) = [] ; 

    % all
    Emissions_sum_Mg_y_PML(i,:) = sum(Emissions_Mg_PML(finda,:) ) ; 
    Emissions_sum_Mg_Hug_y_PML(i,:) = sum(Emissions_Mg_Hug_PML(finda,:) ) ; 
    Emissions_sum_Mg_Era_y_PML(i,:) = sum(Emissions_Mg_Era1_PML(finda,:) ) ; 
    Emissions_sum_Mg_Hug_Era_y_PML(i,:) = sum(Emissions_Mg_Hug_Era1_PML(finda,:) ) ; 

    % here without sum so we know BA
    BA_sum_y_PML(i,:) =  sum(finda & ~isnan(Emissions_Mg_Hug_PML)) ; 


i
end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_y_PML','Emissions_sum_Mg_y_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_Hug_y_PML','Emissions_sum_Mg_Hug_y_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_Era_y_PML','Emissions_sum_Mg_Era_y_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_sum_Mg_Hug_Era_y_PML','Emissions_sum_Mg_Hug_Era_y_PML','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_sum_y_PML','BA_sum_y_PML','-v7.3')   ;



% GFED 5000
% load GFED 500 emissions and fire timing
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_EASE_lat_safe_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_EASE_lon_safe_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_Burn_date_safe_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_Burn_peat_perc_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_AG_ToT_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_BG_ToT_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Gfed500_BA_array')   ;

GFED_500_emissions = Gfed500_AG_ToT_array + Gfed500_BG_ToT_array ; 
Gfed500_Burn_date_safe_array = datetime(Gfed500_Burn_date_safe_array(:,3),...
    Gfed500_Burn_date_safe_array(:,2),Gfed500_Burn_date_safe_array(:,1)) ; 
% aggregate all to year normal peat
Burn_date_minmax_year = (min(Gfed500_Burn_date_safe_array):calyears(1):max(Gfed500_Burn_date_safe_array))' ; 
[yvecy, mvecy, dvecy] = ymd(Gfed500_Burn_date_safe_array) ; 


% important only use emissions for more than 20% peatland
GFED_500_emissions(Gfed500_Burn_peat_perc_array < 20) = NaN ; 


mask_boreal = Gfed500_EASE_lat_safe_array > 40 ; 
mask_tropical  = Gfed500_EASE_lat_safe_array < 40 & Gfed500_EASE_lat_safe_array > -20 ; 

GFED_500_emissions_boreal = GFED_500_emissions(mask_boreal) ; 
GFED_500_emissions_tropical = GFED_500_emissions(mask_tropical) ; 

[yvecyboreal, ~, ~] = ymd(Gfed500_Burn_date_safe_array(mask_boreal)) ; 
[yvecytropical, ~, ~] = ymd(Gfed500_Burn_date_safe_array(mask_tropical)) ; 

for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = (y == yvecy) ;
    findboreal = (y == yvecyboreal) ;
    findtropical = (y == yvecytropical) ;

    % all
    GFED_500_Emissions_sum_y(i,:) = sum(GFED_500_emissions(finda,:),'omitnan' ) ; 
    GFED_500_Emissions_boreal_sum_y(i,:) = sum(GFED_500_emissions_boreal(findboreal,:),'omitnan' ) ;
    GFED_500_Emissions_tropical_sum_y(i,:) = sum(GFED_500_emissions_tropical(findtropical,:),'omitnan' ) ;   

    % here without sum so we know BA
    BA_sum_Gfed500(i,:) = sum(finda & ~isnan(GFED_500_emissions),'omitnan') ; 

    
i
end


save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_sum_y','GFED_500_Emissions_sum_y','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_sum_Gfed500','BA_sum_Gfed500','-v7.3')   ;

save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_boreal_sum_y','GFED_500_Emissions_boreal_sum_y','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_tropical_sum_y','GFED_500_Emissions_tropical_sum_y','-v7.3')   ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_boreal_sum_y')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_tropical_sum_y')   ;






%% GFED separate into boreal and tropical









%% now do spatial aggregation and then annual aggregation 
clear

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1_PML')   ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1')   ;


% load fire information 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_peat_burn_peat_perc_array_final')
% load PML fire information
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_peat_burn_peat_perc_array_final')


% load locations
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final')

Burn_date_safe_array = datetime(Burn_date_safe_array) ; 




%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% filter for percent peat
% histogram(MOD_peat_burn_peat_perc_array)
% histogram(Peart_ML_peat_burn_peat_perc_array_final)


Emissions_Mg_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Era1_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_Era1_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 

Emissions_Mg(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Era1(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_Era1(MOD_peat_burn_peat_perc_array < 20) = NaN ; 





%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%






mask_boreal_PML = Peat_ML_MOD_lat_safe_array > 40 ; 
mask_tropical_PML = Peat_ML_MOD_lat_safe_array < 40 & Peat_ML_MOD_lat_safe_array > -20 ; 
mask_boreal = MOD_lat_safe_array > 40 ; 
mask_tropical = MOD_lat_safe_array < 40 & MOD_lat_safe_array > -20 ; 

mask_boreal_west_PML = Peat_ML_MOD_lat_safe_array > 40 &  Peat_ML_MOD_lon_safe_array < -30 ;
mask_boreal_east_PML = Peat_ML_MOD_lat_safe_array > 40 &  Peat_ML_MOD_lon_safe_array > -30 ; 
mask_boreal_west = MOD_lat_safe_array > 40 &  MOD_lon_safe_array < -30 ;
mask_boreal_east = MOD_lat_safe_array > 40 &  MOD_lon_safe_array > -30 ; 


mask_tropical_west_PML = Peat_ML_MOD_lat_safe_array < 40 & Peat_ML_MOD_lat_safe_array > -20  &  Peat_ML_MOD_lon_safe_array < -30 ;
mask_tropical_east_PML = Peat_ML_MOD_lat_safe_array < 40 & Peat_ML_MOD_lat_safe_array > -20  &  Peat_ML_MOD_lon_safe_array > -30 ; 
mask_tropical_west = MOD_lat_safe_array < 40 & MOD_lat_safe_array > -20 & MOD_lon_safe_array < -30 ;
mask_tropical_east = MOD_lat_safe_array < 40 & MOD_lat_safe_array > -20 & MOD_lon_safe_array > -30 ; 




% aggregate to year PML spatial subsets
Burn_date_minmax_year = (min(Peat_ML_Burn_date_safe_array_final):calyears(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yvecyPML, mvecyPML, dvecyPML] = ymd(Peat_ML_Burn_date_safe_array_final) ; 
[yvecy, mvecy, dvecy] = ymd(Burn_date_safe_array) ; 


for i = 1:length(Burn_date_minmax_year)

    dummy_date = Burn_date_minmax_year(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = (y == yvecy) ;
    findaPML = (y == yvecyPML) ;





%boreal
Emissions_Mg_PML_boreal(i,:) = sum(Emissions_Mg_PML(mask_boreal_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Era1_PML_boreal(i,:) = sum(Emissions_Mg_Era1_PML(mask_boreal_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_PML_boreal(i,:) = sum(Emissions_Mg_Hug_PML(mask_boreal_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_PML_boreal(i,:) = sum(Emissions_Mg_Hug_Era1_PML(mask_boreal_PML & findaPML,:),'omitnan') ; 
BA_PML_boreal(i,:) = sum(~isnan(Emissions_Mg_Hug_PML(mask_boreal_PML & findaPML,:)),'omitnan') ; 

Emissions_Mg_boreal(i,:) = sum(Emissions_Mg(mask_boreal & finda,:),'omitnan') ; 
Emissions_Mg_Era1_boreal(i,:) = sum(Emissions_Mg_Era1(mask_boreal & finda,:),'omitnan') ; 
Emissions_Mg_Hug_boreal(i,:) = sum(Emissions_Mg_Hug(mask_boreal & finda,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_boreal(i,:) = sum(Emissions_Mg_Hug_Era1(mask_boreal & finda,:),'omitnan') ;
BA_boreal(i,:) = sum(~isnan(Emissions_Mg_Hug(mask_boreal & finda,:)),'omitnan') ; 


% boreal alternative datasets for variability fiugre
% Emissions_Mg_PML_boreal(i,:) = sum(Emissions_Mg_PML(mask_boreal_PML & findaPML,:),'omitnan') ; 



% tropical
Emissions_Mg_PML_tropical(i,:) = sum(Emissions_Mg_PML(mask_tropical_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Era1_PML_tropical(i,:) = sum(Emissions_Mg_Era1_PML(mask_tropical_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_PML_tropical(i,:) = sum(Emissions_Mg_Hug_PML(mask_tropical_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_PML_tropical(i,:) = sum(Emissions_Mg_Hug_Era1_PML(mask_tropical_PML & findaPML,:),'omitnan') ; 
BA_PML_tropical(i,:) = sum(~isnan(Emissions_Mg_Hug_PML(mask_tropical_PML & findaPML,:)),'omitnan') ; 

Emissions_Mg_tropical(i,:) = sum(Emissions_Mg(mask_tropical & finda,:),'omitnan') ; 
Emissions_Mg_Era1_tropical(i,:) = sum(Emissions_Mg_Era1(mask_tropical & finda,:),'omitnan') ; 
Emissions_Mg_Hug_tropical(i,:) = sum(Emissions_Mg_Hug(mask_tropical & finda,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_tropical(i,:) = sum(Emissions_Mg_Hug_Era1(mask_tropical & finda,:),'omitnan') ;
BA_tropical(i,:) = sum(~isnan(Emissions_Mg_Hug(mask_tropical & finda,:)),'omitnan') ; 



% boreal safe full array 
    % just save as big array without sum

length_safe = sum(mask_boreal_PML & findaPML)  ;
Emissions_Mg_Hug_PML_boreal_array(i,1:length_safe) = (Emissions_Mg_Hug_PML(mask_boreal_PML & findaPML,:) ) ; 
length_safe = sum(mask_tropical_PML & findaPML)  ;
Emissions_Mg_Hug_PML_tropical_array(i,1:length_safe) = (Emissions_Mg_Hug_PML(mask_tropical_PML & findaPML,:) ) ; 


% boreal west 
Emissions_Mg_PML_boreal_west(i,:) = sum(Emissions_Mg_PML(mask_boreal_west_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Era1_PML_boreal_west(i,:) = sum(Emissions_Mg_Era1_PML(mask_boreal_west_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_PML_boreal_west(i,:) = sum(Emissions_Mg_Hug_PML(mask_boreal_west_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_PML_boreal_west(i,:) = sum(Emissions_Mg_Hug_Era1_PML(mask_boreal_west_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_boreal_west(i,:) = sum(Emissions_Mg(mask_boreal_west & finda,:),'omitnan') ; 
Emissions_Mg_Era1_boreal_west(i,:) = sum(Emissions_Mg_Era1(mask_boreal_west & finda,:),'omitnan') ; 
Emissions_Mg_Hug_boreal_west(i,:) = sum(Emissions_Mg_Hug(mask_boreal_west & finda,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_boreal_west(i,:) = sum(Emissions_Mg_Hug_Era1(mask_boreal_west & finda,:),'omitnan') ;
BA_PML_boreal_west(i,:) = sum(~isnan(Emissions_Mg_Hug_PML(mask_boreal_west_PML & findaPML,:)),'omitnan') ; 
BA_boreal_west(i,:) = sum(~isnan(Emissions_Mg_Hug(mask_boreal_west & finda,:)),'omitnan') ; 

% boreal east 
Emissions_Mg_PML_boreal_east(i,:) = sum(Emissions_Mg_PML(mask_boreal_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Era1_PML_boreal_east(i,:) = sum(Emissions_Mg_Era1_PML(mask_boreal_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_PML_boreal_east(i,:) = sum(Emissions_Mg_Hug_PML(mask_boreal_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_PML_boreal_east(i,:) = sum(Emissions_Mg_Hug_Era1_PML(mask_boreal_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_boreal_east(i,:) = sum(Emissions_Mg(mask_boreal_east & finda,:),'omitnan') ; 
Emissions_Mg_Era1_boreal_east(i,:) = sum(Emissions_Mg_Era1(mask_boreal_east & finda,:) ,'omitnan'); 
Emissions_Mg_Hug_boreal_east(i,:) = sum(Emissions_Mg_Hug(mask_boreal_east & finda,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_boreal_east(i,:) = sum(Emissions_Mg_Hug_Era1(mask_boreal_east & finda,:),'omitnan') ;
BA_PML_boreal_east(i,:) = sum(~isnan(Emissions_Mg_Hug_PML(mask_boreal_east_PML & findaPML,:)),'omitnan') ; 
BA_boreal_east(i,:) = sum(~isnan(Emissions_Mg_Hug(mask_boreal_east & finda,:)),'omitnan') ; 

% tropical west 
Emissions_Mg_PML_tropical_west(i,:) = sum(Emissions_Mg_PML(mask_tropical_west_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Era1_PML_tropical_west(i,:) = sum(Emissions_Mg_Era1_PML(mask_tropical_west_PML & findaPML,:) ,'omitnan'); 
Emissions_Mg_Hug_PML_tropical_west(i,:) = sum(Emissions_Mg_Hug_PML(mask_tropical_west_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_PML_tropical_west(i,:) = sum(Emissions_Mg_Hug_Era1_PML(mask_tropical_west_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_tropical_west(i,:) = sum(Emissions_Mg(mask_tropical_west & finda,:),'omitnan') ; 
Emissions_Mg_Era1_tropical_west(i,:) = sum(Emissions_Mg_Era1(mask_tropical_west & finda,:),'omitnan') ; 
Emissions_Mg_Hug_tropical_west(i,:) = sum(Emissions_Mg_Hug(mask_tropical_west & finda,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_tropical_west(i,:) = sum(Emissions_Mg_Hug_Era1(mask_tropical_west & finda,:),'omitnan') ;
BA_PML_tropical_west(i,:) = sum(~isnan(Emissions_Mg_Hug_PML(mask_tropical_west_PML & findaPML,:)),'omitnan') ; 
BA_tropical_west(i,:) = sum(~isnan(Emissions_Mg_Hug(mask_tropical_west & finda,:)),'omitnan') ; 


% tropical east 
Emissions_Mg_PML_tropical_east(i,:) = sum(Emissions_Mg_PML(mask_tropical_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Era1_PML_tropical_east(i,:) = sum(Emissions_Mg_Era1_PML(mask_tropical_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_PML_tropical_east(i,:) = sum(Emissions_Mg_Hug_PML(mask_tropical_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_PML_tropical_east(i,:) = sum(Emissions_Mg_Hug_Era1_PML(mask_tropical_east_PML & findaPML,:),'omitnan') ; 
Emissions_Mg_tropical_east(i,:) = sum(Emissions_Mg(mask_tropical_east & finda,:),'omitnan') ; 
Emissions_Mg_Era1_tropical_east(i,:) = sum(Emissions_Mg_Era1(mask_tropical_east & finda,:),'omitnan') ; 
Emissions_Mg_Hug_tropical_east(i,:) = sum(Emissions_Mg_Hug(mask_tropical_east & finda,:),'omitnan') ; 
Emissions_Mg_Hug_Era1_tropical_east(i,:) = sum(Emissions_Mg_Hug_Era1(mask_tropical_east & finda,:),'omitnan') ;
BA_PML_tropical_east(i,:) = sum(~isnan(Emissions_Mg_Hug_PML(mask_tropical_east_PML & findaPML,:)),'omitnan') ; 
BA_tropical_east(i,:) = sum(~isnan(Emissions_Mg_Hug(mask_tropical_east & finda,:)),'omitnan') ; 


i
end




save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal_array','Emissions_Mg_Hug_PML_boreal_array','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical_array','Emissions_Mg_Hug_PML_tropical_array','-v7.3')   ;



save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal','Emissions_Mg_Hug_PML_boreal','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal_west','Emissions_Mg_Hug_PML_boreal_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal_east','Emissions_Mg_Hug_PML_boreal_east','-v7.3')   ;





% here for variability plot
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_PML_boreal_west','Emissions_Mg_PML_boreal_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_PML_boreal_east','Emissions_Mg_PML_boreal_east','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Era1_PML_boreal_west','Emissions_Mg_Era1_PML_boreal_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Era1_PML_boreal_east','Emissions_Mg_Era1_PML_boreal_east','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_boreal_west','Emissions_Mg_Hug_Era1_PML_boreal_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_boreal_east','Emissions_Mg_Hug_Era1_PML_boreal_east','-v7.3')   ;


save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_boreal','Emissions_Mg_Hug_Era1_PML_boreal','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_tropical','Emissions_Mg_Hug_Era1_PML_tropical','-v7.3')   ;



save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_PML_tropical_west','Emissions_Mg_PML_tropical_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_PML_tropical_east','Emissions_Mg_PML_tropical_east','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Era1_PML_tropical_west','Emissions_Mg_Era1_PML_tropical_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Era1_PML_tropical_east','Emissions_Mg_Era1_PML_tropical_east','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_tropical_west','Emissions_Mg_Hug_Era1_PML_tropical_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_tropical_east','Emissions_Mg_Hug_Era1_PML_tropical_east','-v7.3')   ;




save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical','Emissions_Mg_Hug_PML_tropical','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical_west','Emissions_Mg_Hug_PML_tropical_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical_east','Emissions_Mg_Hug_PML_tropical_east','-v7.3')   ;



save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_tropical_west','Emissions_Mg_Hug_Era1_tropical_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_tropical_east','Emissions_Mg_Hug_Era1_tropical_east','-v7.3')   ;





save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_boreal','BA_PML_boreal','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal','BA_boreal','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_tropical','BA_PML_tropical','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_tropical','BA_tropical','-v7.3')   ;

save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_boreal_west','BA_PML_boreal_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_west','BA_boreal_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_tropical_west','BA_PML_tropical_west','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_tropical_west','BA_tropical_west','-v7.3')   ;

save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_boreal_east','BA_PML_boreal_east','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_east','BA_boreal_east','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_tropical_east','BA_PML_tropical_east','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_tropical_east','BA_tropical_east','-v7.3')   ;






%%%%%%%%%%%%%%%%%%%%%%%%  monthly aggregation %%%%%%%%%%%%%%%%%%%%%%%%%%

Burn_date_minmax_month = (min(Peat_ML_Burn_date_safe_array_final):calmonths(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
% aggregate to year PML spatial subsets
Burn_date_minmax_year = (min(Peat_ML_Burn_date_safe_array_final):calyears(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yvecyPML, mvecyPML, dvecyPML] = ymd(Peat_ML_Burn_date_safe_array_final) ; 
[yvecm, mvecm, dvecm] = ymd(Burn_date_minmax_month) ; 



Burndate_boreal = Peat_ML_Burn_date_safe_array_final(mask_boreal_PML,:) ; 
Burndate_boreal_west = Peat_ML_Burn_date_safe_array_final(mask_boreal_west_PML,:) ; 
Burndate_boreal_east = Peat_ML_Burn_date_safe_array_final(mask_boreal_east_PML,:) ; 

[yvecburndate_boreal, mvecburndate_boreal, dvecburndate_boreal] = ymd(Burndate_boreal) ; 
[yvecburndate_boreal_west, mvecburndate_boreal_west, dvecburndate_boreal_west] = ymd(Burndate_boreal_west) ; 
[yvecburndate_boreal_east, mvecburndate_boreal_east, dvecburndate_boreal_east] = ymd(Burndate_boreal_east) ; 


Emissions_Mg_Hug_PML_boreal_west = Emissions_Mg_Hug_PML(mask_boreal_west_PML) ;
Emissions_Mg_Hug_PML_boreal_east = Emissions_Mg_Hug_PML(mask_boreal_east_PML) ;
Emissions_Mg_Hug_PML_boreal = Emissions_Mg_Hug_PML(mask_boreal_PML) ; 


for i = 1:length(Burn_date_minmax_month)

    dummy_date = Burn_date_minmax_month(i,:) ;
    [y m d]= ymd(dummy_date) ;
    finda = find(y == yvecm & m == mvecm) ;

    % here without sum so we know BA
    BA_boreal_m(finda,1:length(Emissions_Mg_Hug_PML_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) )) = (Emissions_Mg_Hug_PML_boreal(m == mvecburndate_boreal & y == yvecburndate_boreal) ) ; 
    BA_boreal_west_m(finda,1:length(Emissions_Mg_Hug_PML_boreal_west(m == mvecburndate_boreal_west & y == yvecburndate_boreal_west) )) = (Emissions_Mg_Hug_PML_boreal_west(m == mvecburndate_boreal_west & y == yvecburndate_boreal_west) ) ; 
    BA_boreal_east_m(finda,1:length(Emissions_Mg_Hug_PML_boreal_east(m == mvecburndate_boreal_east & y == yvecburndate_boreal_east) )) = (Emissions_Mg_Hug_PML_boreal_east(m == mvecburndate_boreal_east & y == yvecburndate_boreal_east) ) ;

    
    i
end


BA_boreal_m(BA_boreal_m == 0) = NaN ; 
BA_boreal_west_m(BA_boreal_m == 0) = NaN ; 
BA_boreal_east_m(BA_boreal_m == 0) = NaN ; 



save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_m','BA_boreal_m','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_west_m','BA_boreal_west_m','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_east_m','BA_boreal_east_m','-v7.3')   ;











% Emissions_Mg_Hug_PML_boreal - (Emissions_Mg_Hug_PML_boreal_west + Emissions_Mg_Hug_PML_boreal_east)
% 
% plot(Emissions_Mg_Hug_PML_boreal); hold on
% plot(Emissions_Mg_Hug_PML_boreal_west + Emissions_Mg_Hug_PML_boreal_east);
% 
% 
% plot(Emissions_Mg_Hug_PML_tropical); hold on
% plot(Emissions_Mg_Hug_PML_tropical_west + Emissions_Mg_Hug_PML_tropical_east);



%% bin into 2,5 degree for maps
clear

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_PML')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1_PML')   ;

load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Era1')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_emissions\Emissions_Mg_Hug_Era1')   ;


% load fire information 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_peat_burn_peat_perc_array_final')
% load PML fire information
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_peat_burn_peat_perc_array_final')


% load locations
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\MOD_lon_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array_final')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array_final')

Burn_date_safe_array = datetime(Burn_date_safe_array) ; 


lons_2_5 = (-180+1.25):2.5:(180-1.25)   ; 
lons_2_5 = repmat(lons_2_5,[72, 1]) ; 
lats_2_5 = fliplr((-90+1.25):2.5:(90-1.25))   ; 
lats_2_5 = repmat(lats_2_5',[1, 144]) ; 


Emissions_Mg_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Era1_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_Era1_PML(Peat_ML_peat_burn_peat_perc_array < 20) = NaN ; 

Emissions_Mg(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Era1(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug(MOD_peat_burn_peat_perc_array < 20) = NaN ; 
Emissions_Mg_Hug_Era1(MOD_peat_burn_peat_perc_array < 20) = NaN ; 



Emissions_Mg_Hug_2_5_2015_2022 = zeros(72, 144) ; 
Emissions_Mg_Hug_2_5_2023_2025 = zeros(72, 144) ; 
Emissions_Mg_Hug_PML_2_5_2015_2022 = zeros(72, 144) ; 
Emissions_Mg_Hug_PML_2_5_2023_2025 = zeros(72, 144) ; 



%%%%%%%%%%%%% EMissions normal %%%%%%%%%%%%%%%%%%%%%%%
for i = 1:length(Emissions_Mg_Hug)


    dummy_burndate = Burn_date_safe_array(i,:) ; 

    dummy_lat = MOD_lat_safe_array(i,:) ; 
    dummy_lon = MOD_lon_safe_array(i,:) ;    
    
    [~, rowfind] = min(abs(lats_2_5(:,1) - dummy_lat)) ;
    [~, colfind] = min(abs(lons_2_5(1,:) - dummy_lon)) ;


   if ~isnan(Emissions_Mg_Hug(i,:))

     if dummy_burndate > datetime('01-Jan-2023') && dummy_burndate < datetime('01-Jan-2026')

      
       Emissions_Mg_Hug_2_5_2023_2025(rowfind,colfind) =  Emissions_Mg_Hug_2_5_2023_2025(rowfind,colfind) + Emissions_Mg_Hug(i,:) ; 
     
     else
      
       Emissions_Mg_Hug_2_5_2015_2022(rowfind,colfind) =  Emissions_Mg_Hug_2_5_2015_2022(rowfind,colfind) + Emissions_Mg_Hug(i,:) ; 
     
    end

   end


i
end



save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_2_5_2023_2025','Emissions_Mg_Hug_2_5_2023_2025','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_2_5_2015_2022','Emissions_Mg_Hug_2_5_2015_2022','-v7.3')   ;



%%%%%%%%%%%%% EMissions PML %%%%%%%%%%%%%%%%%%%%%%%

for i = 1:length(Emissions_Mg_Hug_PML)


    dummy_burndate = Peat_ML_Burn_date_safe_array_final(i,:) ; 

    dummy_lat = Peat_ML_MOD_lat_safe_array(i,:) ; 
    dummy_lon = Peat_ML_MOD_lon_safe_array(i,:) ;    
    
    [~, rowfind] = min(abs(lats_2_5(:,1) - dummy_lat)) ;
    [~, colfind] = min(abs(lons_2_5(1,:) - dummy_lon)) ;


   if ~isnan(Emissions_Mg_Hug_PML(i,:))

     if dummy_burndate > datetime('01-Jan-2023') && dummy_burndate < datetime('01-Jan-2026')

      
       Emissions_Mg_Hug_PML_2_5_2023_2025(rowfind,colfind) =  Emissions_Mg_Hug_PML_2_5_2023_2025(rowfind,colfind) + Emissions_Mg_Hug_PML(i,:) ; 
     
     else
      
       Emissions_Mg_Hug_PML_2_5_2015_2022(rowfind,colfind) =  Emissions_Mg_Hug_PML_2_5_2015_2022(rowfind,colfind) + Emissions_Mg_Hug_PML(i,:) ; 
     
    end

   end


i
end



save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_2_5_2023_2025','Emissions_Mg_Hug_PML_2_5_2023_2025','-v7.3')   ;
save('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_2_5_2015_2022','Emissions_Mg_Hug_PML_2_5_2015_2022','-v7.3')   ;







%%















































































