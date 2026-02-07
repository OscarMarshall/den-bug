{ inputs, lib, ... }:
let
  user-conditional =
    {
      user,
      host,
      ...
    }:
    if user.userName == "tux" && !lib.hasSuffix "darwin" host.system then
      {
        homeManager.programs.mpv.enable = true;
      }
    else
      { };
in
{
  den.hosts.x86_64-linux.igloo.users.tux = { };

  # Use aspects to create a **minimal** bug reproduction
  den.aspects.tux.includes = [
    user-conditional
  ];

  # rename "it works", evidently it has bugs
  flake.tests."test it works" =
    let
      expr.mpv-enabled = inputs.self.nixosConfigurations.igloo.config.home-manager.users.tux.programs.mpv.enable;

      expected.mpv-enabled = true;
    in
    {
      inherit expr expected;
    };
}
