---
title: "Development of the SIESTA code"
date: 2026-09-16
draft: false
weight: 10
featured: true
category: "Methodological developments"
summary: "SIESTA combines strictly localized basis sets with linear-scaling algorithms, letting first-principles electronic-structure methods reach system sizes that were previously out of range."
image: "images/research/honeycomb-lattice.jpeg"
imageAlt: "Atomistic model of a honeycomb lattice containing an extended defect"
imageCaption: "Atomistic model of a honeycomb lattice containing an extended defect."
topics: ["Method development", "SIESTA", "Density functional theory"]
---

The possibility of treating large systems with first-principles electronic-structure methods has
opened up new research avenues in many disciplines. Since its first release in 1996, the
[SIESTA](https://siesta-project.org/) program has become widely used by researchers in geosciences,
biology and engineering, in addition to its natural habitat of materials physics and chemistry.

SIESTA's efficiency stems from the use of strictly localized basis sets and from the implementation
of linear-scaling algorithms, which can be applied to suitable systems. A very important feature of
the code is that its accuracy and cost can be tuned over a wide range, from quick exploratory
calculations to highly accurate simulations matching the quality of other approaches, such as
plane-wave methods. The use of atomic-like orbitals also allows a more straightforward analysis of
electronic-structure features.

The article describing the method was chosen as
[one of the most influential papers](http://iopscience.iop.org/0953-8984/focus/JPhys50-viewpoints)
in the 50-year history of the *Journal of Physics* series.

Current work in the group includes linear- and cubic-scaling solvers built as reusable libraries,
machine-learning models that predict SIESTA's density matrix directly (see
[Machine learning for materials](/research/machine-learning/)), and the common workflows and
verification efforts that let SIESTA results be compared, reproducibly, with those of other codes.


## Selected publications

1. J. M. Soler, E. Artacho, J. D. Gale, …, A. García, et al. "The SIESTA method for <i>ab initio</i> order-<i>N</i> materials simulation." *Journal of Physics: Condensed Matter* **14**, 2745–2779 (2002).
   [DOI:10.1088/0953-8984/14/11/302](https://doi.org/10.1088/0953-8984/14/11/302)
2. A. García, N. Papior, A. Akhtar, et al. "SIESTA: Recent developments and applications." *The Journal of Chemical Physics* **152**, 204108 (2020).
   [DOI:10.1063/5.0005077](https://doi.org/10.1063/5.0005077)
3. I. V. Lebedeva, A. García, E. Artacho, P. Ordejón. "Modular implementation of the linear- and cubic-scaling orbital minimization methods in electronic structure codes using atomic orbitals." *Royal Society Open Science* **10**, 230063 (2023).
   [DOI:10.1098/rsos.230063](https://doi.org/10.1098/rsos.230063)
4. E. Bosoni, L. Beal, M. Bercx, …, A. García, et al. "How to verify the precision of density-functional-theory implementations via reproducible and universal workflows." *Nature Reviews Physics* **6**, 45-58 (2023).
   [DOI:10.1038/s42254-023-00655-3](https://doi.org/10.1038/s42254-023-00655-3)
5. S. P. Huber, E. Bosoni, M. Bercx, …, A. García, et al. "Common workflows for computing material properties using different quantum engines." *npj Computational Materials* **7**, 136 (2021).
   [DOI:10.1038/s41524-021-00594-6](https://doi.org/10.1038/s41524-021-00594-6)

See the [Software](/software/siesta/) section for more about the code and how to obtain it.
