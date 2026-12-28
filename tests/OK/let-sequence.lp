// Sequences of lets introducing intermediate lemmas must not be checked in
// exponential time. Implicit arguments are important here since they generate
// metavariables depending on all the previous lemmas.

constant symbol Prop : TYPE;
injective symbol π : Prop → TYPE;
constant symbol T : TYPE;
constant symbol P : Prop;
constant symbol Q : T → Prop;
constant symbol p : π P;
constant symbol q x : π (Q x);
constant symbol f [a] : π a → π a;
constant symbol g [a] : π a → π a → π a;

// each lemma is used once

symbol once : π P ≔
  let h0 : π P ≔ p in
  let h1 : π P ≔ f h0 in
  let h2 : π P ≔ f h1 in
  let h3 : π P ≔ f h2 in
  let h4 : π P ≔ f h3 in
  let h5 : π P ≔ f h4 in
  let h6 : π P ≔ f h5 in
  let h7 : π P ≔ f h6 in
  let h8 : π P ≔ f h7 in
  let h9 : π P ≔ f h8 in
  let h10 : π P ≔ f h9 in
  let h11 : π P ≔ f h10 in
  let h12 : π P ≔ f h11 in
  let h13 : π P ≔ f h12 in
  let h14 : π P ≔ f h13 in
  let h15 : π P ≔ f h14 in
  let h16 : π P ≔ f h15 in
  let h17 : π P ≔ f h16 in
  let h18 : π P ≔ f h17 in
  let h19 : π P ≔ f h18 in
  let h20 : π P ≔ f h19 in
  let h21 : π P ≔ f h20 in
  let h22 : π P ≔ f h21 in
  let h23 : π P ≔ f h22 in
  let h24 : π P ≔ f h23 in
  let h25 : π P ≔ f h24 in
  let h26 : π P ≔ f h25 in
  let h27 : π P ≔ f h26 in
  let h28 : π P ≔ f h27 in
  let h29 : π P ≔ f h28 in
  let h30 : π P ≔ f h29 in
  let h31 : π P ≔ f h30 in
  let h32 : π P ≔ f h31 in
  let h33 : π P ≔ f h32 in
  let h34 : π P ≔ f h33 in
  let h35 : π P ≔ f h34 in
  let h36 : π P ≔ f h35 in
  let h37 : π P ≔ f h36 in
  let h38 : π P ≔ f h37 in
  let h39 : π P ≔ f h38 in
  h39;

// each lemma is used twice

symbol twice : π P ≔
  let h0 : π P ≔ p in
  let h1 : π P ≔ g h0 h0 in
  let h2 : π P ≔ g h1 h1 in
  let h3 : π P ≔ g h2 h2 in
  let h4 : π P ≔ g h3 h3 in
  let h5 : π P ≔ g h4 h4 in
  let h6 : π P ≔ g h5 h5 in
  let h7 : π P ≔ g h6 h6 in
  let h8 : π P ≔ g h7 h7 in
  let h9 : π P ≔ g h8 h8 in
  let h10 : π P ≔ g h9 h9 in
  let h11 : π P ≔ g h10 h10 in
  let h12 : π P ≔ g h11 h11 in
  let h13 : π P ≔ g h12 h12 in
  let h14 : π P ≔ g h13 h13 in
  let h15 : π P ≔ g h14 h14 in
  let h16 : π P ≔ g h15 h15 in
  let h17 : π P ≔ g h16 h16 in
  let h18 : π P ≔ g h17 h17 in
  let h19 : π P ≔ g h18 h18 in
  let h20 : π P ≔ g h19 h19 in
  let h21 : π P ≔ g h20 h20 in
  let h22 : π P ≔ g h21 h21 in
  let h23 : π P ≔ g h22 h22 in
  let h24 : π P ≔ g h23 h23 in
  let h25 : π P ≔ g h24 h24 in
  let h26 : π P ≔ g h25 h25 in
  let h27 : π P ≔ g h26 h26 in
  let h28 : π P ≔ g h27 h27 in
  let h29 : π P ≔ g h28 h28 in
  let h30 : π P ≔ g h29 h29 in
  let h31 : π P ≔ g h30 h30 in
  let h32 : π P ≔ g h31 h31 in
  let h33 : π P ≔ g h32 h32 in
  let h34 : π P ≔ g h33 h33 in
  let h35 : π P ≔ g h34 h34 in
  let h36 : π P ≔ g h35 h35 in
  let h37 : π P ≔ g h36 h36 in
  let h38 : π P ≔ g h37 h37 in
  let h39 : π P ≔ g h38 h38 in
  h39;

// quantified lemmas, in a proof

opaque symbol quantified : Π x, π (Q x) ≔
begin
  refine
  let h0 : Π x, π (Q x) ≔ λ x, q x in
  let h1 : Π x, π (Q x) ≔ λ x, g (h0 x) (h0 x) in
  let h2 : Π x, π (Q x) ≔ λ x, g (h1 x) (h1 x) in
  let h3 : Π x, π (Q x) ≔ λ x, g (h2 x) (h2 x) in
  let h4 : Π x, π (Q x) ≔ λ x, g (h3 x) (h3 x) in
  let h5 : Π x, π (Q x) ≔ λ x, g (h4 x) (h4 x) in
  let h6 : Π x, π (Q x) ≔ λ x, g (h5 x) (h5 x) in
  let h7 : Π x, π (Q x) ≔ λ x, g (h6 x) (h6 x) in
  let h8 : Π x, π (Q x) ≔ λ x, g (h7 x) (h7 x) in
  let h9 : Π x, π (Q x) ≔ λ x, g (h8 x) (h8 x) in
  let h10 : Π x, π (Q x) ≔ λ x, g (h9 x) (h9 x) in
  let h11 : Π x, π (Q x) ≔ λ x, g (h10 x) (h10 x) in
  let h12 : Π x, π (Q x) ≔ λ x, g (h11 x) (h11 x) in
  let h13 : Π x, π (Q x) ≔ λ x, g (h12 x) (h12 x) in
  let h14 : Π x, π (Q x) ≔ λ x, g (h13 x) (h13 x) in
  let h15 : Π x, π (Q x) ≔ λ x, g (h14 x) (h14 x) in
  let h16 : Π x, π (Q x) ≔ λ x, g (h15 x) (h15 x) in
  let h17 : Π x, π (Q x) ≔ λ x, g (h16 x) (h16 x) in
  let h18 : Π x, π (Q x) ≔ λ x, g (h17 x) (h17 x) in
  let h19 : Π x, π (Q x) ≔ λ x, g (h18 x) (h18 x) in
  let h20 : Π x, π (Q x) ≔ λ x, g (h19 x) (h19 x) in
  let h21 : Π x, π (Q x) ≔ λ x, g (h20 x) (h20 x) in
  let h22 : Π x, π (Q x) ≔ λ x, g (h21 x) (h21 x) in
  let h23 : Π x, π (Q x) ≔ λ x, g (h22 x) (h22 x) in
  let h24 : Π x, π (Q x) ≔ λ x, g (h23 x) (h23 x) in
  let h25 : Π x, π (Q x) ≔ λ x, g (h24 x) (h24 x) in
  let h26 : Π x, π (Q x) ≔ λ x, g (h25 x) (h25 x) in
  let h27 : Π x, π (Q x) ≔ λ x, g (h26 x) (h26 x) in
  let h28 : Π x, π (Q x) ≔ λ x, g (h27 x) (h27 x) in
  let h29 : Π x, π (Q x) ≔ λ x, g (h28 x) (h28 x) in
  let h30 : Π x, π (Q x) ≔ λ x, g (h29 x) (h29 x) in
  let h31 : Π x, π (Q x) ≔ λ x, g (h30 x) (h30 x) in
  let h32 : Π x, π (Q x) ≔ λ x, g (h31 x) (h31 x) in
  let h33 : Π x, π (Q x) ≔ λ x, g (h32 x) (h32 x) in
  let h34 : Π x, π (Q x) ≔ λ x, g (h33 x) (h33 x) in
  let h35 : Π x, π (Q x) ≔ λ x, g (h34 x) (h34 x) in
  let h36 : Π x, π (Q x) ≔ λ x, g (h35 x) (h35 x) in
  let h37 : Π x, π (Q x) ≔ λ x, g (h36 x) (h36 x) in
  let h38 : Π x, π (Q x) ≔ λ x, g (h37 x) (h37 x) in
  let h39 : Π x, π (Q x) ≔ λ x, g (h38 x) (h38 x) in
  h39;
end;
