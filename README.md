# Blood Dev Container

A prebuilt [Dev Container](https://containers.dev/) for [Blood](https://blood-lang.org/) on Ubuntu 24.04, for AMD64 and ARM64. It includes Blood, Clang, LLD (with `wasm-ld`), the sanitizer and PGO runtimes, and the CodeLLDB extension for VS Code. You work as the non-root `vscode` user.

## Use in a project

Save this as `.devcontainer/devcontainer.json`:

```json
{
  "name": "Blood",
  "image": "ghcr.io/jzebedee/blood-devcontainer/image:latest"
}
```

Or apply the template with the [Dev Container CLI](https://github.com/devcontainers/cli):

```sh
devcontainer templates apply --template-id ghcr.io/jzebedee/blood-devcontainer/blood:1
```

Then run **Dev Containers: Reopen in Container** in VS Code.

### Image tags

| Tag | Contents |
| --- | --- |
| `latest` | The newest Blood release |
| `0.0.25` | That Blood version, rebuilt with system updates while it is the newest release |
| `0.0.25-r12` | One specific build |

Blood has no backward compatibility before 1.0. Use a version tag if you don't want new releases automatically. To pick up a newer `latest`, run `docker pull ghcr.io/jzebedee/blood-devcontainer/image:latest` and rebuild the container.

Blood can select an older toolchain pinned by your project even in a newer image. To check the bundled compiler without project toolchain selection, run `BLOOD_TOOLCHAIN=local "$HOME/.blood/bin/blood" --version` as the `vscode` user.

### Editor support

Blood has no official Marketplace extension, so none is preinstalled. You can [package the upstream one](https://github.com/anomalyco/blood/blob/HEAD/editors/textmate/README.md) or choose a community extension from the Marketplace. To debug, follow the [upstream setup](https://github.com/anomalyco/blood/blob/HEAD/editors/textmate/README.md#debug-a-program); CodeLLDB is already installed.

The image sets `seccomp=unconfined`, because LLDB and ThreadSanitizer need to disable address randomization.

### Not included

- **musl targets:** install `musl-dev`.
- **The native `ui` package:** install the [Linux dependencies](https://github.com/anomalyco/blood#native-apps), including a newer Clang.
- **Node.js and other tools:** add a [Feature](https://containers.dev/features).

## Maintenance

The [workflow](.github/workflows/devcontainer.yaml) checks for a new Blood release every day and rebuilds every Monday for base image and Ubuntu updates. Changes to the image or template on `main` are also published. Both architectures must pass the template tests, including a check that `blood --version` matches the intended release, before an image is published.

Bump the version in [`devcontainer-template.json`](src/blood/devcontainer-template.json) when you change the template, then regenerate its README with `npx devcontainer templates generate-docs --project-folder src --github-owner jzebedee --github-repo blood-devcontainer`. Dependabot opens pull requests for the build tooling and for new major versions of the base image.
