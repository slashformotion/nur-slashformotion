{
  lib,
  fetchFromGitHub,
  rustPlatform,
  python3,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "beancount-format";
  version = "0.2.2";

  src = fetchFromGitHub {
    owner = "trim21";
    repo = "beancount-format";
    tag = "v${finalAttrs.version}";
    hash = "sha256-blVxEiFWmRl8hLTMIX/JrAZi9Rd8bKmrQPYCJObwGEQ=";
  };

  cargoHash = "sha256-ROm97txL7bTVEwyTW/cUfz5KKS900ukuHNLXXrlvu20=";

  nativeBuildInputs = [
    python3
  ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "v([0-9.]+)"
    ];
  };

  doInstallCheck = true;
  postInstallCheck = ''
    $out/bin/beancount-format --help > /dev/null
  '';

  meta = {
    description = "Beancount formater written in rust";
    mainProgram = "beancount-format";
    homepage = "https://github.com/trim21/beancount-format";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ slashformotion ];
  };
})
