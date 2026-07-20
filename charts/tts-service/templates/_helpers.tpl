{{- define "tts-service.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "tts-service.labels" -}}
app.kubernetes.io/part-of: tts
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
{{- end }}

{{- define "tts-service.apiImage" -}}
{{- if .Values.api.image.digest -}}
{{ printf "%s@%s" .Values.api.image.repository .Values.api.image.digest }}
{{- else -}}
{{ printf "%s:%s" .Values.api.image.repository .Values.api.image.tag }}
{{- end -}}
{{- end }}

{{- define "tts-service.webImage" -}}
{{- if .Values.web.image.digest -}}
{{ printf "%s@%s" .Values.web.image.repository .Values.web.image.digest }}
{{- else -}}
{{ printf "%s:%s" .Values.web.image.repository .Values.web.image.tag }}
{{- end -}}
{{- end }}
