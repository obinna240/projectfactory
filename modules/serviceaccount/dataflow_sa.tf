resource "google_service_account" "dataflow_sa" {
  account_id   = "dataflow-worker"
  display_name = "Dataflow Worker Service Account"
  project      = var.project_id
}

# The dataflow service account will need the dataflow worker role
resource "google_project_iam_member" "dataflow_worker" {
  project = var.project_id
  role    = "roles/dataflow.worker"
  member  = "serviceAccount:${google_service_account.dataflow_sa.email}"
}

resource "google_project_iam_member" "dataflow_admin" {
  project = var.project_id
  role    = "roles/dataflow.admin"
  member  = "serviceAccount:${google_service_account.dataflow_sa.email}"
}

# Grant access to read from and write to GCS
resource "google_project_iam_member" "storage_object_admin" {
  project = var.project_id
  role    = "roles/storage.objectAdmin"
  member  = "serviceAccount:${google_service_account.dataflow_sa.email}"
}

# Grant access to write to BQ
resource "google_project_iam_member" "bigquery_data_editor" {
  project = var.project_id
  role    = "roles/bigquery.dataEditor"
  member  = "serviceAccount:${google_service_account.dataflow_sa.email}"
}

resource "google_project_iam_member" "artifact_registry_writer" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${google_service_account.dataflow_sa.email}"
}

#Using this because the data flow service account will be a consumer and not a publisher
#doing this allows us to separate producer and consumer concerns and allows for principles of least privilege
resource "google_pubsub_subscription_iam_member" "music_reviews_subscriber" {
  project = var.project_id
  subscription = var.subscription_name
  role    = "roles/pubsub.subscriber"
  member  = "serviceAccount:${google_service_account.dataflow_sa.email}"
}


