// Self-contained Dafny state-machine verification example
module StateMachineBenchmark {
  datatype State = Init | Active | Terminal

  function Step(s: State): State {
    match s
    case Init => Active
    case Active => Terminal
    case Terminal => Terminal
  }

  lemma TerminalAbsorbing()
    ensures Step(Terminal) == Terminal
  {}
}
