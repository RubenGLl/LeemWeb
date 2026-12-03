---
title: "Machine learning for materials"
date: 2026-12-03
draft: false
weight: 18
featured: false
category: "Methodological developments"
summary: "Machine-learning models trained on electronic-structure and lattice-dynamics data, used both to speed up the calculations themselves and to screen large families of materials for extreme properties."
topics: ["Method development", "Machine learning", "High-throughput screening"]
---

Electronic-structure calculations produce data that is expensive to generate and rich in
structure, which makes it a natural target for machine learning. The group works on two fronts.

## Learning the electronic structure itself

Rather than learning a single property, a model can learn the quantities a first-principles code
manipulates internally. Graph2Mat converts an atomic structure, seen as a graph, into the matrices
of an atomic-orbital code such as [SIESTA](/research/siesta-development/) — for instance the
density matrix — so that a prediction can be used directly to start, or replace, a
self-consistent calculation.

## Screening for extreme properties

The second front uses lattice-dynamics and transport descriptors to search large chemical spaces.
Graph neural networks trained on first-principles data identify crystals with extremely high or
extremely low lattice thermal conductivity, and phonon-based descriptors flag candidate superionic
conductors for solid-state batteries. These screens connect directly with our work on
[thermal transport](/research/heat-transport/).

## Selected publications

1. P. Febrer, P. B. Jørgensen, M. Pruneda, A. García, P. Ordejón, A. Bhowmik. "Graph2Mat: universal graph to matrix conversion for electron density prediction." *Machine Learning: Science and Technology* **6**, 025013 (2025).
   [DOI:10.1088/2632-2153/adc871](https://doi.org/10.1088/2632-2153/adc871)
2. M. Al-Fahdi, R. Rurali, J. Hu, C. Wolverton, M. Hu. "Accelerated discovery of extreme lattice thermal conductivity by crystal graph attention networks and chemical bonding." *npj Computational Materials* **12**, 8 (2025).
   [DOI:10.1038/s41524-025-01871-4](https://doi.org/10.1038/s41524-025-01871-4)
3. M. Z. Anam, A. Rodriguez, R. Rurali, M. Hu. "Machine Learning Discovery of Record‐Low Lattice Thermal Conductivity in Double Perovskites." *Advanced Science* **13**, e15766 (2026).
   [DOI:10.1002/advs.202515766](https://doi.org/10.1002/advs.202515766)
4. O. Aghoghovbia, R. Rurali, M. Al-Fahdi, M. Hu. "Unlocking Lithium Superionic Conduction via Phonon Softness Descriptors: A High-Throughput Machine Learning Paradigm." *Chemistry of Materials* **38**, 1689-1705 (2026).
   [DOI:10.1021/acs.chemmater.5c02214](https://doi.org/10.1021/acs.chemmater.5c02214)
5. C. López, A. Emperador, E. Saucedo, R. Rurali, C. Cazorla. "Universal ion-transport descriptors and classes of inorganic solid-state electrolytes." *Materials Horizons* **10**, 1757-1768 (2023).
   [DOI:10.1039/d2mh01516a](https://doi.org/10.1039/d2mh01516a)
