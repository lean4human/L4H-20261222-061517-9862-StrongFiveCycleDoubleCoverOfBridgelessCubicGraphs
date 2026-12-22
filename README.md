# Strong five-cycle double cover conjecture for cubic graphs

## Original statement

Let $C$ be a circuit in a finite bridgeless cubic graph $G$. Are there five cycles of $G$ such that each edge belongs to exactly two of them and one of the five contains all of $C$?

## Source or original work

Arthur Hoffmann-Ostenhof posted this conjecture in 2010. Robert Šámal clarified in 2011 that the fifth cycle may be empty. The ordinary cycle double cover theorem provides neither the prescribed circuit condition nor a bound of five.

## Definitions and assumptions

Parallel edges are allowed. A circuit is a nonempty connected 2-regular subgraph. A cycle here is a 2-regular subgraph that may be disconnected. The five cycles are indexed, with empty entries allowed. A bridge is an edge whose deletion separates its endpoints.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Strong 5-cycle double cover conjecture

https://www.openproblemgarden.org/op/strong_5_cycle_double_cover_conjecture

Paper 6b27f7ffcd5ecce90f91e24c / 4 / root

SHA-256: a59f058bb5038134c80ae507ecaf90fd86116e36031d963c0d335dbca64ef39e

Strong 5-cycle double cover conjecture, Conjecture and first paragraph of the discussion

Conjecture Let $ C $ be a circuit in a bridgeless cubic graph $ G $. Then there is a five cycle double cover of $ G $ such that $ C $ is a subgraph of one of these five cycles.

A cycle in $ G $ is meant to be a $ 2 $-regular subgraph of $ G $ . A five cycle double cover of $ G $ is a set of five cycles of $ G $ such that every edge of $ G $ is contained in exactly two of these cycles.
