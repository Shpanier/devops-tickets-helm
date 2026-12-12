{{/* The labels that pick this release's pods: the Deployment's selector and the Service's. */}}
{{- define "tickets.selectorLabels" -}}
app.kubernetes.io/name: tickets
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{/* Every object of the release gets these. */}}
{{- define "tickets.labels" -}}
{{ include "tickets.selectorLabels" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end -}}
