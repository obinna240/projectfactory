resource "google_pubsub_schema" "music_review" {
  name = "music-review-schema"
  type = "AVRO"

  definition = jsonencode({
    type = "record"
    name = "MusicReview"
    namespace = "com.osztech.music"
    fields = [
      {
        name = "song_name"
        type = "string"
      },
      {
        name = "song_id"
        type = "string"
      },
      {
        name = "user_id"
        type = "string"
      },
      {
        name = "review_rating"
        type = "int"
      },
      {
        name    = "review"
        type    = ["null", "string"]
        default = null
      },
      {
        name = "review_timestamp"
        type = [
          "null",
          {
            type        = "long"
            logicalType = "timestamp-millis"
          }
        ]
        default = null
      },
      {
        name    = "review_country"
        type    = ["null", "string"]
        default = null
      },
      {
        name = "review_region"
        type = [
          "null",
          {
            type    = "enum"
            name    = "ReviewRegion"
            symbols = ["EU", "AFRICA", "NAMERICA", "SAMERICA", "ASIA", "AUSTRALIA"]
          }
        ]
        default = null
      },
      {
        name = "genre"
        type = [
          "null",
          {
            type    = "enum"
            name    = "genre"
            symbols = ["RnB", "Rock", "Blues", "Jazz", "Gospel", "Soul", "Afrobeats", "Pop"]
          }
        ]
        default = null
      }
    ]
  })
}

resource "google_pubsub_topic" "music_reviews" {
  project = var.project_id
  depends_on = [google_pubsub_schema.music_review]
  name    = var.topic_name
#  USING json ENCODING FOR NOW TO TEST
  schema_settings {
    schema = google_pubsub_schema.music_review.id
    encoding = "JSON"
  }
}


resource "google_pubsub_subscription" "music_reviews_sub" {
  project              = var.project_id
  name                 = "${var.topic_name}-sub"
  topic                = google_pubsub_topic.music_reviews.id
  ack_deadline_seconds = 20

#  expiration_policy {
#    ttl = "2678400s" # 31 days
#  }
#
#  retry_policy {
#    minimum_backoff = "10s"
#    maximum_backoff = "600s"
#  }
}
