# Homebrew tap for minic

Install the minic preview on an Apple Silicon Mac. Homebrew also installs Podman, which minic uses to run Linux containers.

```sh
brew tap Mickyj70/minic
brew trust --formula Mickyj70/minic/minic
brew install Mickyj70/minic/minic
minic --version
```

## Run the sample

Copy the example into a stable project directory so its volumes keep the same identity across Homebrew upgrades.

```sh
mkdir -p ~/minic-demo
cp -n "$(brew --prefix minic)/share/minic/examples/postgres/compose.yaml" ~/minic-demo/compose.yaml
cd ~/minic-demo
minic doctor
minic up --timing
minic ps
```

Open http://127.0.0.1:18080 and select PostgreSQL. Use `db` as the server, `minic` as the username and database, and `minic-local-demo` as the password.

Run `minic down` to remove the sample containers and keep the database volume. Run `minic vm stop` after stopping all minic projects to release the guest memory.

Find the Linux packages and source at [minic](https://github.com/Mickyj70/minic).
