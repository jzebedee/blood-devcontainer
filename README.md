# Blood Dev Container Template

A [Dev Container Template](https://containers.dev/implementors/templates/) for [Blood](https://blood-lang.org/) projects. It installs Blood 0.0.23, Clang, and LLD on Ubuntu 24.04 for Linux AMD64 or ARM64. The compiler runs as the non-root `vscode` user.

## Use in a project

Once the template is published and public on GitHub Container Registry, run this from the project root with the [Dev Container CLI](https://github.com/devcontainers/cli):

```sh
devcontainer templates apply --template-id ghcr.io/jzebedee/blood-devcontainer/blood:1
```

You can also copy [`src/blood/.devcontainer`](src/blood/.devcontainer) into your project root without using the registry. If the project already has a Dev Container, merge the configuration instead of overwriting it.

In VS Code, select **Dev Containers: Reopen in Container**. From the Blood project directory inside the container, run `blood build`. If starting from an empty workspace, run `blood new hello` first and then `cd hello`.

## Publish and test

Run the [release workflow](.github/workflows/release.yaml) from `main` to publish the template. On the first release, set the Blood template package and its collection package to public in GitHub Container Registry if they are private. Bump the template version in [`devcontainer-template.json`](src/blood/devcontainer-template.json) before publishing a change.

The [smoke workflow](.github/workflows/test-pr.yaml) builds the container and verifies `blood check`, `blood test`, `blood build`, and `blood run` on a fresh project.
