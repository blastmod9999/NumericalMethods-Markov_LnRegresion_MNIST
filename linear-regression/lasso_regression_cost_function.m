function [Error] = lasso_regression_cost_function(Theta, Y, FeMatrix, lambda)
    % Theta -> the vector of weights
    % Y -> the vector with all actual values
    % FeatureMatrix -> the matrix with all training examples
    % lambda -> regularization parameter that controls the amount of
    %           shrinkage applied to the regression coefficients

    % Error -> the error of the regularized cost function

    % TODO: lasso_regression_cost_function implementation

    m = size(FeMatrix, 1);

    %Ignoram prima valoare din theta pt ca e 0
    theta = Theta(2:end);

    aux = FeMatrix * theta;

    %Formula Jl1 de cost
    eroare = (aux - Y).^2;
    J_l1 = sum(eroare) / m;

    norm_l1 = lambda * sum(abs(theta));

    %  cost Total
    Error = J_l1 + norm_l1;
end
