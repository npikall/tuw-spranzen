/*
 * Copyright (C) 2026 npikall.
 *
 * This is free software: you can redistribute it and/or modify
 * it under the terms of the MIT License; see the LICENSE file for details.
 */

#import "@preview/rubber-article:0.5.2": ctable

= Genetics

== Cell cycle and mitosis

- The cell cycle alternates the long *interphase* with the *mitotic phase* (about 10% of the cycle). Interphase has three phases: *G1* (growth), *S* (chromosomes replicate), *G2* (growth, preparation for mitosis). Then *M* (division).
- Chromosomes are replicated only in S phase. The cell grows in all three interphase phases.
- *Mitosis* gives two genetically identical daughter cells.

== Meiosis

- Special division for sexual reproduction. It produces gametes or spores (animals: sperm and egg cells).
- One diploid cell gives four haploid cells. Interphase doubles the genetic material. *Meiosis I* gives two haploid cells (each chromosome still has two chromatids). *Meiosis II* separates the sister chromatids and gives four haploid cells.
- Recombination (crossing-over between paternal and maternal chromosomes, tetrads) shuffles genes. Each gamete is genetically unique.
- Mitosis: two identical diploid cells. Meiosis: four unique haploid cells.

== Life cycles

- *Diplontic* (gametic) cycle: the adult is diploid. Germ-line cells undergo meiosis to make gametes. Gametes fuse to a diploid zygote. The zygote divides by mitosis. Mitosis makes somatic cells, meiosis makes germ cells.
- *Haplontic* (zygotic) cycle: the adult is haploid. The diploid zygote undergoes meiosis immediately, and the haploid cells divide by mitosis to form the organism. Examples: many fungi and protozoa.

== Basic definitions

- *Gene*: molecular unit of heredity. A DNA (or RNA) stretch that codes for a protein or a functional RNA.
- *Genome*: the whole hereditary information (genes and non-coding sequences), in DNA or, for many viruses, in RNA.
- *Chromosome*: organized structure of one coiled DNA piece and proteins. It has many genes and regulatory elements.
- *Allele*: one copy of a gene on a homologous chromosome. Alleles sit at the same locus. *Homozygous*: both alleles equal. *Heterozygous*: alleles differ. A *dominant* allele is always expressed. A *recessive* allele is expressed only when no dominant allele is present.

== Mendel's experiments

- Gregor Mendel (1822–1884), Austrian friar, worked on pea plants (_Pisum sativum_). His work was recognized only around 1900.
- *Monohybrid cross*: one pair of contrasting traits. P: AA × aa. F1: all Aa. F2 (F1 selfed): phenotype ratio *3:1*, genotype ratio *1:2:1* (AA : Aa : aa). Mendel concluded that particulate unit factors (genes) exist.
- *Test cross (back cross)*: cross an organism with unknown genotype (dominant phenotype, AA or Aa) with a homozygous recessive (aa) to reveal its genotype.
- *Incomplete dominance*: heterozygote shows an intermediate phenotype (red × white gives pink F1). F2: ¼ red, ½ pink, ¼ white. Phenotype ratio equals genotype ratio, 1:2:1.
- *Dihybrid cross*: two traits are treated as two independent monohybrid crosses. F2 phenotypes: *9:3:3:1* (9/16 yellow round, 3/16 yellow wrinkled, 3/16 green round, 1/16 green wrinkled).

== Mendelian laws in modern terms

- Unit factors are genes.
- Members of each homolog pair segregate during gamete formation (meiosis). Each gamete gets one member of each pair.
- All combinations form with equal probability (independent assortment).
- An individual with n chromosome pairs can form 2#super[n] different gametes. Human: 2#super[23] (about 8 million). Both parents together: about 64 × 10#super[12] offspring combinations.

== Pedigree analysis

- *Autosomal recessive* (example: albinism): the trait can skip a generation. Both sexes are equally affected. Two heterozygous carriers have about ¼ affected offspring.
- *Autosomal dominant* (example: Huntington disease): the trait almost never skips a generation. Every affected child has an affected parent. Both sexes are equally affected.
- The *proband* is the individual whose phenotype first draws attention to the family.

== Multiple alleles: AB0 blood groups

- One gene, three alleles (I#super[A], I#super[B], I#super[0]). I#super[A] and I#super[B] are codominant and both dominant over I#super[0].

#ctable(
  cols: "ll",
  [*Genotype*],
  [*Phenotype*],
  [I#super[A]I#super[A], I#super[A]I#super[0]],
  [A],
  [I#super[B]I#super[B], I#super[B]I#super[0]],
  [B],
  [I#super[A]I#super[B]],
  [AB],
  [I#super[0]I#super[0]],
  [0],
)

- Antigens A and B are carbohydrate groups on lipids of the red blood cell membrane. The terminal sugar defines the specificity. Nearly everyone has the *H substance* (galactose, N-acetylglucosamine, fucose). I#super[A] and I#super[B] add further sugars to it. I#super[0] adds none.
- *Bombay phenotype*: a defective H allele prevents adding fucose, so no A or B sugar can be added. The person is functionally type 0 but can pass on a B allele.

== Sex-linked inheritance

- Sex linkage: an allele sits on the X or Y chromosome. Humans have many more X-linked than Y-linked traits. A male has a 50:50 chance of showing an X-linked recessive trait from a carrier mother, so the Mendelian 3:1 ratio does not apply.
- Example: white-eye mutation in _Drosophila melanogaster_.
- *Haemophilia A*: recessive X-linked, lack of clotting factor VIII, about 80% of haemophilia cases. A carrier woman is usually unaffected (the other X expresses the factor). Each child of a carrier mother receives the faulty X with probability 50%. An affected father passes the gene to all daughters and to no son.

== Gene expression and the environment

- *Conditional mutation*: wild-type phenotype under permissive conditions, mutant phenotype under restrictive conditions (temperature, chemicals, light, other mutations). Example: Himalayan rabbit and Siam cat have dark ears, paws and mouth. A temperature-sensitive pigment allele loses its colour at higher temperature.
- *Genomic imprinting*: epigenetic marking so that a gene is expressed depending on its parent of origin (for example DNA methylation). Imprinted genes act as functionally haploid. The imprint is reset in the germ line.
