# Blood Dev Container

The prebuilt image contains [Blood](https://blood-lang.org/) 0.0.23, Clang, and LLD on Ubuntu 24.04 for Linux AMD64 and ARM64. It runs as the non-root `vscode` user.

## Use in a project

Save this as `.devcontainer/devcontainer.json`. No local Dockerfile or registry login is needed once the packages are public.

```json
{
  "name": "Blood",
  "image": "ghcr.io/jzebedee/blood-devcontainer/image:0.0.23",
  "remoteUser": "vscode"
}
```

Or apply the same configuration from the [Dev Container CLI](https://github.com/devcontainers/cli), from your project root:

```sh
devcontainer templates apply --template-id ghcr.io/jzebedee/blood-devcontainer/blood:1
```

In VS Code, select **Dev Containers: Reopen in Container**, then run `blood build` from the project directory. In an empty workspace, run `blood new hello` and `cd hello` first.

## Publish and test

Run the [release workflow](.github/workflows/release.yaml) from `main` to build and publish the image, then publish the template. On the first release, make the image, template, and collection packages public in GitHub Container Registry. Bump the [template version](src/blood/devcontainer-template.json) before publishing changes to the template.

The [smoke workflow](.github/workflows/test-pr.yaml) builds the image and checks, tests, builds, and runs a fresh Blood project.
