
% This code is a modification of "Fiji_Environment_SplitChannels". The last
% part is doing the automatic measurements. Now I am adjusting it to
% measure the masks I did for the compressed embryos in the channels.
%               Mario 29/07/2025


% This code is supposed to be an adaptation (environment) of fiji to be used in MATLAB. It is coming from
% Macro language (Fiji) code called "Zeiss_splitchannels|". The purpose is
% to split the channels of interest and save them separately.
%           -18/02/25, Mario

clear all, close all

javaaddpath 'C:\Program Files\MATLAB\R2023b\java\jar\mij.jar'
javaaddpath 'C:\Program Files\MATLAB\R2023b\java\jar\ij.jar'


% Starting ImageJ %
%MIJ.start; % I think is preferable to start it inside the loops.

%If you don't havedifferent conditions (eg. 20um, 25um, Agar...). It is not
%needed the firs loop to iterate en eah condition. The code will work
%deffining roots as a string array and directly using dir(roots). In the
%next loop you need to delete the iterations of roots(l) for FinalPath.
% roots = "C:\Users\Mario\Desktop\3D_APproj_SA1039\Pre-processing\";
% frame_folder = dir(roots);
% frame_folder = frame_folder (~ismember({frame_folder.name},{'.','..'}));

% path = 'C:\Users\Mario\Desktop\Compression_AR_v2\Ppa_parameters_shape\EES_utero\PS312_utero_25Ch\'; %'C:\Users\Mario\Desktop\Delete_v2\';
% roots = ["C:\Users\Mario\Desktop\Compression_AR_v2\Ppa_parameters_shape\EES_utero\PS312_agar2%\", "C:\Users\Mario\Desktop\Compression_AR_v2\Ppa_parameters_shape\EES_utero\PS312_utero_25Ch\PS312_utero\", "C:\Users\Mario\Desktop\Compression_AR_v2\Ppa_parameters_shape\EES_utero\PS312_utero_25Ch\PS312_25Ch\"]; %["C:\Users\Mario\Desktop\Delete_v2\\Agar_2%\", "C:\Users\Mario\Desktop\Delete_v2\\15um\", "C:\Users\Mario\Desktop\Delete_v2\\20um\", "C:\Users\Mario\Desktop\Delete_v2\\25um\"]; %, "C:\Users\Mario\Desktop\Comp_3D\Pre_processing\25um\"] ;

roots = ["C:\Users\Mario\Desktop\SA1905_Comp_Nikon\SA1905_25Ch_Agar_preprocessing\SA1905_AR_NikonSD\Agar Z-stack"] %, "C:\Users\Mario\Desktop\SA1905_Comp_Nikon\SA1905_25Ch_Agar_preprocessing\SA1905_AR_NikonSD\Agar Z-stack"]

for l = 1:length(roots);
frame_folder = dir(roots(l));
frame_folder = frame_folder (~ismember({frame_folder.name},{'.','..'}));

%for i = 1:length (frame_folder); %this loop is for runing the different directories (conditions) that we have in the matrix of strings (Bin.mat document in result folder).

    %filename = '*.tiff'; %here the intermediate forlder is called "Final..."
	%string_frame = {frame_folder.name};


    for i = 1:length (frame_folder);
        Final_path = fullfile(roots(l), frame_folder(i).name, "AP_max_projections", '*A0*.tif');%'*mKate*', '*.tif'); %globbing notation *Final* finds any folder containing the word between asterisks.
        sample = dir(Final_path);
        embryo = frame_folder(i).name;
        % embryo_number = embryo.name;
        % embryo_number = string(embryo_number);
        %MIJ.start;
        %for k = 1:length (frames);
                
                basepath = fullfile(sample.folder, sample.name);
                frame = sample.name;
                
                MIJ.start;
                ij.IJ.open(basepath);


                %ij.IJ.run("Set Measurements...", "area fit shape
                %redirect=None decimal=3"); % to fit ellipse and calculate
                %AR
                ij.IJ.run("Set Measurements...", "area fit shape feret's redirect=None decimal=3"); % to calculate Feret's diameter
                ij.IJ.run("Analyze Particles...", "display summarize add composite");
                ij.IJ.selectWindow(frame);
                % ij.IJ.run("Close");
                ij.IJ.run("Close All");

                %ij.IJ.original_image_title = getTitle();
                
                % ij.IJ.open(basepath);
		        %         ij.IJ.run("Hyperstack to Stack");
		        %         ij.IJ.run("Make Substack...", "channels=1-1");
		        %         ij.IJ.save(basepath + " " + "-" + "GFP" );% ij.IJ.save(frame_folder + filelist[i] + " " + "-" + "GFP" );
		        %         %ij.IJ.run("Close All");
                % 
                % ij.IJ.open(basepath);
		        %         ij.IJ.run("Make Substack...", "channels=2-2");
		        %         ij.IJ.save(basepath + " " + "-" + "mKate" );
		        %         %ij.IJ.run("Close All");
                % 
                % ij.IJ.open(basepath);
		        %         ij.IJ.run("Make Substack...", "channels=3-3");
		        %         ij.IJ.save(basepath + " " + "-" + "DIC" );
                % 
		        %         ij.IJ.run("Close All");
	                
                                % %ij.IJ.selectImage(basepath);
                                % ij.IJ.run("Set Measurements...", "centroid redirect=None decimal=3");
                                % ij.IJ.run("Measure");
                                % 
                                % ij.IJ.selectWindow(frame);
                                % ij.IJ.run("Close");
                                % %ij.IJ.close(basepath);




            %end
            % ij.IJ.embryo_number = embryo_number;
            % ij.IJ.saveAs("Results" + "_" + embryo_number, "C:/Users/Mario/Desktop/Ppa_pseudocleavage/Results.csv");
            % ij.IJ.run("CloseAll");
    end

end