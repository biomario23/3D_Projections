
% This code is a modification from the original code that Teije designed
% for Eliska to do AP projections. I managed to loop the function and now it
% can work by giving no_01, no_02,... folders with GFP and mKate channels
% inside. I also adapted it for z-stacks with different number of slices.
% The code has supplementary codes for pre-procesing of images and results
% measurement and graphs.

%Previous to this code it can be used "Fiji_environment_SplitChannels"
%Once the channels are splitted we can use the "Select_channels" code to
%open a new directory ...\Analysis\no_XX and saved only the 2 channels of
%interest (GFP, mKate).

% Run this code once you have the videos ordered as it is required.
% I segmented with ilastik but I was working to do a code for Fiji (it gives problems with depth signal attenuation).
% Finally to measure the masks run the code
% "Fiji_environment_SplitChannels". The last part of this code does
% boxplots with grouped values.
%
%                                       - 19/02/25 - Mario



clear all, close all

%roots = ["C:\Users\Mario\Desktop\Delete_v2\\Agar_2%\", "C:\Users\Mario\Desktop\Delete_v2\\15um\", "C:\Users\Mario\Desktop\Delete_v2\\20um\", "C:\Users\Mario\Desktop\Delete_v2\\25um\"]; %["C:\Users\Mario\Desktop\Comp_3D\Analyze\Agar_2%\" "C:\Users\Mario\Desktop\Comp_3D\Analyze\20um\" "C:\Users\Mario\Desktop\Comp_3D\Analyze\25um\"];
roots = ["C:\Users\Mario\Desktop\delete\AP\"];
%roots = ["C:\Users\Mario\Desktop\SA1905_AR_NikonSD\Agar Z-stack\","C:\Users\Mario\Desktop\SA1905_AR_NikonSD\25 Ch Z-stack\"];

% Pre-conditions: 
% - the current matlab directory should be set to the directory in which there are 2 movies, one for each channel.
% - the names of both channelk movies should be specified below


%% Here you provide some details:
no_timepoints = 1; %60; % no of timepoints
%no_z_slices = 70; %19; % number of z slices
dz = 0.3; % 0.55, I used it for the SWG256 on Zeiss LSM; %for SA1039 session 250212%0.55; for SWG59 first session 250213 %0.1; % z step size in um
pixel_size = 0.1123; %Nikon CSU-W1 the voxel is 0.1123 % 0.14 for Zeiss LSM zoom 3.0 %0.1; % pixel size in um
% filename_channel1 = 'Image 59-GFP.tif'; %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
% filename_channel2 =  'Image 59-mKate.tif'; %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel

for j = 1:length(roots);
    Comp_3D = dir(roots(j));
    Comp_3D = Comp_3D(~ismember({Comp_3D.name},{'.','..'}));
for i = 1:length (Comp_3D);
       filename_ch1 = fullfile(roots(j), Comp_3D(i).name, '*GFP.tif'); %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
       %filename_ch1 = filename_ch1(1,1);
       %filename_ch2 =  fullfile(roots(j), Comp_3D(i).name, '*mKate.tif'); %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel
       %filename_ch2 = filename_c2(1,1);

       % List all .tif files that match the patterns
       files_channel1 = dir(filename_ch1);
       %files_channel2 = dir(filename_ch2);
       %Final_path = fullfile(roots, Comp_3D(i).name, '%mKate.tif'); %,'\AP_max_projections');
       filename_channel1 = files_channel1.name;
       %filename_channel2 = files_channel2.name;

       %This part of the code is to define the number of z-slices in case
       %it is changing in each sample. If all the samples have the same
       %number of z slices you can out-comment this part and define the
       %parameter at the starting of the code.
       
       Final_path = fullfile(roots(j), Comp_3D(i).name);
       no_z_slices = fullfile (Final_path, filename_channel1);
       no_z_slices = imfinfo(no_z_slices);
       no_z_slices = length(no_z_slices);



       make_AP_projections_1Channel(no_timepoints,no_z_slices,filename_channel1,pixel_size,dz, Final_path)

end
end
