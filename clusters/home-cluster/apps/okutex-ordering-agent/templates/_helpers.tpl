{{/*
Expand the name of the chart.
*/}}
{{- define "okutex-ordering-agent.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "okutex-ordering-agent.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "okutex-ordering-agent.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "okutex-ordering-agent.labels" -}}
helm.sh/chart: {{ include "okutex-ordering-agent.chart" . }}
{{ include "okutex-ordering-agent.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels (ohne component, das setzt jedes Template selbst)
*/}}
{{- define "okutex-ordering-agent.selectorLabels" -}}
app.kubernetes.io/name: {{ include "okutex-ordering-agent.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Name der Whaloc Ressourcen
*/}}
{{- define "okutex-ordering-agent.whaloc" -}}
{{- printf "%s-whaloc" (include "okutex-ordering-agent.fullname" .) }}
{{- end }}
