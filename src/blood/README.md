
# Blood (blood)

Develop Blood applications. Includes Blood, Clang, LLD, sanitizer runtimes, and debugger support.

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| imageVariant | Blood version: latest, or a published version such as 0.0.25 | string | latest |

This template references an image that was [pre-built](https://containers.dev/implementors/reference/#prebuilding) to automatically include needed devcontainer.json metadata.

* **Image**: ghcr.io/jzebedee/blood-devcontainer/image ([source](https://github.com/jzebedee/blood-devcontainer/tree/main/image/.devcontainer))
* **Applies devcontainer.json contents from image**: Yes ([source](https://github.com/jzebedee/blood-devcontainer/blob/main/image/.devcontainer/devcontainer.json))

The image supports `linux/amd64` and `linux/arm64`. It sets `seccomp=unconfined`, because LLDB and ThreadSanitizer need to disable address randomization.

Blood has no backward compatibility before 1.0, and `latest` moves to each new release. Set `imageVariant` to a version such as `0.0.25` to stay on it. See the [repository README](https://github.com/jzebedee/blood-devcontainer#readme) for the image tags and editor support.


---

_Note: This file was auto-generated from the [devcontainer-template.json](https://github.com/jzebedee/blood-devcontainer/blob/main/src/blood/devcontainer-template.json).  Add additional notes to a `NOTES.md`._
