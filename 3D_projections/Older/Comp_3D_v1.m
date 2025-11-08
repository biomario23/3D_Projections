


clear all, close all

roots = "C:\Users\Mario\Desktop\Comp_3D\Agar\";


%% This is the second option to start to interact with each Compression variable (see code below).
% path = "C:\Users\Mario\Desktop\DIC_v4.2\";
% roots = ["C:\Users\Mario\Desktop\DIC_v4.2\N2\", "C:\Users\Mario\Desktop\DIC_v4.2\PS312_v2\"];



%% Here you provide some details:
no_timepoints = 1; %60; % no of timepoints
no_z_slices = 70; %19; % number of z slices
dz = 0.55; %0.1; % z step size in um
pixel_size = 0.14; %0.1; % pixel size in um
% filename_channel1 = 'Image 59-GFP.tif'; %'GFP-SWG59_conf20um.tif'; % filename GFP (or other) channel
% filename_channel2 =  'Image 59-mKate.tif'; %'GFP-SWG59_conf15um_005.tif'; % filename mKate (or other) channel

%% Splitting frames macro mus be addapted to matlab.



%% This is a possible loop if I'd like to
%%interact with compression variables {Agar, 20um, 25um...} 
% for ka = 1:length (roots);
% Comp_3D = dir(roots(ka));
% Comp_3D = (~ismember({Comp_3D.name},{'.','..'}));
% for i = 1:length (Comp_3D);
    
%% Here I start the first loop to read no_01, no_02 ... no_10 and so on. These files must be saved in roots variable folder. They must be //no_0X/GFP and //no_0X/mKate
%for i = 1:length (roots);
    % files = dir(roots(i);)
    Comp_3D = dir(roots);
    Comp_3D = Comp_3D(~ismember({Comp_3D.name},{'.','..'}));
for i = 1:length (Comp_3D);

       Final_path = fullfile(roots, Comp_3D(i).name,'\AP_max_projections');
       
       if exist(Final_path) ~= 7
       mkdir (Final_path);

       end



%% Create subfolder AP_max_projections if non-existent yet and check if files exist already
   % if exist(strcat(cd,'/AP_max_projections'),'dir') ~= 7
   %      mkdir(strcat(cd,'/AP_max_projections'))
   



   end

   cd(Final_path);

   OutFilemKinterp = 'AP_proj_channel1.tif';
   OutFileGFPinterp = 'AP_proj_channel2.tif';

   % check if the files already exist
   % if exist(OutFileNameGFP) == 2
   %     f = warndlg('Channel 2 projection already exists, pressing OK appends to existing file','Warning');
   %     pause
   % end
   % if exist(OutFileNamemK) == 2
   %     f = warndlg('Channel 1 projection already exists, pressing OK appends to existing file','Warning');
   %     pause
   % end
   % if exist(OutFileGFPinterp) == 2
   %     f = warndlg('Channel 2 interpolated projection already exists, pressing OK appends to existing file','Warning');
   %     pause
   % end
   % if exist(OutFilemKinterp) == 2
   %     f = warndlg('Channel 1 interpolated projection already exists, pressing OK appends to existing file','Warning');
   %     pause
   % end  
   cd ..  
   
%% Run through time and create the projections

time = 1;
for  frame = 1:no_z_slices:no_timepoints*no_z_slices
    % load all the slices of the current time frame
    for z= 0:no_z_slices-1
        GFPcrop(:,:,z+1) = double(imread(in_filename_GFP,frame+z));
        mKcrop(:,:,z+1) = double(imread(in_filename_mKate,frame+z));
    end
    % mak max projection along the AP axis and re-shape
    GFPcrop_temp = max(GFPcrop,[],2);
    mKcrop_temp = max(mKcrop,[],2);

    GFPcrop_temp = reshape(GFPcrop_temp,[length(GFPcrop_temp(:,1,1)) length(GFPcrop_temp(1,1,:))]);
    mKcrop_temp = reshape(mKcrop_temp,[length(mKcrop_temp(:,1,1)) length(mKcrop_temp(1,1,:))]);
    
    % Put in 3D array, time is 3rd dimension
    GFPcrop_max(:,:,time) = GFPcrop_temp;
    mKcrop_max(:,:,time) = mKcrop_temp;
   
    %% Interpolate on a new grid 
    % old meshgrid
    y_coord_original = [pixel_size:pixel_size:length(GFPcrop_max(:,1,1))*pixel_size];
    x_coord_original = [pixel_size:dz:length(GFPcrop_max(1,:,1))*dz];
    [x, y] = meshgrid(x_coord_original,y_coord_original);
    % new grid
    x_coord_new = [pixel_size:pixel_size:length(GFPcrop_max(1,:,1))*dz];
    [x_new, y_new] = meshgrid(x_coord_new,y_coord_original);
    im_interp_mK(:,:,time) = interp2(x,y,mKcrop_max(:,:,time),x_new,y_new,'cubic');
    im_interp_GFP(:,:,time) = interp2(x,y,GFPcrop_max(:,:,time),x_new,y_new,'cubic');
    
   %% Save AP max projection tif stack in the AP_max_projections folder
   % save interpolated images   
   imwrite(uint16(im_interp_GFP(:, :, time)), strcat(cd,'/AP_max_projections/',OutFileGFPinterp), 'WriteMode', 'append');
   imwrite(uint16(im_interp_mK(:, :, time)), strcat(cd,'/AP_max_projections/',OutFilemKinterp), 'WriteMode', 'append');
   
    time = time +1;
    clear GFPcrop mKcrop
    
end








