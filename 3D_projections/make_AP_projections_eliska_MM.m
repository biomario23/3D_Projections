function res = make_AP_projections_eliska_MM(no_time_points,no_z_slices,in_filename_mKate,in_filename_GFP,pixel_size,dz, Final_path)
%% Function that makes max projection along the AP axis of rotated and cropped movies
% This function is used as part of a framework. It Makes a projection along
% the x axis (movies should be rotated such that anterior is left,
% posterior is right) of the GFP channel and the mKate channel, such that
% in the end, dorsoventral axis is vertical and the left-right axis (original Z direction) is
% horizontal. 

% This function is meant to make good visualization and to do quantifications.
% Before I (and Caitlin) used clear volume, which does all kinds of
% interpolation etc. This function has two movies per channel as output.
% One is without interpolation (it simply duplicates pixels). The other is
% with interpolation. 


% pre-conditions:
% - input parameter is the total number of timepoints and the number of
%   z-slices
% - In the current folder there should be rotated (ant left, pos right) tif stacks. 
%   One with GFP in the filename, one with mKate in the filename. These movies 
%   should be cropped 150 pixels along AP axis such that the spindle is
%   within that cropped region. In addition, it should not incleude the
%   anteriro pole, or the AB-P1 interface.
% - It is important not to have any other tif file with GFP or mK in the
%   name.
% - The number of z-slices can be changed as input paramter
% - dz cannot be different from 1 um

%% Define some paramters
% Output filenames with interpolation
OutFilemKinterp = 'AP_proj_channel1.tif';
OutFileGFPinterp = 'AP_proj_channel2.tif';

%no_z_slices = 26;
%no_time_points = 27;
% The xy pixel size is 0.1058 um. The z-step size is 1 um. If I take a total 
% of 10 pixels per slice, there is an underestimation of 5.8% in the z-direction. For now this is acceptable. 
%no_new_columns = 10; % number of cloumns per z slice 
%pixel_size = 0.1058; % in um
%dz = 1; % in um, should always be 1...
% pre-allocate new movie with added columns (called expanded projection, exp_proj_GFP)
%exp_proj_GFP = nan(length(GFPcrop(:,1)),no_columns*length(GFPcrop(1,:)),no_time_points);


cd (Final_path);
%% Create subfolder AP_max_projections if non-existent yet and check if files exist already
   if exist(strcat(cd,'/AP_max_projections'),'dir') ~= 7
        mkdir(strcat(cd,'/AP_max_projections'))
   end
   cd(strcat(cd,'/AP_max_projections'))
   % check if the files already exist
   % if exist(OutFileNameGFP) == 2
   %     f = warndlg('Channel 2 projection already exists, pressing OK appends to existing file','Warning');
   %     pause
   % end
   % if exist(OutFileNamemK) == 2
   %     f = warndlg('Channel 1 projection already exists, pressing OK appends to existing file','Warning');
   %     pause
   % end
   if exist(OutFileGFPinterp) == 2
       f = warndlg('Channel 2 interpolated projection already exists, pressing OK appends to existing file','Warning');
       pause
   end
   if exist(OutFilemKinterp) == 2
       f = warndlg('Channel 1 interpolated projection already exists, pressing OK appends to existing file','Warning');
       pause
   end  
   cd ..  
   
%% Run through time and create the projections

time = 1;
for  frame = 1:no_z_slices:no_time_points*no_z_slices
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
end

