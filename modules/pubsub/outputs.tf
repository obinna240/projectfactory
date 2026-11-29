output "topic_name" {
  value = google_pubsub_topic.music_reviews.name
}

output "subscription_name" {
  value = google_pubsub_subscription.music_reviews_sub.name
}