function [Y, InitialMatrix] = parse_data_set_file(file_path)
    % path -> a relative path to the .txt file

    % Y -> the vector with all actual values
    % InitialMatrix -> the matrix that must be transformed

    % TODO: parse_data_set_file implementation

    %deschidem fisierul
    fid = fopen(file_path, 'r');

    %scanam m si n de pe prima linie
    mn = sscanf(fgetl(fid), '%d %d');
    m = mn(1);
    n = mn(2);

    Y = zeros(m, 1);

    %Initializam matricea cu Cell pentru a putea stoca si stringuri
    InitialMatrix = cell(m, n + 1);

    for i = 1:m
        %citim element cu element de pe linie 
        %ca mai apoi sa verificam daca e numar sau string
        %asumam ca daca prima valoare dintr o coloana este
        %numar asta inseamna ca toata coloana e de numere
        data = strsplit(strtrim(fgetl(fid)));

        Y(i) = str2double(data{1});

        for j = 1:n
            val = str2double(data{j + 1});
            %verificam daca e numar sau string
            if isnumeric(val)
                InitialMatrix{i, j + 1} = data{j + 1};
            else
                InitialMatrix{i, j + 1} = val;
            end

        endfor

    endfor

    disp(Y);
    disp(InitialMatrix);
    fclose(fid);
endfunction
