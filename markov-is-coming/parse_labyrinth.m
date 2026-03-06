function [Labyrinth] = parse_labyrinth(file_path)
    % file_path -> the relative path to a file that needs to
    %              be loaded_graphics_toolkits

    % Labyrinth -> the matrix of all encodings for the labyrinth's walls

    % TODO: parse_labyrinth implementation

    % deschidem fisierul
    fid = fopen(file_path, 'r');

    rows = 0;
    cols = 0;
    % citim dimensiunile labirintului
    dims = fscanf(fid, '%d', 2);
    rows = dims(1);
    cols = dims(2);
    % citim labirintul
    Labyrinth = fscanf(fid, '%d', [cols, rows]);
    Labyrinth = Labyrinth';

    fclose(fid);

end
