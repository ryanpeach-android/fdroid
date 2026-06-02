# metadata/

This directory holds one YAML file per app published by the repo, named after
the app's package id (for example `org.example.app.yml`).

You usually don't need to write these by hand. When you drop an APK into
`repo/` and the index is rebuilt, `fdroid update --create-metadata` generates a
stub here automatically. You can then edit it to add a description, license,
categories, links, etc.

A minimal metadata file looks like:

```yaml
License: Apache-2.0
AuthorName: Example Author
WebSite: https://example.org
Summary: One-line summary of the app
Description: |-
  A longer description of what the app does.
Categories:
  - System
```

Full metadata reference:
https://f-droid.org/docs/Build_Metadata_Reference/
