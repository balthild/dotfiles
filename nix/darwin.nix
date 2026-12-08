{ inputs, pkgs, ... }:

{
  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # Set Git commit hash for darwin-version.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";

  # Custom packages.
  nixpkgs.overlays = [ (import ./overlays) ];

  # Packages in the system profile.
  environment.systemPackages = with pkgs; [
    coreutils-full
    git
    git-credential-manager
    git-crypt
    git-lfs
  ];

  # Required by some `system.defaults.*` settings.
  system.primaryUser = "balthild";

  # Configure users.
  users.users."balthild" = {
    name = "balthild";
    home = "/Users/balthild";
  };

  # Configure home-manager.
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.users."balthild" = import ./home.nix;

  # Grant privileges of accessing the nix-daemon.
  nix.settings.trusted-users = [ "root" "@admin" ];

  # Replace nix with lix.
  nix.package = pkgs.lixPackageSets.stable.lix;

  # Eliminate warnings of "Nix search path entry does not exist".
  nix.channel.enable = false;

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Scheduled tasks for the nix store.
  nix.gc.automatic = true;
  nix.optimise.automatic = true;

	# Disable global registry except for nixpkgs.
	nix.settings.flake-registry = "";
	nix.registry = {
		nixpkgs.flake = inputs.nixpkgs;
	};

  # Dock and Mission Control.
  system.defaults.dock.orientation = "left";
  system.defaults.dock.show-recents = false;
  system.defaults.dock.mru-spaces = false;
  system.defaults.dock.expose-group-apps = false;
  system.defaults.dock.wvous-bl-corner = 2;
  system.defaults.dock.wvous-br-corner = 11;
  system.defaults.NSGlobalDomain.AppleSpacesSwitchOnActivate = false;

  # Locale.
  system.defaults.NSGlobalDomain.AppleICUForce24HourTime = true;
  system.defaults.NSGlobalDomain.AppleMeasurementUnits = "Centimeters";
  system.defaults.NSGlobalDomain.AppleTemperatureUnit = "Celsius";
  system.defaults.NSGlobalDomain.AppleMetricUnits = 1;

  # Keyboard.
  system.defaults.NSGlobalDomain.ApplePressAndHoldEnabled = false;
  system.defaults.NSGlobalDomain.InitialKeyRepeat = 30;
  system.defaults.NSGlobalDomain.KeyRepeat = 2;
  system.defaults.NSGlobalDomain.NSAutomaticCapitalizationEnabled = false;
  system.defaults.NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;

	# Mouse and Trackpad.
	system.defaults.CustomUserPreferences.NSGlobalDomain."com.apple.trackpad.scaling" = 1.5;
	system.defaults.CustomUserPreferences.NSGlobalDomain."com.apple.trackpad.scrolling" = 0.4412;
	system.defaults.CustomUserPreferences.NSGlobalDomain."com.apple.mouse.scaling" = 2.0;
	system.defaults.CustomUserPreferences.NSGlobalDomain."com.apple.mouse.linear" = false;

  # Other.
  system.defaults.NSGlobalDomain.AppleShowAllExtensions = true;
  system.defaults.SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;
}
