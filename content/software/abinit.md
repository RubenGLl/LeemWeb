---
title: "ABINIT"
date: 2026-09-25
draft: false
weight: 20
toc: true
logo: "images/logos/abinit.png"
tagline: "First-principles materials simulation from DFT and density functional perturbation theory"
summary: "A plane-wave electronic structure package whose perturbative machinery LEEM has extended with flexoelectricity, dynamical quadrupoles and long-range electrostatics."
topics: ["ABINIT", "Method development", "Flexoelectricity", "Density functional theory"]
---

## What ABINIT is

ABINIT is a software suite for computing the optical, mechanical, vibrational and other observable
properties of molecules, nanostructures and solids from first principles. It is built on density
functional theory, extended by perturbation theories derived from DFT and by many-body approaches
such as GW and dynamical mean-field theory.

Where [SIESTA](/software/siesta/) uses strictly localized atomic orbitals to reach large system
sizes, ABINIT works in a plane-wave basis with pseudopotentials. Its density functional
perturbation theory (DFPT) implementation makes it a natural setting for response properties —
phonons, dielectric and elastic tensors, electron–phonon coupling — which is where our group's
contributions sit.

## Key features

- Density functional theory with plane waves and pseudopotentials (norm-conserving and PAW)
- Density functional perturbation theory for phonons and response functions
- Electron–phonon coupling and transport properties
- Dielectric, piezoelectric, elastic and flexoelectric tensors
- Many-body methods: GW and dynamical mean-field theory
- Extensive Python post-processing ecosystem

## Our contributions

ABINIT is the main development platform for the group's work on spatial dispersion and
higher-order electromechanical couplings, led by [Massimiliano
Stengel](/members/massimiliano-stengel/) and [Miquel Royo](/members/miquel-royo/) in the context of
an ERC Consolidator Grant on flexoelectricity. Our contributions focus on:

- a long-wave DFPT formalism giving access to the full **flexoelectric tensor** of any insulator
  from first principles — a quantity previously obtainable only for a handful of materials;
- **dynamical quadrupoles**, which correct electron–phonon coupling beyond the Fröhlich
  approximation and markedly improve computed carrier mobilities;
- exact treatment of **long-range electrostatics in two-dimensional materials**, for interatomic
  force constants and for electron–phonon couplings in the quasi-2D limit;
- the **dynamical response of noncollinear spin systems** at constrained magnetic moments, and the
  adiabatic dynamics of coupled spins and phonons in magnetic insulators.

These developments are distributed as part of the public ABINIT releases, so the methods are
available to the wider materials science community rather than staying in-house. See the
[ABINIT development](/research/abinit-development/) research line for more detail.

## Access and documentation

ABINIT is free software, released under the GNU General Public License v3. The
[official ABINIT website](https://www.abinit.org/) links to the
[documentation](https://docs.abinit.org/) and the
[source repository](https://github.com/abinit/abinit).

## Selected publications

1. M. Royo, M. Stengel. "First-principles theory of spatial dispersion: Dynamical quadrupoles and
   flexoelectricity." *Physical Review X* **9**, 021050 (2019).
   [DOI:10.1103/PhysRevX.9.021050](https://doi.org/10.1103/PhysRevX.9.021050)
2. G. Brunin, H. P. C. Miranda, M. Giantomassi, M. Royo, M. Stengel, M. J. Verstraete, X. Gonze,
   G.-M. Rignanese, G. Hautier. "Electron-phonon beyond Fröhlich: Dynamical quadrupoles in polar
   and covalent solids." *Physical Review Letters* **125**, 136601 (2020).
   [DOI:10.1103/PhysRevLett.125.136601](https://doi.org/10.1103/PhysRevLett.125.136601)
3. M. Royo, K. R. Hahn, M. Stengel. "Using high multipolar orders to reconstruct the sound velocity
   in piezoelectrics from lattice dynamics." *Physical Review Letters* **125**, 217602 (2020).
   [DOI:10.1103/PhysRevLett.125.217602](https://doi.org/10.1103/PhysRevLett.125.217602)
4. M. Royo, M. Stengel. "Exact long-range dielectric screening and interatomic force constants in
   quasi-two-dimensional crystals." *Physical Review X* **11**, 041027 (2021).
   [DOI:10.1103/PhysRevX.11.041027](https://doi.org/10.1103/PhysRevX.11.041027)
5. M. Royo, M. Stengel. "Dynamical Response of Noncollinear Spin Systems at Constrained Magnetic
   Moments." *Physical Review X* **16**, 011049 (2026).
   [DOI:10.1103/c68v-8tkb](https://doi.org/10.1103/c68v-8tkb)
6. M. J. Verstraete, J. Abreu, G. E. Allemand *et al.* (75 authors, including M. Royo and
   M. Stengel). "Abinit 2025: New capabilities for the predictive modeling of solids and
   nanomaterials." *The Journal of Chemical Physics* **163**, 164126 (2025).
   [DOI:10.1063/5.0288278](https://doi.org/10.1063/5.0288278)

## Related research lines

- [Ferroelectric and antiferroelectric systems](/research/ferroelectrics/)
- [Nanoscale heat transport](/research/heat-transport/)
