# Kubernetes Cluster Architecture (Exercise 3.11)

```mermaid
flowchart LR
    Internet(["Internet / HTTP Request"]) --> Ingress["Ingress / Load Balancer"]
    Dev["Your Computer (kubectl deploy)"] --> APIServer["Control Plane Node (Machine 1: API Server / Scheduler)"]

    subgraph Cluster["Kubernetes Cluster (3+ Machines)"]
        APIServer -.-> Worker1["Worker Node 1 (Machine 2)"]
        APIServer -.-> Worker2["Worker Node 2 (Machine 3)"]

        subgraph Worker1
            SvcGame["Service: game-svc"] --> PodGame["Pod: game-server"]
            PodGame --> CGame["Container: game-server"]
            PodGame --- VolGame[("Volume: world-data")]
        end

        subgraph Worker2
            SvcBlog["Service: blog-svc"] --> PodBlog["Pod: blog-app"]
            PodBlog --> CBlog["Container: blog-web"]
            PodBlog --- VolBlog[("Volume: media-cache")]
        end
    end

    Ingress -->|HTTP| SvcGame
    Ingress -->|HTTP| SvcBlog

    CGame -->|External API| Ext1["External Machine / API 1: Matchmaking & Telemetry API"]
    CBlog -->|External DB| Ext2["External Machine / API 2: Managed PostgreSQL DB"]
    CBlog -->|External Storage| Ext3["External Machine / API 3: Object Storage / CDN"]
