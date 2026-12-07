{{- define "tucano.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "tucano.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "tucano.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "tucano.labels" -}}
app.kubernetes.io/name: {{ include "tucano.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end -}}
