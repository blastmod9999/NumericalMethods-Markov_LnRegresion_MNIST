function [x, err, steps] = perform_iterative (G, c, x0, tol, max_steps)
	% G -> iteration matrix
	% c -> iteration vector
	% x0 -> initial solution
	% tol -> accepted tolerance (norm of the difference between two solutions)
	% max_steps -> the maximum number of iterations

	% x -> final solution
	% err -> last calculated difference (as an euclidean norm)
	% steps -> actual number of steps performed

   % TODO: perform_iterative implementation

    % metoda iterativa de rezolvare a sistemului de ecuatii
    % sursa : cartea de algoritmi de pe moodle Jacobi
    n = length(G);
    x = x0;
    steps = 1;

    for k = 1 : max_steps
        %vectorizam pt optimizare.
        new_x = G * x + c;
        if norm(new_x - x) < tol
            break
        end
        x = new_x;
        steps = steps + 1;
    endfor
    err = norm(new_x - x);

end