# Firestore Client ID ad reader

A server-side Google Tag Manager variable from Duga Digital.

## How it works

The variable reads the `cid` query parameter of the incoming request, then looks up the Firestore document whose `client_id` field matches it. It returns the document without its `timestamp_delete` field, or `false`.

Use it with the [Firestore Document Writer](https://github.com/duga-digital-public/gtm-template-firestore-writer), which stores documents keyed by client ID.

## Setup

1. Turn on Firestore (Native mode) in your Google Cloud project.
2. Give the server container's service account the **Cloud Datastore Viewer** role on that project, so the template can read from Firestore. On Cloud Run this is the Cloud Run service's own service account. On other hosts (for example Stape or Addingwell) it is the service account whose key is set through `GOOGLE_APPLICATION_CREDENTIALS`.
3. In the template, enter your project ID in **GCP Project ID** and your collection in **Firestore collection ID**.

If the service account has no access, the template doesn't show an error in the GTM interface. The request fails and the failure is only logged in the server container's console.

## Licence

Apache 2.0. See [LICENSE](LICENSE).
