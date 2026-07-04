# The Docker provider talks to your LOCAL Docker Engine.
# On Linux this is the unix socket below. No cloud account, no cost.
#
# macOS (Docker Desktop):  "unix:///Users/<you>/.docker/run/docker.sock"
# Windows:                 "npipe:////.//pipe//docker_engine"
provider "docker" {
  host = var.docker_host
}
