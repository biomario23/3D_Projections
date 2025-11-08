
% I think this part of the code is not neede. Running
% "Fiji_environment_SplitChannels" and then "Loop_EliskaFunction" the first
% divides the different channels and the second do the AP projection of GFP
% and mKate, so there is no need to separate them.
% 
% This code was done before the Indian holiday so I don'tremember exactly
% if it was needed or not for the analysis. It is meant to create a new
% folder name "Analysis" and copy there the channels of interest GFP and
% mKate. But it isn't tototally working. Also path and basepath must be
% better adjusted.
%           09/04/2025 - Mario


clear all, close all

path = "C:\Users\Mario\Desktop\Delete_v2.2\";
basepath = "C:\Users\Mario\Desktop\Delete_v2.2\Agar_2%\"; 

no_folders = dir (path);
no_folders = no_folders (~ismember({no_folders.name},{'.','..'}));
for i = 1:length(no_folders);
    % Define the source folder
    sourceFolder = fullfile(path, sprintf('no_%02d', i));
    
    % Get a list of all .tif files in the folder
    files = dir(fullfile(sourceFolder, '*.tif'));
    
    % Filter the files to find the ones containing 'GFP' and 'mKate'
    gfpFile = '';
    mKateFile = '';
    for j = 1:length(files)
        if contains(files(j).name, 'GFP')
            gfpFile = files(j).name;
        elseif contains(files(j).name, 'mKate')
            mKateFile = files(j).name;
        end
    end
    
    % If both files are found, create a new folder and copy them
    if ~isempty(gfpFile) && ~isempty(mKateFile)
        
        newFolder = fullfile(basepath,"Analysis", sprintf('no_%02d', i));
        
        % Create the new folder if it does not exist
        if ~exist(newFolder, 'dir')
            mkdir(newFolder);
        end
        
        % Copy the selected images to the new folder
        copyfile(fullfile(sourceFolder, gfpFile), newFolder);
        copyfile(fullfile(sourceFolder, mKateFile), newFolder);
    end
end



