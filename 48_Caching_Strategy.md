# Caching Strategy

| Layer | Data | Strategy | Invalidation |
|-------|------|----------|-------------|
| API (Phase 2) | Poll tallies | Redis key poll:{id}:tally | Vote event pub/sub |
| RAG | Embeddings lookups | In-memory LRU | TTL (6h) |
| Guardian | Rule set | In-memory snapshot | On rule change event |


---
← **Back:** [Component Library](47_Component_Library)
↑ **Up:** [Home](Home)
→ **Next:** [Scaling Plan](49_Scaling_Plan)
