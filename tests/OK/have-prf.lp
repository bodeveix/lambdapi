// The tactic #have uses the builtin "Prf".

require open tests.OK.Univ tests.OK.Set tests.OK.Prop tests.OK.Tactic;

symbol test p : π (p ⇒ p) ≔
begin
  assume p hp;
  eval #have "h" p
  { refine hp }
  { refine h }
end;
