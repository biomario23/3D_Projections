

clear all, close all

javaaddpath 'C:\Program Files\MATLAB\R2023b\java\jar\mij.jar'
javaaddpath 'C:\Program Files\MATLAB\R2023b\java\jar\ij.jar'

% Starting ImageJ %
%MIJ.start;


path = "C:\Users\Mario\Desktop\Delete_v2.2\Segmentation\Masks\";
%roots = ['C:\Users\Mario\\Desktop\Ppa_pseudocleavage\Pseudocleavage tracking'];


%for i = 1:length (frame_folder); %this loop is for runing the different directories (conditions) that we have in the matrix of strings (Bin.mat document in result folder).

    %filename = '*.tiff'; %here the intermediate forlder is called "Final..."
	%string_frame = {frame_folder.name};

Mask = dir(path);
Mask = Mask(~ismember({Mask.name},{'.','..'}));
    for j = 1:length (Mask);
        Final_path = fullfile(path, Mask(j).name); %, '*.tif'); %globbing notation *Final* finds any folder containing the word between asterisks.
        frames = dir(Final_path);
        embryo = Mask(j);
        embryo_number = embryo.name;
        embryo_number = string(embryo_number);
        %MIJ.start;
            for k = 1:length (frames);
                
                basepath = fullfile(frames(k).folder, frames(k).name);
                frame = frames(k).name;
                
                MIJ.start;
                ij.IJ.open(basepath);
                %ij.IJ.selectImage(basepath);
                ij.IJ.run("Set Measurements...", "area perimeter fit shape redirect=None decimal=3");
                ij.IJ.run("Analyze Particles...", "display summarize add composite");

                ij.IJ.selectWindow(frame);
                ij.IJ.run("Close");
                %ij.IJ.close(basepath);




            end
            % ij.IJ.embryo_number = embryo_number;
            % ij.IJ.save("Results" + "_" + embryo_number, "C:\Users\Mario\Desktop\Comp_3D\");
            % ij.IJ.run("CloseAll");
    end


Results = readtable("C:\Users\Mario\Desktop\Comp_3D\Results.csv");
Res_20um = Results{[1:4], 8};
mean_20 = mean(Res_20um);
std_20 = std(Res_20um);

Res_25um = Results{[5:10], 8};
mean_25 = mean(Res_25um);
std_25 = std(Res_25um);

Res_Agar = Results{[11:27], 8};
mean_Agar = mean(Res_Agar);
std_Agar = std(Res_Agar);


%  box plots for data vectors of varying length by using a grouping
%  variable. Create a grouping variable that assigns the same value to rows that correspond to the same vector in x
X = [Res_20um; Res_25um; Res_Agar];
group = [repmat(1, length(Res_20um), 1); repmat(2, length(Res_25um), 1); repmat(3, length(Res_Agar), 1)]; %

figure;
boxplot(X, group, 'Labels',{'20um', '25um', 'Agar'});

% xlabel('Variables');
% ylabel('Values');
% title('Boxplot for Three Variables');
% grid on;







% %X= [1, 2, 3];
% 
% g1 = repmat({'First'});
% g2 = repmat({'Second'});
% g3 = repmat({'Third'});
% g = [g1; g2; g3];
% 



% 
% figure();
% boxplot(Res_20um);
% hold on
% boxplot(Res_25um);
% boxplot(Res_Agar);
% 
% figure();
% h = bar([mean(Res_20um, 'Omitnan'); mean(Res_25um, 'Omitnan'); mean(Res_Agar, 'Omitnan')]);
% hold on
% h(1).FaceColor = 'm'; % magenta 20um
% h(2).FaceColor = 'c'; % cyan for 25um
% h(3).FaceColor = 'k'; % black for Agar
% 
% 
% errorbar(Res_20um, mean_20, std_20, 'Color', "m");
% errorbar(Res_25um, mean_25, std_25, 'Color', "c");
% errorbar(Res_Agar, mean_Agar, std_Agar, 'Color', "k");
% 


