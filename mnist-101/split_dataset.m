function [X_train, y_train, X_test, y_test] = split_dataset(X, y, percent)
    % X -> the loaded dataset with all training examples
    % y -> the corresponding labels
    % percent -> fraction of training examples to be put in training dataset

    % X_[train|test] -> the datasets for training and test respectively
    % y_[train|test] -> the corresponding labels

    % Example: [X, y] has 1000 training examples with labels and percent = 0.85
    %           -> X_train will have 850 examples
    %           -> X_test will have the other 150 examples

    % TODO: split_dataset implementation

    m = size(X, 1);                     
    
    % folosim randperm din octave
    shuffled_indices = randperm(m);      
    
    % Calculează indexul de split
    k = round(percent * m);             
    
    % impartim cele 2 seturi
    train_half = shuffled_indices(1:k);   
    test_half = shuffled_indices(k+1:end);
    
    
    X_train = X(train_half, :);
    y_train = y(train_half, :);
    X_test = X(test_half, :);
    y_test = y(test_half, :);
end