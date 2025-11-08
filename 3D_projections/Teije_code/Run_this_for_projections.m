%% Run this code to make projections along the horzizontal axis (which should be the AP axis)
% Pre-conditions: 
% - the current matlab directory should be set to the directory in which there are 2 movies, one for each channel.
% - the names of both channelk movies should be specified below


%% Here you provide some details:
no_timepoints = 1; %60; % no of timepoints
no_z_slices = 70; %19; % number of z slices
dz = 0.55; %0.1; % z step size in um
pixel_size = 0.14; %0.1; % pixel size in um
filename_channel1 = 'Image 59-GFP.tif'; %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
filename_channel2 =  'Image 59-mKate.tif'; %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel


make_AP_projections_eliska(no_timepoints,no_z_slices,filename_channel1,filename_channel2,pixel_size,dz)