{ ... }: {
  flake-file.inputs = {
    zirco-pkgs = {
      url = "github:zirco-lang/zrc";
      # does not follow, since we use the binary cache
    };
  };
}
