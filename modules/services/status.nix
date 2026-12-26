{ den, config, ... }:
let
  subdomain = "status";
  domain = "${subdomain}.${config.internal-domain}";
  grafana-port = 8401;
  prometheus-port = 8409;
  node-exporter-port = 8417;
in
{
  den.aspects.services.status = {
    includes = [ den.aspects.sops ];
    webServices.internal.${subdomain} = {
      port = grafana-port;
    };
    nixos = { pkgs, config, ... }:
      let
        nodeExporterDashboardJson = pkgs.fetchurl {
          url = "https://grafana.com/api/dashboards/1860/revisions/46/download";
          hash = "sha256-5Y3cXcU11MkB+U2pZIvD49Wue2946Y4YW86LKJlhzqM=";
        };

        dashboardsDir = pkgs.runCommand "grafana-dashboards" { } ''
          mkdir -p $out
          substitute ${nodeExporterDashboardJson} $out/node-exporter-full.json \
            --replace-quiet '${"\${DS_PROMETHEUS}"}' 'prometheus'
        '';
      in
      {
        sops.secrets.grafana-secret-key.owner = "grafana";
        services = {
          grafana = {
            enable = true;
            settings = {
              security.secret_key = "$__file{${config.sops.secrets.grafana-secret-key.path}}";
              server = {
                http_addr = "127.0.0.1";
                http_port = grafana-port;
                enforce_domain = false;
              };
            };
            provision = {
              enable = true;
              datasources.settings = {
                deleteDatasources = [
                  {
                    name = "Prometheus";
                    orgId = 1;
                  }
                ];
                datasources = [
                  {
                    name = "Prometheus";
                    uid = "prometheus";
                    type = "prometheus";
                    access = "proxy";
                    url = "http://127.0.0.1:${toString prometheus-port}";
                    isDefault = true;
                  }
                ];
              };
              dashboards.settings.providers = [
                {
                  name = "Node Exporter";
                  disableDeletion = true;
                  options = {
                    path = dashboardsDir;
                  };
                }
              ];
            };
          };
          prometheus = {
            enable = true;
            port = prometheus-port;
            exporters = {
              node = {
                enable = true;
                port = node-exporter-port;
              };
            };
            scrapeConfigs = [
              {
                job_name = "node";
                static_configs = [
                  {
                    targets = [ "localhost:${toString node-exporter-port}" ];
                  }
                ];
              }
            ];
          };
        };
      };
  };
}
