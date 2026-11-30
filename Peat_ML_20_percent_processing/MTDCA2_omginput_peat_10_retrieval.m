%%  MJB 08.06.2026 Retrieval of SM for all areas with peatland > 10 %










%% get SMAP row and col for Peat ML

clear

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lon_grid','peat_lon_grid')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_lat_grid','peat_lat_grid')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lat_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_MOD_lon_safe_array')

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\peat_percentage_full_grid','peat_percentage_full_grid')

load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PeatML_EASE9km_matchup_row')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PeatML_EASE9km_matchup_col')


peat_percentage_full_grid(peat_percentage_full_grid < 10) = NaN ; 
ptest = pcolor(peat_lon_grid,peat_lat_grid,peat_percentage_full_grid) ; 
set(ptest, 'EdgeColor', 'none');
hold on
plot(Peat_ML_MOD_lon_safe_array(1:10000),Peat_ML_MOD_lat_safe_array(1:10000),'ro')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_row_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_col_safe_array')


imagesc(peat_percentage_full_grid)
hold on
plot(SMAP_col_full_safe_array(1:10000),SMAP_row_full_safe_array(1:10000),'ro')




Peat_ML_SMAP_row_full_9kmsafe_array = NaN(size(Peat_ML_MOD_lon_safe_array)) ; 
Peat_ML_SMAP_col_full_9kmsafe_array = NaN(size(Peat_ML_MOD_lon_safe_array)) ; 



PeatML_EASE9km_matchup_row = NaN(size(peat_lat_grid)) ; 
PeatML_EASE9km_matchup_col = NaN(size(peat_lat_grid)) ; 

calc lookup matching arrays for peat ml to SMAP

for r = 1:size(peat_lat_grid,1)
    for c =  1:size(peat_lat_grid,2)

        if isnan(peat_percentage_full_grid(r,c)) || peat_percentage_full_grid(r,c) < 9 
            continue
        end

        curlat = peat_lat_grid(r,c) ; 
        curlon = peat_lon_grid(r,c) ;

        [minfind, Ifind] = min( abs(curlat - EASE_2_0_lat_9km(:,1)) + abs(curlon - EASE_2_0_lon_9km(1,:)),[],"all" ) ; 
        [rowfind, colfind] =  ind2sub(size(EASE_2_0_lat_9km),Ifind) ; 


        PeatML_EASE9km_matchup_row(r,c) = rowfind ; 
        PeatML_EASE9km_matchup_col(r,c) = colfind ; 

    end
    r
end



save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PeatML_EASE9km_matchup_row','PeatML_EASE9km_matchup_row','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\PeatML_EASE9km_matchup_col','PeatML_EASE9km_matchup_col','-v7.3')



load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_full_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_safe_array')



for i = 1:size(Peat_ML_MOD_lat_safe_array,1)

currow = SMAP_row_full_safe_array(i,:) ; 
curcol = SMAP_col_full_safe_array(i,:) ; 
currow =   736 ; 
curcol = 818 ; 

    peat_percentage_full_grid(currow,curcol) ; 
    Peat_ML_SMAP_row_full_9kmsafe_array(i,:) = PeatML_EASE9km_matchup_row(currow,curcol) ; 
    Peat_ML_SMAP_col_full_9kmsafe_array(i,:) = PeatML_EASE9km_matchup_col(currow,curcol) ;     


i
end

imagesc(peat_percentage_full_grid)
hold on
plot(curcol,currow,'ro')


save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_row_full_9kmsafe_array','Peat_ML_SMAP_row_full_9kmsafe_array','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_col_full_9kmsafe_array','Peat_ML_SMAP_col_full_9kmsafe_array','-v7.3')





%% prep input data 


clear

% load 
cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
                                                                            
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_col_9km_safe_array_final.mat')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\SMAP_row_9km_safe_array_final.mat')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Burn_date_safe_array_final.mat')

% 
% load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final.mat')
% load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_row_9kmfull_safe_array')
% load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_col_9kmfull_safe_array')
% 


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 



load('SMAP_col_9km_safe_array.mat')
load('SMAP_row_9km_safe_array.mat')



%%%%%%%%%%%%%%%% define the actual pixels we need %%%%%%%%%%%%%%%%%%%%%%%%
SMAP_rowcol_unique =  [SMAP_row_9km_safe_array, SMAP_col_9km_safe_array] ; 
SMAP_rowcol_unique = unique(SMAP_rowcol_unique,'rows') ; 

Peat_ML_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
Peat_ML_rowcol_unique = unique(Peat_ML_rowcol_unique,'rows') ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


cd('E:\MTDCA_V5_2015_2021\9_km')
testinfo = ncinfo("MTDCA_OMEGA_9km_V5.nc") ; 
omega_9km_MTDCA = ncread('MTDCA_OMEGA_9km_V5.nc','omega') ; 
omega_9km_MTDCA = omega_9km_MTDCA' ; 
datetime_SMAP = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;

% prepare loading all SMAP TB inputs V006
cd('F:\SMAP_TBs\V6')
load('SMAPCenterCoordinates9KM.mat')
SMAP_files = string(ls('*SMAP_R192*')) ; 


% 265225 / 5
% RAM_bytes = 53045.*3655 * 8;
% RAM_MB = RAM_bytes / (1024^2);



TBH_array = NaN(size(SMAP_rowcol_unique,1),3655) ; 
TBV_array = NaN(size(SMAP_rowcol_unique,1),3655) ; 
Ts_array = NaN(size(SMAP_rowcol_unique,1),3655) ; 
SM_SCA_array = NaN(size(SMAP_rowcol_unique,1),3655) ; 
clay_array =  NaN(size(SMAP_rowcol_unique,1),3655) ; 
FT_array = NaN(size(SMAP_rowcol_unique,1),3655) ; 
VOD_array =  NaN(size(SMAP_rowcol_unique,1),3655) ; 
omega_array = NaN(size(SMAP_rowcol_unique,1),3655) ; 
porosity_array = NaN(size(SMAP_rowcol_unique,1),1) ; 




for i = 1:length(SMAP_files)

     cur_file = matfile(SMAP_files(i)) ;  
    % no partial load so have to load each layer temporarily
    TB_h_am = cur_file.TB_h_am ; 
    TB_v_am = cur_file.TB_v_am ;     
    TS_h_am = cur_file.LST_am ; 

    SM_am_SCA = cur_file.SM_am ; 
    VOD_am_SCA = cur_file.VOD_am ;

     tday = cur_file.tday ; 
    claycontent = cur_file.claycontent ; 
    FT_am = cur_file.FT_am ; 
     index_date = find(tday == datetime_SMAP) ;
    % porosity = cur_file

    Qflag_am = cur_file.Qflag_am ; 
    SurfFlag = cur_file.SurfFlag ;

    tb_Qflag_v_am = cur_file.tb_Qflag_v_am ; 
    tb_Qflag_h_am = cur_file.tb_Qflag_h_am ;     

    Bit1_SurfFlag = bitget(SurfFlag, 1, 'uint16') ; 
    Bit1_Qflag = bitget(Qflag_am, 1, 'uint16') ; 


         
    for j = 1:size(SMAP_rowcol_unique,1)
  

    % tb_Qflag_v_array(j,index_date)  =  tb_Qflag_v_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    % tb_Qflag_h_array(j,index_date)  =  tb_Qflag_h_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;     
    % Bit1_Qflag_array(j,index_date)  =  Bit1_Qflag(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;     

    TBH_array(j,index_date) =  TB_h_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    TBV_array(j,index_date) =  TB_v_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    Ts_array(j,index_date)  =  TS_h_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    clay_array(j,index_date)  =  claycontent(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    omega_array(j,index_date)  =  omega_9km_MTDCA(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;    
    FT_array(j,index_date)  =  FT_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    SM_SCA_array(j,index_date)  =  SM_am_SCA(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    VOD_array(j,index_date)  =  VOD_am_SCA(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;   
    j ;

    end
   i 
end



% save for processing or continue to retrieval
clay_array = mean(clay_array,2,'omitnan') ; 
omega_array = mean(omega_array,2,'omitnan') ; 




save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\TBH_array25','TBH_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\TBV_array25','TBV_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Ts_array25','Ts_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\clay_array25','clay_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\FT_array25','FT_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SM_SCA_array25','SM_SCA_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\VOD_array25','VOD_array','-v7.3') ; 

% save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\tb_Qflag_v_array25','tb_Qflag_v_array','-v7.3') ; 
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\tb_Qflag_h_array25','tb_Qflag_h_array','-v7.3') ; 
% save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Bit1_Qflag_array25','Bit1_Qflag_array','-v7.3') ; 

save('F:\projects\peat_fire_emissions\data\SM_retrieval\Input2\omega_array25','omega_array','-v7.3') ; 


clear TBH_array TBV_array Ts_array clay_array FT_array SM_SCA_array VOD_array omega_array



%% same input prep but with peat ML


clear



load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final.mat')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_row_9kmfull_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_col_9kmfull_safe_array')


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 


%%%%%%%%%%%%%%%% define the actual pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

Peat_ML_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
Peat_ML_rowcol_unique = unique(Peat_ML_rowcol_unique,'rows') ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



cd('E:\MTDCA_V5_2015_2021\9_km')
testinfo = ncinfo("MTDCA_OMEGA_9km_V5.nc") ; 
omega_9km_MTDCA = ncread('MTDCA_OMEGA_9km_V5.nc','omega') ; 
omega_9km_MTDCA = omega_9km_MTDCA' ; 
datetime_SMAP = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;

% prepare loading all SMAP TB inputs V006
cd('F:\SMAP_TBs\V6')
load('SMAPCenterCoordinates9KM.mat')
SMAP_files = string(ls('*SMAP_R192*')) ; 



Peat_ML_TBH_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_TBV_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_Ts_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_SM_SCA_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_clay_array =  NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_FT_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_VOD_array =  NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_omega_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_ML_porosity_array = NaN(size(Peat_ML_rowcol_unique,1),1) ; 




for i = 1:length(SMAP_files)

     cur_file = matfile(SMAP_files(i)) ;  
    % no partial load so have to load each layer temporarily
    TB_h_am = cur_file.TB_h_am ; 
    TB_v_am = cur_file.TB_v_am ;     
    TS_h_am = cur_file.LST_am ; 

    SM_am_SCA = cur_file.SM_am ; 
    VOD_am_SCA = cur_file.VOD_am ;

     tday = cur_file.tday ; 
    claycontent = cur_file.claycontent ; 
    FT_am = cur_file.FT_am ; 
     index_date = find(tday == datetime_SMAP) ;
    % porosity = cur_file

    Qflag_am = cur_file.Qflag_am ; 
    SurfFlag = cur_file.SurfFlag ;

    tb_Qflag_v_am = cur_file.tb_Qflag_v_am ; 
    tb_Qflag_h_am = cur_file.tb_Qflag_h_am ;     

    Bit1_SurfFlag = bitget(SurfFlag, 1, 'uint16') ; 
    Bit1_Qflag = bitget(Qflag_am, 1, 'uint16') ; 


         
    for j = 1:size(Peat_ML_rowcol_unique,1)
  

    % tb_Qflag_v_array(j,index_date)  =  tb_Qflag_v_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ; 
    % tb_Qflag_h_array(j,index_date)  =  tb_Qflag_h_am(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;     
    % Bit1_Qflag_array(j,index_date)  =  Bit1_Qflag(SMAP_rowcol_unique(j,1),SMAP_rowcol_unique(j,2)) ;     

    Peat_ML_TBH_array(j,index_date) =  TB_h_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_ML_TBV_array(j,index_date) =  TB_v_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_ML_Ts_array(j,index_date)  =  TS_h_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_ML_clay_array(j,index_date)  =  claycontent(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_ML_omega_array(j,index_date)  =  omega_9km_MTDCA(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ;    
    Peat_ML_FT_array(j,index_date)  =  FT_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_ML_SM_SCA_array(j,index_date)  =  SM_am_SCA(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_ML_VOD_array(j,index_date)  =  VOD_am_SCA(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ;   
    j ;

    end
   i 
end



% save for processing or continue to retrieval
Peat_ML_clay_array = mean(Peat_ML_clay_array,2,'omitnan') ; 
Peat_ML_omega_array = mean(Peat_ML_omega_array,2,'omitnan') ; 



save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_TBH_array25','Peat_ML_TBH_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_TBV_array25','Peat_ML_TBV_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_Ts_array25','Peat_ML_Ts_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_clay_array25','Peat_ML_clay_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_FT_array25','Peat_ML_FT_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_SM_SCA_array25','Peat_ML_SM_SCA_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_VOD_array25','Peat_ML_VOD_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\SM_retrieval\Input2\Peat_ML_omega_array25','Peat_ML_omega_array','-v7.3') ; 






%% start with retrieval




clear


load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\TBH_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\TBV_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Ts_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\clay_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\FT_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SM_SCA_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\VOD_array25') ; 
load('F:\projects\peat_fire_emissions\data\SM_retrieval\Input2\omega_array25') ; 

% this can be set to work with peatland. maybe just set and see if it
% affects results
porosity_val = 0.8 ; 
freq = 1.414                                                              ; 
Iangle = 40                                                               ; 
h = 0.1                                                                   ;


Nr = size(TBV_array,1)                                                    ; 
Nd = size(TBV_array,2)                                                    ; 

% pre allocate arrays for output
kr      =   NaN(Nr,Nd)                                                    ;
gamr    =   NaN(Nr,Nd)                                                    ;
omgr    =   NaN(Nr,Nd)                                                    ;
% Failr   =   false(Nr,Nd)                                                  ;
datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;



kr      =  ones(Nr,Nd,'single')*(-999)                      ;
gamr      =  ones(Nr,Nd,'single')*(-999)                      ;
omgr      =  ones(Nr,Nd,'single')*(-999)                      ;


% optional code to flag and NaN TBS during problematic times, based on
% qualflags for TBS and Freeze Thaw
TBV_array(FT_array == 1) = NaN ; 
TBH_array(FT_array == 1) = NaN ; 

TBV_array(isnan(SM_SCA_array)) = NaN ; 
TBH_array(isnan(SM_SCA_array)) = NaN ; 
clear SM_SCA_array



%%%%%%%%%%%%%%%%%%%  run retrieval %%%%%%%%%%%%%%%%%%%%%%
cd('F:\Matlab_Code\peat_fire_emission\SM_VOD_retrieval')

parfor ir = 1 : Nr 

   

[kr(ir,:),gamr(ir,:),omgr(ir,:),~] = f_Pixel_Constant_omega_2ovps(datetime_SMAP_10y, ...
 TBV_array(ir,:),TBH_array(ir,:),Ts_array(ir,:),clay_array(ir),porosity_val,h,Iangle,freq)   ;


ir

end 

%%%%%%%%%%%%%%%%%%%  run retrieval %%%%%%%%%%%%%%%%%%%%%%




save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/kr3_noflag','kr','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/gamr3_noflag','gamr','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/omgr3_noflag','omgr','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/SMAP_rowcol_unique','SMAP_rowcol_unique','-v7.3')



datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
porosity_val = 0.8 ; 
freq = 1.414                                                              ; 
Iangle = 40                                                               ; 
h = 0.1                                                                   ;


mvr3 = NaN(size(kr)) ; 
cd('F:\Matlab_Code\peat_fire_emission\SM_VOD_retrieval')

for i = 1:size(kr,1)

if isnan( clay_array(i))
    continue
end

       [kn,kna] = f_mironov(freq, 0, clay_array(i))                               ;
         kn = real(kn)                                                   ;
   [kx,kxa] = f_mironov(freq,porosity_val,clay_array(i))                      ;
         kx = real(kx)                                                   ;
        krr = kr(i,:)                                                    ;
krr(krr<kn) = kn                                                         ;
krr(krr>kx) = kx                                                         ;

% Look-Up Table for Dielectric Conversion
         mv = 0 : 1e-4 :    porosity_val                                 ;
         kv = f_mironov(freq,mv,clay_array(i))                                ;
         kv = real(kv)                                                   ;

     mvr3(i,:) = interp1(kv,mv,krr)                                         ;



end

mvr3(mvr3 < 0.001) = NaN ; 

save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/mvr3_noflag','mvr3','-v7.3')









%% retrieval for peat ML (Peat ML is the original resolution, so best to use)




clear


load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_TBH_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_TBV_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_Ts_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_clay_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_FT_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_SM_SCA_array25') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_ML_VOD_array25') ; 
load('F:\projects\peat_fire_emissions\data\SM_retrieval\Input2\Peat_ML_omega_array25') ; 




% load 2025 data and attach to existing inputs

load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_SM_v6_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_TBH_v6_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_TBV_v6_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_TS_v6_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_v6_2024_2025_datetimes.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_FT_v6_2024_2025.mat")


% attach 
Peat_ML_TBH_array = cat(2, Peat_ML_TBH_array , SMAP_TBH_v6_2024_2025(:,2:end)) ; 
Peat_ML_TBV_array = cat(2, Peat_ML_TBV_array , SMAP_TBV_v6_2024_2025(:,2:end)) ; 
Peat_ML_Ts_array = cat(2, Peat_ML_Ts_array , SMAP_TS_v6_2024_2025(:,2:end)) ; 
Peat_ML_SM_SCA_array = cat(2, Peat_ML_SM_SCA_array , SMAP_SM_v6_2024_2025(:,2:end)) ; 
Peat_ML_FT_array = cat(2, Peat_ML_FT_array , SMAP_FT_v6_2024_2025(:,2:end)) ; 




% this can be set to work with peatland. maybe just set and see if it
% affects results
porosity_val = 0.8 ; 
freq = 1.414                                                              ; 
Iangle = 40                                                               ; 
h = 0.1                                                                   ;


Nr = size(Peat_ML_TBV_array,1)                                                    ; 
Nd = size(Peat_ML_TBV_array,2)                                                    ; 

% pre allocate arrays for output
kr_Peat_ML      =   NaN(Nr,Nd)                                                    ;
gamr_Peat_ML    =   NaN(Nr,Nd)                                                    ;
omgr_Peat_ML    =   NaN(Nr,Nd)                                                    ;
% Failr   =   false(Nr,Nd)                                                  ;
datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
datetime_SMAP_11y = cat(2,datetime_SMAP_10y,SMAP_v6_2024_2025_datetimes(2:end)) ; 



kr_Peat_ML      =  ones(Nr,Nd,'single')*(-999)                      ;
gamr_Peat_ML      =  ones(Nr,Nd,'single')*(-999)                      ;
omgr_Peat_ML      =  ones(Nr,Nd,'single')*(-999)                      ;


% optional code to flag and NaN TBS during problematic times, based on
% qualflags for TBS and Freeze Thaw
Peat_ML_TBV_array(Peat_ML_FT_array == 1) = NaN ; 
Peat_ML_TBH_array(Peat_ML_FT_array == 1) = NaN ; 

Peat_ML_TBV_array(isnan(Peat_ML_SM_SCA_array)) = NaN ; 
Peat_ML_TBH_array(isnan(Peat_ML_SM_SCA_array)) = NaN ; 
clear Peat_ML_SM_SCA_array



%%%%%%%%%%%%%%%%%%%  run retrieval %%%%%%%%%%%%%%%%%%%%%%
cd('F:\Matlab_Code\peat_fire_emission\SM_VOD_retrieval')

parfor ir = 1 : Nr 

   

[kr_Peat_ML(ir,:),gamr_Peat_ML(ir,:),omgr_Peat_ML(ir,:),~] = f_Pixel_Constant_omega_2ovps(datetime_SMAP_11y, ...
 Peat_ML_TBV_array(ir,:),Peat_ML_TBH_array(ir,:),Peat_ML_Ts_array(ir,:),Peat_ML_clay_array(ir),porosity_val,h,Iangle,freq)   ;


ir

end 

%%%%%%%%%%%%%%%%%%%  run retrieval %%%%%%%%%%%%%%%%%%%%%%





save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/kr3_Peat_ML','kr_Peat_ML','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/gamr3_Peat_ML','gamr_Peat_ML','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/omgr3_Peat_ML','omgr_Peat_ML','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/Peat_ML_rowcol_unique','Peat_ML_rowcol_unique','-v7.3')




datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
porosity_val = 0.8 ; 
freq = 1.414                                                              ; 
Iangle = 40                                                               ; 
h = 0.1                                                                   ;


mvr3_Peat_ML = NaN(size(kr_Peat_ML)) ; 
cd('F:\Matlab_Code\peat_fire_emission\SM_VOD_retrieval')

for i = 1:size(kr_Peat_ML,1)

if isnan( Peat_ML_clay_array(i))
    continue
end

       [kn,kna] = f_mironov(freq, 0, Peat_ML_clay_array(i))                               ;
         kn = real(kn)                                                   ;
   [kx,kxa] = f_mironov(freq,porosity_val,Peat_ML_clay_array(i))                      ;
         kx = real(kx)                                                   ;
        krr = kr_Peat_ML(i,:)                                                    ;
krr(krr<kn) = kn                                                         ;
krr(krr>kx) = kx                                                         ;

% Look-Up Table for Dielectric Conversion
         mv = 0 : 1e-4 :    porosity_val                                 ;
         kv = f_mironov(freq,mv,Peat_ML_clay_array(i))                                ;
         kv = real(kv)                                                   ;

     mvr3_Peat_ML(i,:) = interp1(kv,mv,krr)                                         ;



end

mvr3_Peat_ML(mvr3_Peat_ML < 0.001) = NaN ; 

save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/mvr3_Peat_ML','mvr3_Peat_ML','-v7.3')








%% retrieval for all pixels with 20% or more peatland coverage 
clear




cd('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data')
load('Peat_ML_Burn_date_safe_array_final.mat')
load("Peat_ML_SMAP_col_9kmfull_safe_array.mat")
load("Peat_ML_SMAP_row_9kmfull_safe_array.mat")
load("Peat_ML_row_safe_array_final.mat")
load("Peat_ML_col_safe_array_final.mat")
load('Peat_ML_lat_safe_array_final')
load('Peat_ML_lon_safe_array_final')



SMAP_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
[SMAP_rowcol_unique ,iaunique, icunique]= unique(SMAP_rowcol_unique,'rows') ; 
SMAP_latlon_unique =  [EASE_2_0_lat_9km(SMAP_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,SMAP_rowcol_unique(:,2))'] ; 



load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final.mat')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_row_9kmfull_safe_array')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_SMAP_col_9kmfull_safe_array')


load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 


%%%%%%%%%%%%%%%% define the actual pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

% Peat_ML_rowcol_unique =  [Peat_ML_SMAP_row_9kmfull_safe_array, Peat_ML_SMAP_col_9kmfull_safe_array] ; 
% Peat_ML_rowcol_unique = unique(Peat_ML_rowcol_unique,'rows') ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%% define all >= 20% pixels we need %%%%%%%%%%%%%%%%%%%%%%%%

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




cd('E:\MTDCA_V5_2015_2021\9_km')
testinfo = ncinfo("MTDCA_OMEGA_9km_V5.nc") ; 
omega_9km_MTDCA = ncread('MTDCA_OMEGA_9km_V5.nc','omega') ; 
omega_9km_MTDCA = omega_9km_MTDCA' ; 
datetime_SMAP = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;

% prepare loading all SMAP TB inputs V006
cd('F:\SMAP_TBs\V6')
load('SMAPCenterCoordinates9KM.mat')
SMAP_files = string(ls('*SMAP_R192*')) ; 


Peat_20_TBH_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_TBV_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_Ts_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_SM_SCA_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_clay_array =  NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_FT_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_VOD_array =  NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_omega_array = NaN(size(Peat_ML_rowcol_unique,1),3655) ; 
Peat_20_porosity_array = NaN(size(Peat_ML_rowcol_unique,1),1) ; 


for i = 1:length(SMAP_files)

     cur_file = matfile(SMAP_files(i)) ;  
    % no partial load so have to load each layer temporarily
    TB_h_am = cur_file.TB_h_am ; 
    TB_v_am = cur_file.TB_v_am ;     
    TS_h_am = cur_file.LST_am ; 

    SM_am_SCA = cur_file.SM_am ; 
    VOD_am_SCA = cur_file.VOD_am ;

     tday = cur_file.tday ; 
    claycontent = cur_file.claycontent ; 
    FT_am = cur_file.FT_am ; 
     index_date = find(tday == datetime_SMAP) ;
    % porosity = cur_file

    Qflag_am = cur_file.Qflag_am ; 
    SurfFlag = cur_file.SurfFlag ;

    tb_Qflag_v_am = cur_file.tb_Qflag_v_am ; 
    tb_Qflag_h_am = cur_file.tb_Qflag_h_am ;     

    Bit1_SurfFlag = bitget(SurfFlag, 1, 'uint16') ; 
    Bit1_Qflag = bitget(Qflag_am, 1, 'uint16') ; 
       
    for j = 1:size(Peat_ML_rowcol_unique,1)
  

    Peat_20_TBH_array(j,index_date) =  TB_h_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_20_TBV_array(j,index_date) =  TB_v_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_20_Ts_array(j,index_date)  =  TS_h_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_20_clay_array(j,index_date)  =  claycontent(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_20_omega_array(j,index_date)  =  omega_9km_MTDCA(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ;    
    Peat_20_FT_array(j,index_date)  =  FT_am(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_20_SM_SCA_array(j,index_date)  =  SM_am_SCA(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ; 
    Peat_20_VOD_array(j,index_date)  =  VOD_am_SCA(Peat_ML_rowcol_unique(j,1),Peat_ML_rowcol_unique(j,2)) ;   
    j ;

    end
   i 
end



% save for processing or continue to retrieval
Peat_20_clay_array = mean(Peat_20_clay_array,2,'omitnan') ; 
Peat_20_omega_array = mean(Peat_20_omega_array,2,'omitnan') ; 



save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_TBH_array','Peat_20_TBH_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_TBV_array','Peat_20_TBV_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_Ts_array','Peat_20_Ts_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_clay_array','Peat_20_clay_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_FT_array','Peat_20_FT_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_SM_SCA_array','Peat_20_SM_SCA_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_VOD_array','Peat_20_VOD_array','-v7.3') ; 
save('F:\projects\peat_fire_emissions\data\SM_retrieval\Input2\Peat_20_omega_array','Peat_20_omega_array','-v7.3') ; 




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% start retrieval %%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear

load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_TBH_array') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_TBV_array') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_Ts_array') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_clay_array') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_FT_array') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_SM_SCA_array') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\Peat_20_VOD_array') ; 
load('F:\projects\peat_fire_emissions\data\SM_retrieval\Input2\Peat_20_omega_array') ; 





% load 2025 data and attach to existing inputs

load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_SM_v6_allpeat_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_TBH_v6_allpeat_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_TBV_v6_allpeat_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_TS_v6_allpeat_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_v6_allpeat_2024_2025_datetimes.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_FT_v6_allpeat_2024_2025.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\Input_SM\SMAP_v6_2024_2025_datetimes.mat")

% attach 
Peat_20_TBH_array = cat(2, Peat_20_TBH_array , SMAP_TBH_v6_allpeat_2024_2025(:,2:end)) ; 
Peat_20_TBV_array = cat(2, Peat_20_TBV_array , SMAP_TBV_v6_allpeat_2024_2025(:,2:end)) ; 
Peat_20_Ts_array = cat(2, Peat_20_Ts_array , SMAP_TS_v6_allpeat_2024_2025(:,2:end)) ; 
Peat_20_SM_SCA_array = cat(2, Peat_20_SM_SCA_array , SMAP_SM_v6_allpeat_2024_2025(:,2:end)) ; 
Peat_20_FT_array = cat(2, Peat_20_FT_array , SMAP_FT_v6_allpeat_2024_2025(:,2:end)) ; 







% this can be set to work with peatland. maybe just set and see if it
% affects results
porosity_val = 0.8 ; 
freq = 1.414                                                              ; 
Iangle = 40                                                               ; 
h = 0.1                                                                   ;


Nr = size(Peat_20_TBV_array,1)                                                    ; 
Nd = size(Peat_20_TBV_array,2)                                                    ; 

% pre allocate arrays for output
kr_Peat_20      =   NaN(Nr,Nd)                                                    ;
gamr_Peat_20    =   NaN(Nr,Nd)                                                    ;
omgr_Peat_20    =   NaN(Nr,Nd)                                                    ;
% Failr   =   false(Nr,Nd)                                                  ;
datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
datetime_SMAP_11y = cat(2,datetime_SMAP_10y,SMAP_v6_2024_2025_datetimes(2:end)) ; 



kr_Peat_20      =  ones(Nr,Nd,'single')*(-999)                      ;
gamr_Peat_20      =  ones(Nr,Nd,'single')*(-999)                      ;
omgr_Peat_20      =  ones(Nr,Nd,'single')*(-999)                      ;


% optional code to flag and NaN TBS during problematic times, based on
% qualflags for TBS and Freeze Thaw
Peat_20_TBV_array(Peat_20_FT_array == 1) = NaN ; 
Peat_20_TBH_array(Peat_20_FT_array == 1) = NaN ; 

Peat_20_TBV_array(isnan(Peat_20_SM_SCA_array)) = NaN ; 
Peat_20_TBH_array(isnan(Peat_20_SM_SCA_array)) = NaN ; 
clear Peat_20_SM_SCA_array



%%%%%%%%%%%%%%%%%%%  run retrieval %%%%%%%%%%%%%%%%%%%%%%
cd('F:\Matlab_Code\peat_fire_emission\SM_VOD_retrieval')

parfor ir = 1 : Nr 

   

[kr_Peat_20(ir,:),gamr_Peat_20(ir,:),omgr_Peat_20(ir,:),~] = f_Pixel_Constant_omega_2ovps(datetime_SMAP_11y, ...
 Peat_20_TBV_array(ir,:),Peat_20_TBH_array(ir,:),Peat_20_Ts_array(ir,:),Peat_20_clay_array(ir),porosity_val,h,Iangle,freq)   ;


ir

end 

%%%%%%%%%%%%%%%%%%%  run retrieval %%%%%%%%%%%%%%%%%%%%%%



save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/kr3_Peat_20','kr_Peat_20','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/gamr3_Peat_20','gamr_Peat_20','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/omgr3_Peat_20','omgr_Peat_20','-v7.3')
save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/Peat_20_rowcol_unique','Peat_20_rowcol_unique','-v7.3')

Peat_20_rowcol_unique = Peat_ML_rowcol_unique ; 

datetime_SMAP_10y = datetime('31-Mar-2015'):days(1):datetime('01-Apr-2025') ;
porosity_val = 0.8 ; 
freq = 1.414                                                              ; 
Iangle = 40                                                               ; 
h = 0.1                                                                   ;


mvr3_Peat_20 = NaN(size(kr_Peat_20)) ; 
cd('F:\Matlab_Code\peat_fire_emission\SM_VOD_retrieval')

for i = 1:size(kr_Peat_20,1)

if isnan( Peat_20_clay_array(i))
    continue
end

       [kn,kna] = f_mironov(freq, 0, Peat_20_clay_array(i))                               ;
         kn = real(kn)                                                   ;
   [kx,kxa] = f_mironov(freq,porosity_val,Peat_20_clay_array(i))                      ;
         kx = real(kx)                                                   ;
        krr = kr_Peat_20(i,:)                                                    ;
krr(krr<kn) = kn                                                         ;
krr(krr>kx) = kx                                                         ;

% Look-Up Table for Dielectric Conversion
         mv = 0 : 1e-4 :    porosity_val                                 ;
         kv = f_mironov(freq,mv,Peat_20_clay_array(i))                                ;
         kv = real(kv)                                                   ;

     mvr3_Peat_20(i,:) = interp1(kv,mv,krr)                                         ;


i
end

mvr3_Peat_20(mvr3_Peat_20 < 0.001) = NaN ; 

save('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/mvr3_Peat_20','mvr3_Peat_20','-v7.3')















