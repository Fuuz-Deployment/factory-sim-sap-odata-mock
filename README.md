# Factory Sim SAP OData

**Part 1 of 2: the simulator.**

An OData V2 service the way an ECC 6.0 with SAP Gateway serves it: production orders for plant 1000, on SAP's own open-source mock server, behind an SAP Gateway front door with logon and CSRF tokens.

This is the **SAP Gateway OData (production orders)** simulator (`sap-odata-mock`) of the [Factory Simulation Suite](https://github.com/Fuuz-Deployment/factory-simulation-suite). It runs in Docker on
your own computer, speaks its native protocol on ports 8122, and has its service metadata at http://localhost:8122/sap/opu/odata/sap/ZPP_PRODORD_SRV/$metadata.
Nothing is installed into Fuuz from here.

## How the parts fit

| | What it is | Where it runs | Marketplace listing |
|---|---|---|---|
| Part 1 | This simulator | Docker on your computer | [Factory Sim SAP OData](https://marketplace.fuuz.com/apps/factory-sim-sap-odata-mock) |
| Suite | Installer, launch panel and the shared device gateway (`sims-gateway`) | Your computer | [Factory Simulation Suite](https://marketplace.fuuz.com/apps/factory-simulation-suite) |

The suite's installer and launch panel install only the version Fuuz approved on this simulator's listing: the
release has to come from the approved commit, and its Docker image is pinned by digest.

## Install the simulator

- **Windows:** download [Install-SAPOData.cmd](https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/Install-SAPOData.cmd) and double-click it, or in PowerShell
  `& ([scriptblock]::Create((irm https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/install.ps1))) -Sim sap-odata-mock`.
- **macOS or Linux:** `curl -fsSL https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/install.sh | bash -s -- sap-odata-mock`

The installer installs Docker if you don't have it (it asks first), starts the simulator and the shared device
gateway, and opens the launch panel at http://localhost:7990. Open **SAP OData** there, or go to http://localhost:8122/sap/opu/odata/sap/ZPP_PRODORD_SRV/$metadata.

## Connect it to Fuuz

It has no Fuuz package. Pair the gateway once at http://localhost:5990 (it pairs as `sims-gateway`), add an HTTP
Client device on that gateway pointed at the simulator, and call it from your own data flows. See
[SIMULATOR.md](SIMULATOR.md) for the service, its users and its address on the plant-floor network.

For development, demos and training, not for production use.

## The simulator's source

This repo is also the simulator itself: the source, tests and image build. See [SIMULATOR.md](SIMULATOR.md) for the
device, its protocol and how to run it. A `vX.Y.Z` tag (matching `package.json`) runs the tests, pushes
`ghcr.io/fuuz-deployment/plant-sim-sap-odata-mock:X.Y.Z` and publishes the release that the Factory Simulation
Suite installs once Fuuz approves the version on the marketplace. It is built on the
[Factory Simulation Suite SDK](https://github.com/Fuuz-Deployment/factory-sim-sdk).
