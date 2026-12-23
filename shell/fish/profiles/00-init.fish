# Unload direnv state inherited from parent shell
if status is-interactive && set -q DIRENV_DIFF && command -q direnv
  sh -c 'cd / && direnv export fish' 2>/dev/null | source
end

if test -x /run/current-system/sw/bin/nix
  # Nix has its environment variables set for zsh
  for line in (sudo -u $USER -i zsh -c 'env' | grep -v -E '^(SUDO_.*|_|PWD|OLDPWD|SHLVL)=')
    set item (string split -m 1 '=' $line)
    set -gx $item[1] $item[2]
    # echo "Exported key $item[1] = $item[2]"
  end
else
  # Fallback for non-nix environments
  fish_add_path -g --move --prepend --path ~/.local/bin ~/.cargo/bin
end

if test -x /opt/homebrew/bin/brew
  eval $(/opt/homebrew/bin/brew shellenv)
  set -gx HOMEBREW_NO_ENV_HINTS true
  # Make it lowest priority in paths
  fish_add_path -g --move --append --path /opt/homebrew/bin /opt/homebrew/sbin
end
