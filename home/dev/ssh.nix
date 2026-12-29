# SSH client config. The private key lives in ~/.ssh and is NOT tracked in
# this repo; only the client configuration is declarative.
{ ... }:

{
  programs.ssh = {
    enable = true;
    # Opt out of the legacy default "Host *" block (OpenSSH's own defaults
    # already cover it); avoids a deprecation warning.
    enableDefaultConfig = false;
    settings."github.com" = {
      User = "git";
      IdentityFile = "~/.ssh/id_ed25519";
      IdentitiesOnly = true;
    };
  };
}
