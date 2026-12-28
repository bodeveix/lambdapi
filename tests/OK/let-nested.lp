// Lets nested in the definitions of other lets must not be checked in
// exponential time. Implicit arguments are important here since they generate
// metavariables whose types contain the definitions of the lets.

constant symbol Prop : TYPE;
injective symbol π : Prop → TYPE;
constant symbol P : Prop;
constant symbol p : π P;
constant symbol f [a] : π a → π a;

symbol nested : π P ≔
  let h40 : π P ≔
  let h39 : π P ≔
  let h38 : π P ≔
  let h37 : π P ≔
  let h36 : π P ≔
  let h35 : π P ≔
  let h34 : π P ≔
  let h33 : π P ≔
  let h32 : π P ≔
  let h31 : π P ≔
  let h30 : π P ≔
  let h29 : π P ≔
  let h28 : π P ≔
  let h27 : π P ≔
  let h26 : π P ≔
  let h25 : π P ≔
  let h24 : π P ≔
  let h23 : π P ≔
  let h22 : π P ≔
  let h21 : π P ≔
  let h20 : π P ≔
  let h19 : π P ≔
  let h18 : π P ≔
  let h17 : π P ≔
  let h16 : π P ≔
  let h15 : π P ≔
  let h14 : π P ≔
  let h13 : π P ≔
  let h12 : π P ≔
  let h11 : π P ≔
  let h10 : π P ≔
  let h9 : π P ≔
  let h8 : π P ≔
  let h7 : π P ≔
  let h6 : π P ≔
  let h5 : π P ≔
  let h4 : π P ≔
  let h3 : π P ≔
  let h2 : π P ≔
  let h1 : π P ≔
  p
  in f h1
  in f h2
  in f h3
  in f h4
  in f h5
  in f h6
  in f h7
  in f h8
  in f h9
  in f h10
  in f h11
  in f h12
  in f h13
  in f h14
  in f h15
  in f h16
  in f h17
  in f h18
  in f h19
  in f h20
  in f h21
  in f h22
  in f h23
  in f h24
  in f h25
  in f h26
  in f h27
  in f h28
  in f h29
  in f h30
  in f h31
  in f h32
  in f h33
  in f h34
  in f h35
  in f h36
  in f h37
  in f h38
  in f h39
  in f h40;
