function [Error] = ridge_regression_cost_function(Theta, Y, FeMatrix, lambda)
    % Theta -> the vector of weights
    % Y -> the vector with all actual values
    % FeatureMatrix -> the matrix with all training examples
    % lambda -> regularization parameter that controls the amount of
    %           shrinkage applied to the regression coefficients

    % Error -> the error of the regularized cost function

    % TODO: ridge_regression_cost_function implementation

    %Ignoram prima valoare din theta pt ca e 0
    theta = Theta(2:end);

    m = size(Y, 1);

    predictions = FeMatrix * theta;

    %Formula Jl2 de cost
    errors = (predictions - Y).^2;
    J_l2 = (1 / (2 * m)) * sum(errors);

    norm = lambda * sum(theta.^2);

    % cost total
    Error = J_l2 + norm;
end
