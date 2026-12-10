{
  pkgs,
  ...
}:

{
  packages = [
    pkgs.git
    pkgs.bashInteractive
    pkgs.go-task
  ];

  languages.julia = {
    enable = true;
    package = pkgs.julia-bin.withPackages [
      "Aqua"
      "Test"
      "LanguageServer"
      "Documenter"
      "Revise"
    ];
  };
}
