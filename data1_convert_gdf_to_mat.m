   eeglab nogui;

   gdf_file = '../datasets/BCICIV_2a_gdf/A01T.gdf';
   mat_file = '../datasets/A01T.mat';

   [signals, header] = sload(gdf_file);

   fs     = header.SampleRate;
   labels = header.Label;
   events = header.EVENT;

   save(mat_file, 'signals', 'fs', 'labels', 'events');
   fprintf('Saved: %d samples, %d channels, %d Hz\n', size(signals,1), size(signals,2), fs);
