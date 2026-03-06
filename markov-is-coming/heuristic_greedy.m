function path = heuristic_greedy(start_position, probabilities, adjacency_matrix)
    % start_position -> the starting point in the labyrinth
    % probabilities -> vector of associated probabilities: including WIN and LOSE
    % Adj -> adjacency matrix

    % path -> the states chosen by the algorithm

    % TODO: heuristic_greedy implementation

    % număr total de noduri
    num_nodes = size(adjacency_matrix, 1); 
    WIN = num_nodes - 1;

    %Algo: Greedy Heuristic pseudocod
    visited = false(num_nodes, 1);
    path = start_position;
    visited(start_position) = true;

    while ~isempty(path)
        position = path(end); 
        % Verificam dacă am ajuns la WIN
        if position == WIN
            return;
        end

        neighbors = find(adjacency_matrix(position, :) ~= 0);
        unvisited_neighbors = neighbors(~visited(neighbors));

        if isempty(unvisited_neighbors)
            %DACA nu are vecini nevizitati stergem.
            path(end) = [];
        else
            
            %gasim vecinul nevizitat cu probabilitate maxima de win.
            [~, val] = max(probabilities(unvisited_neighbors));
            neigh = unvisited_neighbors(val);

            visited(neigh) = true;
            path = [path, neigh];
        end

    endwhile

end
