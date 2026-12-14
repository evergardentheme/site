{
  stdenv,
  mkShell,

  stylua,
  watchexec,

  inputs, # our inputs
  self ? inputs.self,
}:
mkShell {
  # inputsFrom = [ self.packages.${stdenv.hostPlatform.system}.default ];

  packages = [
    inputs.ebil.packages.${stdenv.hostPlatform.system}.default
    inputs.whiskers.packages.${stdenv.hostPlatform.system}.default
    stylua
    watchexec
  ];
}
