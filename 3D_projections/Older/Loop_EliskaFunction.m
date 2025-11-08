

clear all, close all

roots = "C:\Users\Mario\Desktop\Comp_3D\Agar\";

% Pre-conditions: 
% - the current matlab directory should be set to the directory in which there are 2 movies, one for each channel.
% - the names of both channelk movies should be specified below


%% Here you provide some details:
no_timepoints = 1; %60; % no of timepoints
no_z_slices = 70; %19; % number of z slices
dz = 0.55; %0.1; % z step size in um
pixel_size = 0.14; %0.1; % pixel size in um
% filename_channel1 = 'Image 59-GFP.tif'; %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
% filename_channel2 =  'Image 59-mKate.tif'; %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel

    Comp_3D = dir(roots);
    Comp_3D = Comp_3D(~ismember({Comp_3D.name},{'.','..'}));
for i = 1:length (Comp_3D);
       filename_ch1 = fullfile(roots, Comp_3D(i).name, '*GFP.tif');; %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
       filename_ch2 =  fullfile(roots, Comp_3D(i).name, '*mKate.tif'); %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel
       
       % List all .tif files that match the patterns
       files_channel1 = dir(filename_ch1);
       files_channel2 = dir(filename_ch2);
       %Final_path = fullfile(roots, Comp_3D(i).name, '%mKate.tif'); %,'\AP_max_projections');
       filename_channel1 = files_channel1.name;
       filename_channel2 = files_channel2.name;

       Final_path = fullfile(roots, Comp_3D(i).name);

       make_AP_projections_eliska_MM(no_timepoints,no_z_slices,filename_channel1,filename_channel2,pixel_size,dz, Final_path)

end

