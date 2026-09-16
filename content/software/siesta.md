---
title: "SIESTA"
date: 2026-09-16
draft: false
weight: 10
toc: true
tagline: "Spanish Initiative for Electronic Simulations with Thousands of Atoms"
summary: "A linear-scaling DFT method and its implementation, built on strictly localized numerical atomic orbitals. LEEM is one of its development nodes."
cover: "images/research/honeycomb-lattice.jpeg"
topics: ["SIESTA", "Method development", "Density functional theory"]
---

## What SIESTA is

SIESTA is both a method and its computer program implementation, used to perform efficient
electronic structure calculations and *ab initio* molecular dynamics simulations of molecules and
solids.

SIESTA's efficiency stems from the use of strictly localized basis sets and from the implementation
of linear-scaling algorithms, which can be applied to suitable systems. A very important feature of
the code is that its accuracy and cost can be tuned over a wide range, from quick exploratory
calculations to highly accurate simulations matching the quality of other approaches, such as
plane-wave methods.

## Key features

- Linear-scaling (order-*N*) method for electronic structure calculations
- Strictly localized numerical atomic orbitals as basis sets
- Norm-conserving pseudopotentials
- Efficient implementation of density functional theory
- Van der Waals functionals
- Non-collinear spin and spin-orbit interaction
- *k*-point sampling of the Brillouin zone

## Our contributions

LEEM is one of the development nodes of the SIESTA program. Our contributions focus on:

- implementation of advanced spectroscopy methods;
- development of new exchange-correlation functionals;
- efficient algorithms for large-scale simulations;
- integration with other codes through interoperability projects.

## Access and documentation

SIESTA is available as free software under the GPL licence. Visit the
[official SIESTA website](https://siesta-project.org/) for documentation and access to the code
repository.

## Related projects

- **MaX** — Materials design at the eXascale
- **INTERSECT** — Interoperable material-to-device simulation box for disruptive electronics
