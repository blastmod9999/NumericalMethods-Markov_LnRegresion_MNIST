function [Adj] = get_adjacency_matrix (Labyrinth)
    % Labyrinth -> the matrix of all encodings

    % Adj -> the adjacency matrix associated to the given labyrinth

    % TODO: get_adjacency_matrix implementation

    [n, m] = size(Labyrinth);
    num_nodes = n * m;
    %cele 2 coloane pentru nodurile WIN si LOSE
    WIN = num_nodes + 1;
    LOSE = num_nodes + 2;

    %matrice rara asa ca folosim sparse
    Adj = sparse(num_nodes + 2, num_nodes + 2);

    %obinerea adiacentelor este aprox la fel pt amandoua adj/Link 
    %explicatia este in README.md
    for i = 1:n
        for j = 1:m
            node_id = (i - 1) * m + j;
            cell_value = Labyrinth(i, j);

            % Nord
            if bitget(cell_value, 4) == 0

                if i > 1
                    neighbor_id = (i - 2) * m + j;
                    Adj(node_id, neighbor_id) = 1;
                    Adj(neighbor_id, node_id) = 1;
                else
                    Adj(node_id, WIN) = 1;
                end

            end

            % Sud
            if bitget(cell_value, 3) == 0

                if i < n
                    neighbor_id = i * m + j;
                    Adj(node_id, neighbor_id) = 1;
                    Adj(neighbor_id, node_id) = 1;
                else
                    Adj(node_id, WIN) = 1;
                end

            end

            %E
            if bitget(cell_value, 2) == 0

                if j < m
                    neighbor_id = (i - 1) * m + (j + 1);
                    Adj(node_id, neighbor_id) = 1;
                    Adj(neighbor_id, node_id) = 1;
                else
                    Adj(node_id, LOSE) = 1;
                end

            end

            %V
            if bitget(cell_value, 1) == 0

                if j > 1
                    neighbor_id = (i - 1) * m + (j - 1);
                    Adj(node_id, neighbor_id) = 1;
                    Adj(neighbor_id, node_id) = 1;
                else
                    Adj(node_id, LOSE) = 1;
                end

            end

        endfor

    endfor

    Adj(WIN, WIN) = 1;
    Adj(LOSE, LOSE) = 1;
    disp(Adj);

end
