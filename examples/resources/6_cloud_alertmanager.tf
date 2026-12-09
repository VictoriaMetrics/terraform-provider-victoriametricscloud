# Create a VictoriaMetrics-hosted Alertmanager notifier
resource "victoriametricscloud_cloud_alertmanager" "hosted" {
  name   = "Hosted Alertmanager"
  config = file("${path.module}/cloud_alertmanager.yaml")

  # Referenced from config's templates: list as custom.tmpl.
  templates = file("${path.module}/cloud_alertmanager_slack.tmpl")
}
