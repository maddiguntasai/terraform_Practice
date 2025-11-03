# Bucket creation

resource "google_storage_bucket" "website" {
    name = "example_terraform_bucket_creation"
    location = "US"
}

# making objects public

resource "google_storage_bucket_iam_member" "public_read" {
  bucket = google_storage_bucket.website.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}


# uploading the file

resource "google_storage_bucket_object" "static_site_src" {
    name = "index.html"
    source = "../website/index.html"
    bucket = google_storage_bucket.website.name
    content_type = "text/html"
}

