<!-- coderabbit-ai-generated:v1 -->

# Omni setup

Open the repository in its dev container to get the .NET 10 SDK and OpenCode CLI.
Provide `OMNI_API_KEY` as an environment variable using your shell or secret
manager; `.env.example` lists the variable name. Then run
`./start-opencode.sh` from an interactive terminal and follow the pairing
prompt. The script stops the old OpenCode service before requesting a remote
pairing link.

For a separate LibreChat installation, load this repository's `librechat.yaml`
as its configuration file and set `OMNI_API_KEY` in the LibreChat server
environment.

## Building and releasing OfficeCLI

OfficeCLI is a command line program. A web host that expects a server at the
repository root has no app entry point to start. To build a Linux x64 executable
from source, use the .NET 10 SDK:

```bash
dotnet publish src/officecli/officecli.csproj -c Release -r linux-x64 -o publish
./publish/officecli --version
```

The GitHub Actions **Build** workflow runs manually or when a version tag
matching `v*` is pushed. It creates a draft GitHub Release only for a tag build.
An ordinary push to `main` does not publish an OfficeCLI release.
