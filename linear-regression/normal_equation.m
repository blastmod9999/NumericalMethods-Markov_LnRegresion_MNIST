function [Theta] = normal_equation(FeatureMatrix, Y, tol, iter)
    % FeatureMatrix -> the matrix with all training examples
    % Y -> the vector with all actual values
    % tol -> the learning rate
    % iter -> the number of iterations
    % tol -> the tolerance level for convergence of the conjugate gradient method

    % Theta -> the vector of weights

    % TODO: normal_equation implementation

    %implementarea algoritmului dat in pseudocod

    %Matrice semipozitiv definita
    A = FeatureMatrix' * FeatureMatrix;
    b = FeatureMatrix' * Y;

    n = size(FeatureMatrix, 2);
    x = zeros(n, 1);

    r = b - A * x;
    v = r;
    tol_squared = tol^2;
    k = 1;

    while k <= iter && (r' * r) > tol_squared

        t = (r' * r) / (v' * A * v);
        x = x + t * v;
        new_r = r - t * A * v;

        %verificam toleranta
        if (new_r' * new_r) < tol_squared
            break;
        end

        s = (new_r' * new_r) / (r' * r);
        v = new_r + s * v;
        r = new_r;
        k = k + 1;
    endwhile

    %Ignoram prima valoare din theta pt ca e 0
    x_new = zeros(n + 1, 1);
    x_new(2:end) = x;
    Theta = x_new;

end
