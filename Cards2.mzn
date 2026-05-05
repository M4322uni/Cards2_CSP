array[_] of int: Cards;
int: D;
int: N = length(Cards);
int: M = max(Cards);
array[1..N] of var 1..M: X;
var 2..N-D-1: A;
var 1..D-1: K;

constraint assert(N > 0, "The lenght of the Cards array must be "
                          ++ "strictly greater than zero");

constraint assert(min(Cards) > 0, "The Cards array must contain values "
                          ++ "strictly greater than zero");

constraint assert(D > 0, "D must be strictly greater than zero");

constraint forall(n in 1..M) (count(X, n) = count(Cards, n));

constraint forall(i in 1..N-1) 
  (X[i] != X[i+1] /\ (X[i] < X[i+1] <-> (i+1 <= A \/ (i >= A+D-K /\ i+1 <= A+D))));
  
solve satisfy;

output show(X);