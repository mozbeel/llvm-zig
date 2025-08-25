{ pkgs, lib, config, inputs, ... }:

{
  packages = [ 
    pkgs.git
    pkgs.tree
  ];

  languages.rust = {
    enable = true;
    channel = "stable";
    targets = [ "x86_64-unknown-linux-gnu" "x86_64-pc-windows-msvc" ];
  };

  processes.cargo-watch.exec = "cargo-watch";

}
