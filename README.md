# SS14 Dockerization kit
This kit can be used to dockerize a compiled SS14 server. I'll now guide you through the process.
## Step 1: Set up the repository
> [!NOTE]
> If you already have a cloned repository or know how to do it yourself, skip to step 2
>
> If you already have a compiled server (either by downloading it from the CDN, or you have compiled it), skip to step 3

First, you will want to clone the repository.

```bash
# example for space-wizard's repo
git clone https://github.com/space-wizards/space-station-14.git
```

Next, you need to run the `RUN_THIS.py` inside the repository to init the submodules.

```bash
# example for python3
python3 RUN_THIS.py
```

Now your repository is ready for compiling!

## Step 2: Compiling
Now that your repository is ready, we can start compiling the sourcecode. SS14 has its own packager, so you dont have to tinker around with it too much.

> [!WARNING]
> Make sure you have at least `.NET SDK 10` (or older versions for older servers), or you will not be able to compile the server!

First, you need to compile the packager.

```bash
dotnet build Content.Packaging --configuration Release
```

After dotnet compiled the packaging, you can run it and compile the server!

> [!WARNING]
> Make sure to review the command, or you might end up with a wrongly compiled server!

> [!TIP]
> Since we are going to dockerize the server, for the platform, use either `linux-x64` or `linux-arm64` since docker runs the containers in a linux enviroment.

```bash
# example for linux-x64
dotnet run --project Content.Packaging server --hybrid-acz --platform linux-x64
```
Wait for the compilation to finish.

After the compilation finishes, check the `release/` folder for your server zip.

## Step 3: Dockerization
Now that you have your server zip, we can start dockerizing!

First, unzip the server.

Next, copy the `Dockerfile` into the folder containing the `Robust.Server` executable.

> [!WARNING]
> Ensure the server you are trying to dockerize actually uses .NET Runtime 10. For newer SS14 servers, you shouldnt need to do this. But if your server uses a different versions, edit the `Dockerfile` and edit the `FROM mcr.microsoft.com/dotnet/runtime:10.0` to reflect it.

Now, tell docker to build the image:

```bash
# replace platform with your platform (amd64 or arm64)
docker buildx build --platform linux/amd64 -t ss14-server:latest --load .
```

Now you have a docker image!

## Step 4: Running the server
I have included an example `docker-compose.yml` in the dockerization kit you can use.

> [!WARNING]
> Make sure the folder you are running the docker compose in contains a `server_config.toml` as a file, otherwise docker will throw an error. I also included one in this repository in case you need it.

You can turn on the server using docker compose:

```bash
docker compose up -d
```

Attach to the server console:

> [!WARNING]
> Pressing CTRL+C while attached exits the server process. To detach from the server safely, press CTRL+P, then CTRL+Q

```bash
# replace ss14-server with the name of your container
docker attach ss14-server
```

Turn off the server:

```bash
docker compose down
```

> [!TIP]
> Make sure to expose the correct ports (1212/tcp and 1212/udp)

## Finale
Thanks for using my dockerization kit. If you have any questions, make an issue. I'll gladly help you. You are also free to contribute by making a PR!