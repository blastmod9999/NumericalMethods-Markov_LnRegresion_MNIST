function [FeatureMatrix] = prepare_for_regression(InitialMatrix)
    % InitialMatrix -> the matrix that must be transformed

    % FeatureMatrix -> the matrix with all training examples

    % TODO: prepare_for_regression implementation

    [m, n] = size(InitialMatrix);
    FeatureMatrix = [];

    j = 1;

    while j <= n
        col = InitialMatrix(:, j);
        first_val = col{1};
        %verificam daca prima valoare este un numar
        %daca da , toata coloana este cu numere
        if isnumeric(first_val)
            numeric_col = cell2mat(col);
            FeatureMatrix = [FeatureMatrix numeric_col];
        else
            temp_col1 = zeros(m, 1);
            temp_col2 = []; % pentru furnished
            %verificam ce fel de text este
            %daca avem un text de tipul yes/no sau furnished/unfurnished
            for i = 1:m
                value = col{i};

                if strcmp(value, 'yes')
                    temp_col1(i) = 1;
                elseif strcmp(value, 'no')
                    temp_col1(i) = 0;
                elseif strcmp(value, 'semi-furnished')
                    temp_col1(i) = 1;
                    temp_col2(i, 1) = 0;
                elseif strcmp(value, 'unfurnished')
                    temp_col1(i) = 0;
                    temp_col2(i, 1) = 1;
                elseif strcmp(value, 'furnished')
                    temp_col1(i) = 0;
                    temp_col2(i, 1) = 0;
                else
                    temp_col1(i) = str2double(value);
                end

            endfor

            FeatureMatrix = [FeatureMatrix temp_col1];
            %Verificam daca temp_col2 are valori daca are o adaugam si pe ea
            if ~isempty(temp_col2)
                FeatureMatrix = [FeatureMatrix temp_col2];
            end

        end

        j = j + 1;
    endwhile

end
