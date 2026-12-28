// Local definitions are generalized by a let, and introduced back by assume.

constant symbol A : TYPE;
constant symbol P : A → A → TYPE;
constant symbol c : A;
symbol p x y : P x y;
symbol pc x : P x c;

symbol after (x : A) : P x c ≔
begin
  assume x;
  set y ≔ c;
  generalize x; // Π x:A, let y:A ≔ c in P x y
  assume x y;
  refine pc x // uses y ≔ c
end;

// The definition depends on the generalized variable and is followed by
// other variables.
symbol dep (x : A) : P x x → A → P x x ≔
begin
  assume x;
  set y ≔ x;
  assume h z;
  generalize x;
  assume x y h z;
  refine h
end;

// Generalization of the definition itself.
symbol def (x : A) : P x c ≔
begin
  assume x;
  set y ≔ c;
  generalize y; // let y:A ≔ c in P x y
  assume y;
  refine pc x
end;

// The let can be introduced alone, or be left in the goal.
symbol steps (x : A) : P x c ≔
begin
  assume x;
  set y ≔ c;
  generalize x;
  assume x;
  assume y;
  refine pc x
end;

symbol no_intro (x : A) : P x c ≔
begin
  assume x;
  set y ≔ c;
  generalize x;
  assume x;
  refine pc x
end;

// Products obtained by reduction after a let.
symbol Q : A → TYPE;
rule Q $x ↪ P $x $x → P $x $x;
symbol red (x : A) : Q x ≔
begin
  assume x;
  set y ≔ x;
  generalize x;
  assume x y h;
  refine h
end;
