package kubernetes.admission

deny[msg] {
  input.request.kind.kind == "Deployment"
  not input.request.object.metadata.labels["owner"]
  msg := "Deployment sem label 'owner'"
}
