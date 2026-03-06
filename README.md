# Nica-Antonio-Ionut 313CA

Tema 1 Metode Numerice


## Linear Regression

parse_csv_file
  Prima oara se citeste linia care nu ne intereseaza , specifica csv cu pret, apartamente etc...
  apoi initializam matricea tot cu cell exact ca la citirea din fisier text normal, astfel stocam 
  si string si numere apoi citim linie cu linie , o impartim prin separatorul ',' (tipic csv)
  daca primul element este numar consideram toata coloana de numere , pt transformarea unui 
  numar citit ca string in numar se foloseste str2double.

parse_data_set_file
  Asemanator cu parse_csv_file acesta se ocupa de ciirea din text simplu
  se citesc dimensiunile. Se initializeaza cu Cell matricea idem csv, 
  citim element cu element de pe linie 
  ca mai apoi sa verificam daca e numar sau string
  asumam ca daca prima valoare dintr o coloana este
  numar asta inseamna ca toata coloana e de numere
  pt transformarea unui 
  numar citit ca string in numar se foloseste str2double.
  totodata se verifica daca este numar cu : isnumeric

prepare_for_regression
  Transforma matricea initiala intr o matrice normala doar cu numere
  se citeste matricea initiala si se verifica de fiecare data primul element
  daca este numar sau nu astfel se adauga direct sau trece prin o prelucrare
  datorita faptului ca pt furnished/semi/... se adauga 2 stari 1 0 / 0 0 etc
  vom folosi o vector  auxiliar pt adaugarea a 2 elemente la end fara sa 
  se suprapuna ulterior , totodata acesta este si motivul utilizarii unui 
  while si nu al unui for. Se foloseste isempty pe vectorul 2 pt a ne da seama daca se adauga
  un simplu 1 sau 0 de la yes respectiv no sau secventa de 0 1 / 0 0 etc...
  (cell2mat) converteste din cell in array normal (matrice_col) pt ca vrem sa scapam de cell
  si sa trecem la matrice normala.

gradient_descent
  Se aplica met gradient descent din enunt

linear_regression_cost_function
  Calculeaza costul pentru regresie liniara folosind formula din enunt.

lasso_regression_cost_function
  Calculeaza costul L1 dupa formula din enunt

ridge_regression_cost_function
  Calculeaza costul Ridge L2 Dupa formula din enunt

normal_equation
  Folosind metoda Gradientului conjugat si a pseudocodului oferit
  se calculeaza vectorul Tetha. (weights array)


## Markov is Coming

parse_labyrinth
  Deschide fisierul si citeste labirintul intr o matrice .

get_adjacency_matrix / get_link_matrix
  Matricea de adiacenta si Link matrix sunt foarte similare , singura diferenta este ca la Link
  se imparte fiecare element de pe linii la numarul acestora , dand astfel sanse diferite .
  Implementarea se bazeaza pe codificarea labirintului , 4 biti , fiecare pozitie ne spune daca
  exista zid la N/S/E/V/ Astfel folosind functia bitget() pe un numar si dand ui bitul pe care vrem
  sa il verificam ex bitul 4 daca acesta este 0 inseamna ca nu avem gard la N astfel putem sa ne mutam
  in acea celula , astfel in matricea de adiacenta atribuim vecinului si nodului curent val 1.
  De fiecare ddata se verifica si pozitia WIN si se mai verifica sa ramanem in matrice.
  In ambele cazuri matricile sunt matrice RARE si sunt stocate folosind sparse
  La adj se returneaza direct , la Link se mai impart elementele la vectorul de SUM de pe fiecare coloana
  acesta este suma tuturor miscarilor ce poate sa le faca fiecare linie.



get_Jacobi_parameters
    obtinem parametrii Jacobi Ignoram cele 2 stari WIN si LOSE din matricea Link pentru G si punem fiecare lement in el
    iar pentru c luam coloana WIN si o atribuim direct . 

perform_iterative
  Se aplica metoda iterativa Jacobi.

heuristic_greedy
  Se transcrie pseudocodul furnizat in enunt.

decode_path
  decodeaza arrayul de stari in perechi linie,coloana si ignorand linia de WIN
  apoi se face o tranzitie de la index la linie / coloana 
  https://stackoverflow.com/questions/11821899/how-to-get-row-and-column-from-index
  folosind mod si floor pt modulo respectiv aproximare.



## MNIST-101

load_dataset
  incarca x si y datasetul de tip matlab

split_dataset
  Functia de split foloseste randperm pt a genera o pereche de permutari random a indexilor
  apoi gaseste jumatatea dupa procentajul primit si le imparte corespunzator
  catre invatare si testare.
