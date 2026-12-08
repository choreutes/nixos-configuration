{
  config,
  pkgs,
  ...
}:

{
  config = {
    services.nextcloud = {
      enable = true;

      config = {
        dbtype = "mysql";
      };

      database.createLocally = true;

      enableImagemagick = false;

      extraApps = with config.services.nextcloud.package.packages.apps; {
        inherit calendar contacts cookbook mail notes tasks;
      };

      extraAppsEnable = true;

      hostName = "cloud.choreutes.de";

      https = true;

      package = pkgs.nextcloud33;
    };
  };
}
