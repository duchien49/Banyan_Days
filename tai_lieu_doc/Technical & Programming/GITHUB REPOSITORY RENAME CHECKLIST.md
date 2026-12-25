# GitHub repository rename checklist

## Current state

The local origin is https://github.com/duchien49/Start_Again.git. The requested repository name is Banyan-Days. The remote has not been renamed or edited.

No GitHub Actions workflows, .gitmodules, export presets, or production build scripts were found in the repository. The local prototype has a Godot project configuration. External integrations beyond the checked-in files and configured remote were not inspected.

## Before the repository rename

- [ ] Confirm the owner can use the name Banyan-Days and schedule the change with collaborators.
- [ ] Inventory external integrations, deployed build jobs, webhooks, documentation hosting, and any automation configured outside the repository.
- [ ] Record the current remote URL and coordinate updating local clones after the rename.
- [ ] Review any published links to the old repository, including release assets and README links.

## After an authorized rename

- [ ] Update each clone's origin to https://github.com/duchien49/Banyan-Days.git and verify the configured remote.
- [ ] Check README badges, repository links, raw content URLs, documentation links, and external integrations against the new name.
- [ ] Update any workflow references, build scripts, or deployment settings found outside this checkout.
- [ ] Verify existing issue, pull request, release, and documentation links. Update links directly where possible.
- [ ] Check collaborators' clones and any forks or integrations that depend on the old repository path.

The local folder name and asset paths can remain unchanged. Do not change save identifiers or resource paths as part of the repository rename.
