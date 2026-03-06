function [G, c] = get_Jacobi_parameters (Link)
	% Link -> the link matrix (edge with probabilities matrix)

  % G -> iteration matrix
	% c -> iteration vector

  % TODO: get_Jacobi_parameters

  [max_n, max_m] = size(Link);

  %pt jacobi ignoram win si lose
  n = max_n-2;
  m = max_n-2;
  G = zeros(n,m);
  for i = 1:n
    for j = 1:m
      G(i,j) = Link(i,j);
      %%printf("%d ",Link(i,j));
    endfor
    %%printf("\n");
  endfor

  c = zeros(n,1);
  for i=1:n
    c(i,1) = Link(i,m+1);
  endfor
  disp(c);
  disp(G);


end
