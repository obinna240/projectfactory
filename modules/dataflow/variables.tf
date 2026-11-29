variable "project_id" {
  type        = string
  description = "GCP project id"
}

variable "region" {
  type        = string
  description = "GCS bucket location"
}

variable "job_name" {
  type        = string
  description = "Streaming dataflow job name"
  default     = "streaming-etl-reviews"
}
