function [Link] = get_link_matrix(Labyrinth)
    % Labyrinth -> the matrix of all encodings

    % Link -> the link matrix associated to the given labyrinth

    % TODO: get_link_matrix implementation

    [n, m] = size(Labyrinth);
    num_nodes = n * m;
    %cele 2 coloane pentru nodurile WIN si LOSE
    WIN = num_nodes + 1;
    LOSE = num_nodes + 2;

    %matrice rara asa ca folosim sparse
    Link = sparse(num_nodes + 2, num_nodes + 2);

    %obinerea adiacentelor este aprox la fel pt amandoua adj/Link 
    %explicatia este in README.md
    for i = 1:n
        for j = 1:m
            node_id = (i - 1) * m + j;
            cell_value = Labyrinth(i, j);

            %N
            if bitget(cell_value, 4) == 0

                if i > 1
                    neighbor_id = (i - 2) * m + j;
                    Link(node_id, neighbor_id) = 1;
                else
                    Link(node_id, WIN) = 1;
                end

            end

            %S
            if bitget(cell_value, 3) == 0

                if i < n
                    neighbor_id = i * m + j;
                    Link(node_id, neighbor_id) = 1;
                else
                    Link(node_id, WIN) = 1;
                end

            end

            %E
            if bitget(cell_value, 2) == 0

                if j < m
                    neighbor_id = (i - 1) * m + (j + 1);
                    Link(node_id, neighbor_id) = 1;
                else
                    Link(node_id, LOSE) = 1;
                end

            end

            %V
            if bitget(cell_value, 1) == 0

                if j > 1
                    neighbor_id = (i - 1) * m + (j - 1);
                    Link(node_id, neighbor_id) = 1;
                else
                    Link(node_id, LOSE) = 1;
                end

            end

        end

    end

    Link(WIN, WIN) = 1;
    Link(LOSE, LOSE) = 1;

    %Singura diferenta fata de adj este ca trb sa impartim 
    %la cate posibilitati are fiecare celula.
    SUM_MOVES = zeros(num_nodes + 2, 1);

    for i = 1:num_nodes

        for j = 1:num_nodes + 2

            if Link(i, j) == 1
                SUM_MOVES(i, 1) += 1;
            endif

        endfor

    endfor

    for i = 1:num_nodes + 2

        if SUM_MOVES(i) > 0
            Link(i, :) = Link(i, :) / SUM_MOVES(i);
        end

    end

end
