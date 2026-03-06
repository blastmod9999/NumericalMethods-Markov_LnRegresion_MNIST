function [Error] = linear_regression_cost_function(Theta, Y, FeatureMatrix)
    % Theta -> the vector of weights
    % Y -> the vector with all actual values
    % FeatureMatrix -> the matrix with all training examples

    % Error -> the error of the regularized cost function

    % TODO: linear_regression_cost_function implementation

    % adaugam o coloana de 1 pentru theta 0
    FeatureMatrix = [ones(size(FeatureMatrix, 1), 1), FeatureMatrix];

    %idem lasso cost
    X = FeatureMatrix * Theta;

    m = length(Y);

    Error = (1 / (2 * m)) * sum((X - Y).^2);
end
