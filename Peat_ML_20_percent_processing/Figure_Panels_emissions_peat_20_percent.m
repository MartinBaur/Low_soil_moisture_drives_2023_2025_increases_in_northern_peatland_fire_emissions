%% MJB 16-07-2026 plot results for 10-20% peat aggregation 
clear

set(0, 'DefaultAxesFontSize',16)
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

load("F:\projects\peat_fire_emissions\data\emissions_02\Burn_date_minmax_year_25.mat")




%% load plotting data


load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_2_5_2023_2025')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_2_5_2015_2022')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal_west')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal_east')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical_west')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical_east')   ;


load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_PML_boreal_west')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_PML_boreal_east')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Era1_PML_boreal_west')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Era1_PML_boreal_east')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_boreal_west')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_Era1_PML_boreal_east')   ;





load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_boreal','BA_PML_boreal')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_tropical','BA_PML_tropical')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_west','BA_boreal_west')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_tropical_west','BA_tropical_west')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_boreal_east','BA_PML_boreal_east')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_tropical_east','BA_PML_tropical_east')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_PML_boreal_west','BA_PML_boreal_west')   ;


load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_sum_y')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_sum_Gfed500')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_boreal_sum_y')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_tropical_sum_y')   ;




%%%% climate anomalies %%%%
load("F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM\mvr3_Peat_20_monthly_zscore.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\FWI\FWI_monthly_zscore.mat")
load('F:\projects\peat_fire_emissions\data_peatML_10percent\ERA5\ERA_5_T2M_monthly_zscore') ; 



%%%% Emissions binned 2.5 degrees %%%%
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_2_5_2023_2025')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_2_5_2015_2022')   ;



load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_boreal_east.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_boreal.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_boreal_west.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_tropical_east.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_tropical.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_SM_monthly_zscore_tropical_west.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_boreal_east.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_boreal.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_boreal_west.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_tropical_east.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_tropical.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\FWI_monthly_zscore_tropical_west.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_boreal_sum_y.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_sum_y.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\GFED_500_Emissions_tropical_sum_y.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_boreal_east.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_boreal.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_boreal_west.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_tropical_east.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_tropical.mat")
load("F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\mvr3_monthly_zscore_tropical_west.mat")



load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_boreal') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_tropical') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_boreal_west') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_boreal_east') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_tropical_west') ; 
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_monthly_zscore_tropical_east') ; 


load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_boreal')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_tropical')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_boreal_west')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_boreal_east')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_tropical_west')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\ERA_5_T2M_annual_maxmonth_tropical_east')





load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')
load("F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat")
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')

%%%% load GFAS %%%%

GFAS_PeatML20 = readtable('F:\GFAS\processed_JSS\GFAS_PeatML20_northern_tropical_monthly_2003_2025.csv');

yearslist = 2015:2025 ;
for year = 1:11
curyear = yearslist(year) ; 
GFAS_PeatML20_emissions_annual(year,1) = sum(GFAS_PeatML20.north_kgC(GFAS_PeatML20.year == curyear)) ; 
GFAS_PeatML20_emissions_annual(year,2) = sum(GFAS_PeatML20.tropical_kgC(GFAS_PeatML20.year == curyear)) ; 

end
% convert units
GFAS_PeatML20_emissions_annual = GFAS_PeatML20_emissions_annual ./ 10^9 ;


%%%%%%


%%%%%%%  anomalies into spatial bins %%%%%

datetimes_23_25_FWI_index = FWI_datetime_2015_2025 >=  datetime('01-Jan-2023') &  FWI_datetime_2015_2025 <=  datetime('31-Dec-2025') ; 
datetimes_23_25_SMAP_index = datetime_SMAP_11y >=  datetime('01-Jan-2023') &  datetime_SMAP_11y <=  datetime('31-Dec-2025') ; 



FWI_monthly_zscore_23_25 = mean(FWI_monthly_zscore(:,datetimes_23_25_FWI_index),2,'omitnan') ; 
FWI_monthly_zscore_15_22 = mean(FWI_monthly_zscore(:,~datetimes_23_25_FWI_index),2,'omitnan') ; 
SM_monthly_zscore_23_25 = mean(mvr3_Peat_20_monthly_zscore(:,datetimes_23_25_SMAP_index),2,'omitnan') ; 
SM_monthly_zscore_15_22 = mean(mvr3_Peat_20_monthly_zscore(:,~datetimes_23_25_SMAP_index),2,'omitnan') ; 

ERA_SM_monthly_zscore_23_25 = mean(mvr3_Peat_20_monthly_zscore(:,datetimes_23_25_SMAP_index),2,'omitnan') ; 
ERA_SM_monthly_zscore_15_22 = mean(mvr3_Peat_20_monthly_zscore(:,~datetimes_23_25_SMAP_index),2,'omitnan') ; 




% ERA_5_T2M_monthly_zscore


FWI_monthly_zscore_23_25_map = NaN(1624,3856) ; 
FWI_monthly_zscore_15_22_map = NaN(1624,3856) ; 
SM_monthly_zscore_23_25_map = NaN(1624,3856) ; 
SM_monthly_zscore_15_22_map = NaN(1624,3856) ; 


%%%%%%%%%%%%%%%% define 20 % rowcols %%%%%%%%%%%%%%

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%





for i = 1:size(FWI_monthly_zscore_23_25,1)

    dummy_SMAP_row = peat_20_row(i,:) ; 
    dummy_SMAP_col = peat_20_col(i,:) ; 

    FWI_monthly_zscore_23_25_map(dummy_SMAP_row,dummy_SMAP_col) = FWI_monthly_zscore_23_25(i,:) ; 
    FWI_monthly_zscore_15_22_map(dummy_SMAP_row,dummy_SMAP_col) = FWI_monthly_zscore_15_22(i,:) ; 
    SM_monthly_zscore_23_25_map(dummy_SMAP_row,dummy_SMAP_col) =  SM_monthly_zscore_23_25(i,:) ; 
    SM_monthly_zscore_15_22_map(dummy_SMAP_row,dummy_SMAP_col) =  SM_monthly_zscore_15_22(i,:) ; 

    % ERA?


i

end


SM_monthly_zscore_15_22_map(SM_monthly_zscore_15_22_map < -1.5 | SM_monthly_zscore_15_22_map > 1.5) = NaN ; 
SM_monthly_zscore_23_25_map(SM_monthly_zscore_23_25_map < -1.5 | SM_monthly_zscore_23_25_map > 1.5) = NaN ; 
FWI_monthly_zscore_23_25_map(FWI_monthly_zscore_23_25_map < -1.5 | FWI_monthly_zscore_23_25_map > 1.5) = NaN ; 
FWI_monthly_zscore_15_22_map(FWI_monthly_zscore_15_22_map < -1.5 | FWI_monthly_zscore_15_22_map > 1.5) = NaN ; 



[SM_zscore_boreal_15_22_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_15_22_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 
[SM_zscore_boreal_23_25_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_23_25_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 

[SM_zscore_tropical_15_22_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_15_22_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 
[SM_zscore_tropical_23_25_pdf,xi] = ksdensity(reshape(SM_monthly_zscore_23_25_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 

[FWI_zscore_boreal_15_22_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_15_22_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 
[FWI_zscore_boreal_23_25_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_23_25_map(EASE_2_0_lat_9km > 40),1,[]),linspace(-2.0,2.0,100)) ; 

[FWI_zscore_tropical_15_22_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_15_22_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 
[FWI_zscore_tropical_23_25_pdf,xi] = ksdensity(reshape(FWI_monthly_zscore_23_25_map(EASE_2_0_lat_9km < 40 & EASE_2_0_lat_9km > -20),1,[]),linspace(-2.0,2.0,100)) ; 
















%% Panel 1 emissions and BA


Fig_Panel = figure('units','centimeters','position',[5 2 20 30])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
sub2 = subplot(3,1,2) ; 
stacked_data = [Emissions_Mg_Hug_PML_boreal Emissions_Mg_Hug_PML_tropical] ; 
percent_boreal_of_total = Emissions_Mg_Hug_PML_boreal ./ (Emissions_Mg_Hug_PML_boreal + Emissions_Mg_Hug_PML_tropical) ; 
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
 ylim([0 600])
xtickangle( sub2 , 35 )
% legend('Northern','Tropics','location','northwest')
legend('Tropics','Northern','location','northwest')

ylabel('Fire emissions [TgC]')


%%%%%%%%%%%%%%%%%%% Sub 2 BA boreal tropical diff   %%%%%%%%%%%%%%%%%%%

% Panel 1 Burned area
sub1 = subplot(3,1,1) ; 


stacked_data_BA = [BA_PML_boreal  BA_PML_tropical] ; 
% times 500m² then to ha?
stacked_data_BA = stacked_data_BA.*500^2 ./ 10000 ./ 10^6 ; 
stacked_data_BA = fliplr(stacked_data_BA) ; 

b2 = bar(Burn_date_minmax_year,stacked_data_BA  ,'stacked') ; 
hold on
b2(1).FaceColor = col_X;  % bottom stack (blue)
b2(2).FaceColor = col_C;  % top stack (red)
ylim([0 14])
% percent_boreal_of_total2 = stacked_data_BA(:,1) ./ (sum(stacked_data_BA,2)) ; 
% textplot2 = text(Burn_date_minmax_year - days(80),sum(stacked_data_BA,2) + 100000,num2str(round(percent_boreal_of_total2 .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
% ylim([0 15*10^4])
xtickangle( sub1 , 35 )
% legend('Northern','Tropics','location','northwest')
legend('Tropics','Northern','location','northwest')
ylabel('Burned area [million ha]')


%%%%%%%%%%%%%%%%%%% Sub 3 Emissions permutations boreal %%%%%%%%%%%%%%%%%%%
Burn_date_minmax_year_02 = (datetime('01-Jan-2015'):days(365):datetime('01-Jan-2025'))' ; 
sub3 = subplot(3,1,3) ; 
l1 = plot(Burn_date_minmax_year_02,Emissions_Mg_Hug_PML_boreal ./ 10^6 ,'-o','Color',col_C,'LineWidth',2) ; 
hold on
l2 = plot(Burn_date_minmax_year_02,(Emissions_Mg_PML_boreal_west + Emissions_Mg_PML_boreal_east) ./ 10^6 ,'-o','Color',col_L,'LineWidth',2) ; 
l3 = plot(Burn_date_minmax_year_02,(Emissions_Mg_Hug_Era1_PML_boreal_west + Emissions_Mg_Hug_Era1_PML_boreal_east) ./ 10^6 ,'-o','Color',col_K,'LineWidth',2) ; 
l4 = plot(Burn_date_minmax_year_02,(Emissions_Mg_Era1_PML_boreal_west + Emissions_Mg_Era1_PML_boreal_east) ./ 10^6 ,'-o','Color',col_T,'LineWidth',2) ; 
l5 = plot(Burn_date_minmax_year_02(1:8),GFED_500_Emissions_boreal_sum_y(1:8) ./ 10^6 ,'-o','Color',col_B,'LineWidth',2) ; 
l6 = plot(Burn_date_minmax_year_02,GFAS_PeatML20_emissions_annual(:,1),'-o','Color',col_S,'LineWidth',2) ; 


% ylim(sub3,[0 5*10^4])
ylim(sub3,[0 600])
xlim(sub3,[datetime('01-Apr-2014') datetime('01-Apr-2025')])
xticks(Burn_date_minmax_year_02)
xticklabels(sub3,num2str(ymd(Burn_date_minmax_year)))
xtickangle( sub3 , 35 )
% xlabel('time')
ylabel('Emissions northern [TgC]')
legend(sub3,'SMAP+BD-corrected','SMAP','ERA5+BD-corrected','ERA5','GFED500','GFAS','','','FontSize',11,'Location','northwest' ,'Box', 'off')

% sub3.Position(1) = (sub1.Position(1) +sub2.Position(1)) / 2 ;
fontsize(Fig_Panel,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.25, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.25, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.25, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 


exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Emissions_Panel_01_BA_03.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Emissions_Panel_01_BA_03.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Emissions_Panel_01_BA_03.png', 'ContentType', 'image');

close





%% Panel 2 SM and FWI anomalies




Fig_Panel = figure('units','centimeters','position',[5 2 40 24])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(2,2,1) ; 
plot(mvr3_monthly_zscore_boreal,BA_PML_boreal .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(mvr3_monthly_zscore_boreal(9:11),BA_PML_boreal(9:11).*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 10])
yticks(0:2.5:10)
% curve fit
[xData, yData] = prepareCurveData( mvr3_monthly_zscore_boreal, BA_PML_boreal.*500^2 ./ 10000 ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1 output1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 
lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.05 lgd1.Position(3)-0.02 lgd1.Position(4)-0.03], 'String', strcat('R^2 = ',num2str(round(gof1.rsquare,2),2))) ; 
ylabel(sub1,'Burned area [million ha]')
 xlabel(sub1,'average SM z-score [-]')
% xlabel(sub1,'')
% xticklabels(sub1,'')


%%%%%%%%%%%%%%%%%%% Sub 2 %%%%%%%%%%%%%%%%
sub3 = subplot(2,2,3) ; 
plot(FWI_monthly_zscore_boreal,BA_PML_boreal .*500^2 ./ 10000./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(FWI_monthly_zscore_boreal(9:11),BA_PML_boreal(9:11) .*500^2 ./ 10000./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 10])
yticks(0:2.5:10)
% curve fit
[xData, yData] = prepareCurveData( FWI_monthly_zscore_boreal, BA_PML_boreal .*500^2 ./ 10000./ 10^6);
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult3, gof3] = fit( xData, yData, ft, opts );
h = plot( fitresult3,'-k');
h.LineWidth = 2 ; 
lgd3 = legend('2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ; 
annt3 = annotation('textbox', [lgd3.Position(1) lgd3.Position(2)-0.05 lgd3.Position(3)-0.02 lgd3.Position(4)-0.03], 'String',strcat('R^2 = ',num2str(round(gof3.rsquare,2),2))) ; 
ylabel(sub3,'Burned area [ millionha]')
xlabel(sub3,'average FWI z-score [-]')
% xlabel(sub3,'')
% xticklabels(sub3,'')



%%%%%%%%%%%%%%%%%%% Sub 3 %%%%%%%%%%%%%%%%
sub2 = subplot(2,2,2) ; 
plot(mvr3_monthly_zscore_tropical,BA_PML_tropical .*500^2 ./ 10000./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(mvr3_monthly_zscore_tropical(9:11),BA_PML_tropical(9:11) .*500^2 ./ 10000./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
ylabel(sub2,'Total burned area [ha]')
% xlabel(sub2,'average SM z-score [-]')
xlabel(sub2,'')
title('tropical')
xlim([-1 1])
ylim([0 10])
yticks(0:2.5:10)
% curve fit
[xData, yData] = prepareCurveData( mvr3_monthly_zscore_tropical, BA_PML_tropical .*500^2 ./ 10000./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
 % opts.StartPoint = [287458.247547422 -2.85657667574113];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend('2015-2022','2023-2025','fitted curve','location','northeast','FontSize',12) ;
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.039 lgd2.Position(3)-0.02 lgd2.Position(4)-0.03], 'String',strcat('R^2 = ',num2str(round(gof2.rsquare,2),2))) ; 
% ylabel(sub2,'Burned area [million ha]')
ylabel(sub2,'')
xlabel(sub2,'average SM z-score [-]')
% xlabel(sub3,'')
% xticklabels(sub3,'')



%%%%%%%%%%%%%%%%%%% Sub 4 %%%%%%%%%%%%%%%%
sub4 = subplot(2,2,4) ; 
plot(FWI_monthly_zscore_tropical,BA_PML_tropical .*500^2 ./ 10000./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(FWI_monthly_zscore_tropical(9:11),BA_PML_tropical(9:11) .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
ylabel(sub4,'Total burned area [million ha]')
% xlabel(sub2,'average SM z-score [-]')
xlabel(sub4,'')
title('tropical')
xlim([-1 1])
ylim([0 10])
yticks(0:2.5:10)
% curve fit
[xData, yData] = prepareCurveData( FWI_monthly_zscore_tropical, BA_PML_tropical .*500^2 ./ 10000 ./ 10^6 );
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
annt4 = annotation('textbox', [lgd4.Position(1) lgd4.Position(2)-0.039 lgd4.Position(3)-0.02 lgd4.Position(4)-0.05], 'String', strcat('R^2 = ',num2str(round(gof4.rsquare,2),2))) ; 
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


Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.39, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.39, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.39, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_d = annotation("textbox", [sub4.Position(1), sub4.Position(2)+0.39, 0.001, 0.001],  'string', 'd)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Emissions_Panel_02_SMFWI_02.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Emissions_Panel_02_SMFWI_02.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Emissions_Panel_02_SMFWI_02.png', 'ContentType', 'image');

close





%% Fig 3. Maps of SM zscore


% SM_monthly_zscore_15_22_map(SM_monthly_zscore_15_22_map < -1.5 | SM_monthly_zscore_15_22_map > 1.5) = NaN ; 
% SM_monthly_zscore_23_25_map(SM_monthly_zscore_23_25_map < -1.5 | SM_monthly_zscore_23_25_map > 1.5) = NaN ; 
% FWI_monthly_zscore_23_25_map(FWI_monthly_zscore_23_25_map < -1.5 | FWI_monthly_zscore_23_25_map > 1.5) = NaN ; 
% FWI_monthly_zscore_15_22_map(FWI_monthly_zscore_15_22_map < -1.5 | FWI_monthly_zscore_15_22_map > 1.5) = NaN ; 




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



exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_3_SM_zscore_maps.pdf', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_3_SM_zscore_maps.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_3_SM_zscore_maps.png', 'ContentType', 'image');

close 




%% Fig 3b Maps of FWI zscores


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



exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_3b_FWI_zscore_maps.pdf', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_3b_FWI_zscore_maps.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_3b_FWI_zscore_maps.png', 'ContentType', 'image');

close



%% Fig 3 SM maps only for 2023-2025




%%%%%%%%%%%%%%%%%%%%%%%%%% Start FIgure %%%%%%%%%%%%%%%%%%%%%%%%
Fig1 = figure('units','centimeters','position',[10 3 30 22])  ;
%%%%%%%%%%%%%%%%%% sub 1 boreal %%%%%%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(4,1,1) ; 
h = pcolor(EASE_2_0_lon_9km, EASE_2_0_lat_9km, SM_monthly_zscore_23_25_map); 
set(h,'LineStyle','none')
set(h, 'AlphaData', ~isnan(SM_monthly_zscore_23_25_map), 'FaceAlpha','flat');
shading flat
hold on
clim([-1 1])
colormap(flipud(redblue_color))
% set(gca, 'Color', [0.8 0.8 0.8]);
 hcb1=colorbar;
 hcb1.Ticks = [-1:0.5:1];    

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
clim([-1 1])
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
clim([-1 1])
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
clim([-1 1])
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
% exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\SM_zscore_maps_2325_03_05.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\SM_zscore_maps_2325_03_05.png', 'ContentType', 'image');


% saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_02','svg')
saveas(Fig1,'F:\projects\peat_fire_emissions\figures\Final_Panels_03\SM_zscore_maps_2325_vs_1522_03_04','png')
close



















%% Fig S1  Emissions intensity 
 


load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_boreal_array')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\Emissions_Mg_Hug_PML_tropical_array')   ;

Emissions_Mg_Hug_PML_boreal_array(Emissions_Mg_Hug_PML_boreal_array == 0) = NaN ; 
Emissions_Mg_Hug_PML_tropical_array(Emissions_Mg_Hug_PML_tropical_array == 0) = NaN ; 

Emissions_boreal_y_by_BA =   Emissions_Mg_Hug_PML_boreal_array ./ (500^2 / 10000); 
Emissions_tropical_y_by_BA = Emissions_Mg_Hug_PML_tropical_array ./ (500^2 / 10000)  ; 

[Emissions_boreal_y_by_BA_pdf_15_22,xi] = ksdensity(reshape(Emissions_boreal_y_by_BA(1:8,:),[],1),linspace(0,100,1000)) ; 
[Emissions_boreal_y_by_BA_pdf_23_24,xi] = ksdensity(reshape(Emissions_boreal_y_by_BA(9:11,:),[],1),linspace(0,100,1000)) ; 

[Emissions_tropical_y_by_BA_pdf_15_22,xi] = ksdensity(reshape(Emissions_tropical_y_by_BA(1:8,:),[],1),linspace(0,200,1000)) ; 
[Emissions_tropical_y_by_BA_pdf_23_24,xi] = ksdensity(reshape(Emissions_tropical_y_by_BA(9:11,:),[],1),linspace(0,200,1000)) ; 


Emissions_boreal_west_y_by_BA_mean = Emissions_Mg_Hug_PML_boreal_west ./ (BA_PML_boreal_west .*500^2 ./ 10000) ; 
Emissions_boreal_east_y_by_BA_mean = Emissions_Mg_Hug_PML_boreal_east ./ (BA_PML_boreal_east .*500^2 ./ 10000) ; 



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
ylim(sub1,[0 0.06])
title(sub1,'northern')

sub2 = subplot(2,2,2) ; 
plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_15_22,'Color',bam_color(end-30,:),'LineWidth',2)
hold on
plot(linspace(0,200,1000),Emissions_tropical_y_by_BA_pdf_23_24,'Color',bam_color(30,:),'LineWidth',2)
legend('2015-2022','2023-2025','location','northeast','FontSize',12)
ylabel(sub2,'probability density [-]')
xlabel(sub2,'Emissions per BA [Mg / ha]')
title(sub2,'tropical')
ylim(sub2,[0 0.06])
xlim(sub2,[0 100])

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
ylim(sub3,[0 60])


sub3.Position(3) = 0.775 ;

fontsize(Fig1,14,'points')

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.4, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.4, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.4, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_S1_Emissions_internsity.pdf', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_S1_Emissions_internsity.svg', 'ContentType', 'vector');
exportgraphics(Fig1,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_S1_Emissions_internsity.png', 'ContentType', 'image');

close 






%% Fig 4  Maps emissions ration in the boreal and tropical 2.5 degree bins





cd('E:\Daten Baur\Matlab code')
col_C = hex2rgb('3399FF') ;
col_C_light = hex2rgb('9EC6F0') ; 
col_C_heavy = hex2rgb('0C7DE8');



Fig_Panel = figure('units','centimeters','position',[5 2 35 20])  ;

%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 Emissions trop boreal %%%%%%%%%%%%%%%%%%%%%
sub1 = subplot(2,2,1) ; 
stacked_data = [Emissions_Mg_Hug_PML_boreal_west Emissions_Mg_Hug_PML_boreal_east] ; 
b1 = bar(Burn_date_minmax_year,stacked_data ./ 10^6 ,'stacked') ; 
hold on
b1(1).FaceColor = col_C_light;  % bottom stack (blue)
b1(2).FaceColor = col_C_heavy;  % top stack (red)

% textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
ylim(sub1,[0 250])
xtickangle( sub1 , 35 )
legend('North America','Eurasia','location','northwest')
ylabel('Fire emissions [TgC]')



sub2 = subplot(1,2,2) ; 
stacked_data = [BA_PML_boreal_west .*500^2 ./ 10000,  BA_PML_boreal_east .*500^2 ./ 10000] ; 
b1 = bar(Burn_date_minmax_year,stacked_data ./ 10^6 ,'stacked') ; 
hold on
b1(1).FaceColor = col_C_light;  % bottom stack (blue)
b1(2).FaceColor = col_C_heavy;  % top stack (red)

% textplot1 = text(Burn_date_minmax_year - days(80),sum(stacked_data,2) ./1000 + 10000,num2str(round(percent_boreal_of_total .* 100)) ,"FontWeight","normal" ) ; 
xticklabels(num2str(ymd(Burn_date_minmax_year)))
% xlabel('time')
ylim(sub2,[0 10])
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
Emissions_Mg_Hug_PML_2_5_2023_2025(Emissions_Mg_Hug_PML_2_5_2023_2025 == 0) = NaN ; 
Emissions_Mg_Hug_PML_2_5_2015_2022(Emissions_Mg_Hug_PML_2_5_2015_2022 == 0) = NaN ; 
% xmap = Emissions_Mg_Hug_PML_2_5_2023_2025 ./ (Emissions_Mg_Hug_PML_2_5_2015_2022 + Emissions_Mg_Hug_PML_2_5_2023_2025) ; 



Emissions_Mg_Hug_PML_2_5_2023_2025_per_yr = Emissions_Mg_Hug_PML_2_5_2023_2025 ./ 3 ; 
Emissions_Mg_Hug_PML_2_5_2015_2022_per_yr = Emissions_Mg_Hug_PML_2_5_2015_2022 ./ 8 ; 
xmap = Emissions_Mg_Hug_PML_2_5_2023_2025_per_yr ./ Emissions_Mg_Hug_PML_2_5_2015_2022_per_yr ; 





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
title(sub3,"Proportion of 2023-2025 to 2015-2025 emissions")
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

title(sub3,"Annual average emissions in 2023-2025 relative to 2015-2022 annual average emissions")
% Annual avg emissions in 2023-2025 relative to 2015-2022 annual avg emissions


Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2)+0.38, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)+0.38, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_c = annotation("textbox", [sub3.Position(1), sub3.Position(2)+0.385, 0.001, 0.001],  'string', 'c)', 'FontSize', 16, 'EdgeColor', 'none') ; 


fontsize(Fig_Panel,14,'points')


exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_4_boreal_east_west_03.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_4_boreal_east_west_03.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\Panel_4_boreal_east_west_03.png', 'ContentType', 'image');

close











%% Prepare boreal and tropical seasonal curves
clear 


load('F:\projects\peat_fire_emissions\data_peatML_10percent\output_SM/mvr3_Peat_20')
load('F:\projects\peat_fire_emissions\data_peatML_10percent\FWI/FWI_all_peatlands20_array')



load('F:\Fire_Weather_Index\processed\FWI_datetime_2015_2025.mat')
load("F:\MODIS\MCD_peat\processed\datetime_SMAP_11y.mat")
load('F:\MODIS\MCD_peat\processed\datetime_SMAP_10y.mat')


load('F:\projects\peat_fire_emissions\data_peatML_10percent\processing_data\Peat_ML_Burn_date_safe_array_final')

%%%%%%%%%%%%%%%% define 20 % rowcols %%%%%%%%%%%%%%

load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lat_9km.mat')
load('E:\Daten Baur\Matlab files\means_über_zeitreihe\EASE_2_0_lon_9km.mat')
load('F:\peat_fraction\peat_percent_EASE_9km') ; 

[peat_20_row, peat_20_col] = find(peat_percent_EASE_9km > 20) ; 
Peat_ML_rowcol_unique =  [peat_20_row, peat_20_col] ; 

Peat_ML_latlon_unique =  [EASE_2_0_lat_9km(Peat_ML_rowcol_unique(:,1),1), EASE_2_0_lon_9km(1,Peat_ML_rowcol_unique(:,2))'] ; 
Peat_ML_lat_unique = Peat_ML_latlon_unique(:,1) ; 
Peat_ML_lon_unique = Peat_ML_latlon_unique(:,2) ; 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


mask_boreal = Peat_ML_lat_unique > 40 ; 
study_years = 2015:2025 ; 
[yall, mall, dall] = ymd(datetime_SMAP_11y) ; 
[yallFWI, mallFWI, dallFWI] = ymd(FWI_datetime_2015_2025) ; 


SM_boreal = mvr3_Peat_20(mask_boreal,:) ; 
FWI_boreal =  FWI_all_peatlands20_array(mask_boreal,:) ; 

SM_boreal = movmean(SM_boreal,120,2,'omitnan') ;
FWI_boreal = movmean(FWI_boreal,120,2,'omitnan') ;




for i = 1:11

    dummy_year = study_years(i) ; 
    SMAP_year_match = find(yall == dummy_year) ; 
    SMAP_dates_curyear = datetime_SMAP_11y(SMAP_year_match) ; 
    SMAP_dates_curyear_day = day(SMAP_dates_curyear,'dayofyear') ;  

    FWI_year_match = find(yallFWI == dummy_year) ; 
    FWI_dates_curyear = FWI_datetime_2015_2025(FWI_year_match) ; 
    FWI_dates_curyear_day = day(FWI_dates_curyear,'dayofyear') ;  

    SM_boreal_annual_cycle(i,SMAP_dates_curyear_day) = mean(SM_boreal(:,SMAP_year_match),1,'omitnan') ;   
    FWI_boreal_annual_cycle(i,FWI_dates_curyear_day) = mean(FWI_boreal(:,FWI_year_match),1,'omitnan') ; 


i
end




load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_m')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_west_m')   ;
load('F:\projects\peat_fire_emissions\data_peatML_10percent\plotting_data\BA_boreal_east_m')   ;


BA_boreal_west_m_sum = sum(~isnan(BA_boreal_west_m),2) ; 
BA_boreal_east_m_sum = sum(~isnan(BA_boreal_east_m),2) ;
BA_boreal_m_sum = sum(~isnan(BA_boreal_m),2) ; 


Burn_date_minmax_month = (min(Peat_ML_Burn_date_safe_array_final):calmonths(1):max(Peat_ML_Burn_date_safe_array_final))' ; 
[yallm mallm dallm] = ymd(Burn_date_minmax_month) ; 




%% Seasonal SM and FWI curves plot



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 3 Panel SM seasonality, FWI seasonality, and burned area
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

year_plotting = datetime('01-Jan-2024'):days(1):datetime('31-Dec-2024')    ; 
window_boreal = year_plotting > datetime('01-Apr-2024') & year_plotting < datetime('01-Dec-2024') ; 
plot_window_months = datetime('14-Jan-2024'):calmonths(1):datetime('14-Dec-2024')  ;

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
ylim(sub1,[0.075 0.225])
% title('boreal')
ylabel('average SM [cm^{3}/cm^{3}]')
% xticklabels('')
% legend('2015-2022','','','','','','','','','','','','','2023-2025','location','northwest')
legend('2015-2022','','','','','','','','','','','2023','2024','2025','location','northwest')

% annotate 2023-2025 years


%%%%%%%%%%%%%%%%%%%%%%%%% Sub2 FWI boreal %%%%%%%%%%%%%%%%%%%%%
FWI_boreal_annual_cycle(:,~window_boreal) = NaN  ;
FWI_boreal_annual_cycle(FWI_boreal_annual_cycle == 0) = NaN ; 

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
% legend('2015-2022','','','','','','','','','','','','','2023-2025','location','northwest')
legend('2015-2022','','','','','','','','','','','2023','2024','2025','location','northwest')

% annotate 2023-2025 years



%%%%%%%%%%%%%%%%%%%%%%%%% Sub3 boreal BA %%%%%%%%%%%%%%%%%%%%%

sub3 = subplot(3,1,3) ; 


BA_23_24_sum = BA_boreal_m_sum(yallm == 2023) + BA_boreal_m_sum(yallm == 2024) + vertcat(BA_boreal_m_sum(yallm == 2025),[0 0]') ; 

BA_rest_sum = vertcat([0 0 0]',BA_boreal_m_sum(yallm == 2015)) + BA_boreal_m_sum(yallm == 2016) + BA_boreal_m_sum(yallm == 2017) + BA_boreal_m_sum(yallm == 2018) + ...
    BA_boreal_m_sum(yallm == 2019) + BA_boreal_m_sum(yallm == 2020) + BA_boreal_m_sum(yallm == 2021) + BA_boreal_m_sum(yallm == 2022) ; 


BA_23_sum = BA_boreal_m_sum(yallm == 2023)  ; 
BA_24_sum = BA_boreal_m_sum(yallm == 2024)  ; 
BA_25_sum = vertcat(BA_boreal_m_sum(yallm == 2025),[0 0]')  ; 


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



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\SM_and_FWI_seasonality_boreal_03.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\SM_and_FWI_seasonality_boreal_03.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\SM_and_FWI_seasonality_boreal_03.png', 'ContentType', 'image');

% 
% exportgraphics(gcf,'F:\projects\peat_fire_emissions\figures_20_percent\SM_and_FWI_seasonality_boreal_01.pdf', 'ContentType', 'vector');
% exportgraphics(gcf,'F:\projects\peat_fire_emissions\figures_20_percent\SM_and_FWI_seasonality_boreal_01.svg', 'ContentType', 'vector');
% exportgraphics(gcf,'F:\projects\peat_fire_emissions\figures_20_percent\SM_and_FWI_seasonality_boreal_01.png', 'ContentType', 'image');

close







%% SUpplementary figure with ERA5 T2M 






Fig_Panel = figure('units','centimeters','position',[5 2 35 14])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
plot(ERA_5_T2M_monthly_zscore_boreal,BA_PML_boreal .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(ERA_5_T2M_monthly_zscore_boreal(9:11),BA_PML_boreal(9:11) .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 10])
% yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( ERA_5_T2M_monthly_zscore_boreal', BA_PML_boreal .*500^2 ./ 10000 ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult1, gof1] = fit( xData, yData, ft, opts );
h = plot( fitresult1,'-k');
h.LineWidth = 2 ; 
lgd1 = legend(sub1,'2015-2022','2023-2025','fitted curve','location','northwest','FontSize',12) ; 
annt1 = annotation('textbox', [lgd1.Position(1) lgd1.Position(2)-0.15 lgd1.Position(3) lgd1.Position(4)], 'String', "R^2 = 0.74") ; 
% ylabel(sub1,'Total burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub1,'Burned area [ million ha]')
xlabel(sub1,'average z-score T [°C]')
title('northern')
yticks(sub1,0:2.5:10)

sub2 = subplot(1,2,2) ; 
plot(ERA_5_T2M_monthly_zscore_tropical,BA_PML_tropical .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(ERA_5_T2M_monthly_zscore_tropical(9:11),BA_PML_tropical(9:11) .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([-1 1])
ylim([0 10])
% yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( ERA_5_T2M_monthly_zscore_tropical', BA_PML_tropical .*500^2 ./ 10000 ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend(sub2,'2015-2022','2023-2025','fitted curve','location','northwest','FontSize',12) ; 
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.05 lgd2.Position(3)-0.02 lgd2.Position(4)-0.03], 'String', strcat('R^2 = ',num2str(round(gof2.rsquare,2),2))) ; 
ylabel(sub1,'Total burned area [million ha]')
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub2,'Burned area [million ha]')
xlabel(sub2,'average T z-score [°C]')
title('tropical')
fontsize(Fig_Panel,14,'points')
yticks(sub2,0:2.5:10)

Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2) + 0.89, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)  + 0.89, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\T2M_ERA5_anomalies_BA_02.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\T2M_ERA5_anomalies_BA_02.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\T2M_ERA5_anomalies_BA_02.png', 'ContentType', 'image');
close 





%  SUpplementary figure with ERA5 T2M mean warmest month


Fig_Panel = figure('units','centimeters','position',[5 2 35 14])  ;
%%%%%%%%%%%%%%%%%%%%%%%%% Sub 1 boreal %%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%% Sub 1 %%%%%%%%%%%%%%%%
sub1 = subplot(1,2,1) ; 
plot(ERA_5_T2M_annual_maxmonth_boreal,BA_PML_boreal .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(ERA_5_T2M_annual_maxmonth_boreal(9:11),BA_PML_boreal(9:11) .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([16 19])
ylim([0 10])
% yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( ERA_5_T2M_annual_maxmonth_boreal', BA_PML_boreal .*500^2 ./ 10000 ./ 10^6 );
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
xlabel(sub1,'T average of warmest month [°C]')
title('northern')

sub2 = subplot(1,2,2) ; 
plot(ERA_5_T2M_annual_maxmonth_tropical,BA_PML_tropical .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(end-30,:),'MarkerSize',20,'MarkerEdgeColor','k')
hold on
plot(ERA_5_T2M_annual_maxmonth_tropical(9:11),BA_PML_tropical(9:11) .*500^2 ./ 10000 ./ 10^6,'o','MarkerFaceColor',bam_color(30,:),'MarkerSize',20,'MarkerEdgeColor','k')
title('northern')
xlim([27 29])
ylim([0 10])
% yticks(0:0.4:1.6)
% curve fit
[xData, yData] = prepareCurveData( ERA_5_T2M_annual_maxmonth_tropical', BA_PML_tropical .*500^2 ./ 10000 ./ 10^6 );
ft = fittype( 'exp1' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
% opts.StartPoint = [193095.111288961 -4.19793773068448];
[fitresult2, gof2] = fit( xData, yData, ft, opts );
h = plot( fitresult2,'-k');
h.LineWidth = 2 ; 
lgd2 = legend(sub2,'2015-2022','2023-2025','fitted curve','location','northwest','FontSize',12) ; 
annt2 = annotation('textbox', [lgd2.Position(1) lgd2.Position(2)-0.05 lgd2.Position(3)-0.02 lgd2.Position(4)-0.03], 'String', strcat('R^2 = ',num2str(round(gof2.rsquare,2),2))) ; 
% xlabel(sub1,'average SM z-score [-]')
ylabel(sub2,'Burned area [million ha]')
xlabel(sub2,'T average of warmest month [°C]')
title('tropical')
fontsize(Fig_Panel,14,'points')
Figlabel_a = annotation("textbox",[sub1.Position(1), sub1.Position(2) + 0.89, 0.001, 0.001],  'string', 'a)', 'FontSize', 16, 'EdgeColor', 'none') ; 
Figlabel_b = annotation("textbox", [sub2.Position(1), sub2.Position(2)  + 0.89, 0.001, 0.001],  'string', 'b)', 'FontSize', 16, 'EdgeColor', 'none') ; 



exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\T2M_ERA5_avrgwarmmonth_BA.pdf', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\T2M_ERA5_avrgwarmmonth_BA.svg', 'ContentType', 'vector');
exportgraphics(Fig_Panel,'F:\projects\peat_fire_emissions\figures_20_percent\T2M_ERA5_avrgwarmmonth_BA.png', 'ContentType', 'image');
close 


































