function [Y, InitialMatrix] = parse_csv_file(file_path)
    % path -> a relative path to the .csv file

    % Y -> the vector with all actual values
    % InitialMatrix -> the matrix that must be transformed

    % TODO: parse_csv_file implementation

    %deschidem fisierul
    fid = fopen(file_path, 'r');

    %citim prima linie care nu ne intereseaza
    aux = fgetl(fid);

    %La fel ca in parse normal facem cell
    InitialMatrix = {};
    Y = [];

    %Ca in C citim pana la EOF
    while ~feof(fid)
        line = fgetl(fid);

        if line == -1
            break;
        end

        %fiind un csv elementele sunt separate prin virgula
        data = strsplit(strtrim(line), ',');

        % Pubem pretul in Y
        Y = [Y; str2double(data{1})];

        % De la 2 pana la finalul liniei le punem in cell uri
        %dam skip la Y
        InitialMatrix = [InitialMatrix; data(2:end)];
    endwhile

    fclose(fid);

end
