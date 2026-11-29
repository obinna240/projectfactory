#resource "google_dataflow_flex_template_job" "dtf_pipeline" {
#  project                      = var.project_id
#  region                       = var.region
#  name                         = var.job_name
#  container_spec_gcs_path      = var.template_gcs_path
#  service_account_email        = var.service_account_email
#  enable_streaming_engine      = true
#  skip_wait_on_job_termination = true
#  on_delete = "drain"
#}

# Custom Flex Template job
#resource "google_dataflow_flex_template_job" "custom_pipeline" {
#  name                    = "custom-etl-pipeline"
#  project                 = var.project_id
#  region                  = var.region
#  container_spec_gcs_path = "gs://${var.template_bucket}/templates/custom-etl/metadata.json"
#
#  parameters = {
#    input_subscription  = "projects/${var.project_id}/subscriptions/${var.subscription_name}"
#    output_table        = "${var.project_id}.${var.dataset_id}.${var.output_table}"
#    temp_location       = "${google_storage_bucket.dataflow_staging.url}/temp"
#    staging_location    = "${google_storage_bucket.dataflow_staging.url}/staging"
#    runner              = "DataflowRunner"
#    experiments         = "enable_prime"
#    sdk_container_image = "${var.region}-docker.pkg.dev/${var.project_id}/dataflow/custom-etl:${var.image_tag}"
#  }
#
#  # Additional experiments and launch options
#  additional_experiments = [
#    "enable_prime",
#    "enable_windmill_service"
#  ]
#
#  labels = {
#    environment = var.environment
#    pipeline    = "custom-etl"
#  }
#
#  on_delete = "drain"
#}