{{- define "rest-api.name" -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- end }}