# Linux environments
TBD

# Windows environments
Depending on the challenges, there might be one or two ways of setting up the environment. The challenges for newer Windows versions can be deployed with Dockurr or Windows containers. I case of older Windows version (i.e. older than Windows 11), the challenges can be deployed with Dockurr.

## Dockurr containers
Depending on the resources available on your host, getting Dockurr to run will take a while, I mean it (on my Kali VM with 16 vCPUs and 32 RAM, it takes ~20 min). If you're not familiar with Dockurr, it will run the whole Windows installation during the first container launch. Lucily, this is done only once, and then every challenge prepared for this version of Windows will use the same environment (deployment of which takes a minute or two - the Windows still needs to boot...).

### Environment setup
Before any challenges can be deployed, you need to set up the Dockurr for a specific OS. For example, for Windows 11 LTSC, you do:
```bash
cd dockurr/win11ltsc
docker compose --env-file env up -d
```

Note that a folder `storage` will be created and populated with Windows installatio files under:
```
dockurr/win11ltsc/storage
```

### Challenge deployment
Once you've gone through the environment setup, it's time to deploy a challenge. To deploy a specific challenge, it's a matter of running a container with specific `env` file. For instance, to deploy `01_win11ltsc_ret2win`, run:
```bash
cd dockurr/win11ltsc
docker compose --env-file ../../01_win11ltsc_ret2win/dockurr/env up -d
```

## Windows containers
This one is m simpler, just go to the challenge directory, and run `docker compose up`. For instance, to deploy `01_win11ltsc_ret2win`, run:
```bash
cd 01_win11ltsc_ret2win
docker compose up -d
```
