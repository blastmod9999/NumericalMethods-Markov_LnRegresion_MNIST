function [Theta] = gradient_descent(FeatureMatrix, Y, n, m, alpha, iter)
    % FeatureMatrix -> the matrix with all training examples
    % Y -> the vector with all actual values
    % n -> the number of predictors
    % m -> the number of trainings
    % alpha -> the learning rate
    % iter -> the number of iterations

    % Theta -> the vector of weights

    % TODO: gradient_descent implementation

    Theta = zeros(n + 1, 1); 

    %Ignoram prima valoare 
    FeatureMatrix = [zeros(size(FeatureMatrix, 1), 1), FeatureMatrix];

    %se aplica formula din enunt
    for i = 1:iter
        X = FeatureMatrix * Theta;

        eroare = X - Y;

        J_grd = (1 / m) * (FeatureMatrix' * eroare);

        Theta = Theta - alpha * J_grd;
    endfor

end
