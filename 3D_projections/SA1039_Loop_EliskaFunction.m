

clear all, close all



roots = "C:\Users\Mario\Desktop\3D_APproj_SA1039\Analysis\";

%% Here you provide some details:
no_timepoints = 1; %60; % no of timepoints
%no_z_slices = 70; %19; % number of z slices
dz = 0.49; %for SA1039 session 250212%0.55; for SWG59 first session 250213 %0.1; % z step size in um
pixel_size = 0.14; % 0.14 for Zeiss LSM zoom 3.0 %0.1; % pixel size in um
% filename_channel1 = 'Image 59-GFP.tif'; %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
% filename_channel2 =  'Image 59-mKate.tif'; %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel

%for j = 1:length(roots);
    Comp_3D = dir(roots);
    Comp_3D = Comp_3D(~ismember({Comp_3D.name},{'.','..'}));
for i = 1:length (Comp_3D);
       filename_ch1 = fullfile(roots, Comp_3D(i).name, '*GFP.tif'); %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
       %filename_ch1 = filename_ch1(1,1);
       filename_ch2 =  fullfile(roots, Comp_3D(i).name, '*mKate.tif'); %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel
       %filename_ch2 = filename_c2(1,1);

       % List all .tif files that match the patterns
       files_channel1 = dir(filename_ch1);
       files_channel2 = dir(filename_ch2);
       %Final_path = fullfile(roots, Comp_3D(i).name, '%mKate.tif'); %,'\AP_max_projections');
       filename_channel1 = files_channel1.name;
       filename_channel2 = files_channel2.name;

       %This part of the code is to define the number of z-slices in case
       %it is changing in each sample. If all the samples have the same
       %number of z slices you can out-comment this part and define the
       %parameter at the starting of the code.
       
       Final_path = fullfile(roots, Comp_3D(i).name);
       no_z_slices = fullfile (Final_path, filename_channel1);
       no_z_slices = imfinfo(no_z_slices);
       no_z_slices = length(no_z_slices);



       make_AP_projections_eliska_MM(no_timepoints,no_z_slices,filename_channel1,filename_channel2,pixel_size,dz, Final_path)

end

