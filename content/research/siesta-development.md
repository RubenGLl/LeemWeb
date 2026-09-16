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
in the 50-year history of the *Journal of Physics* series. As of November 2016 the paper had more
than 6,000 citations, and the program had a user base in the thousands.

See the [Software](/software/) section for more about the code and how to obtain it.
