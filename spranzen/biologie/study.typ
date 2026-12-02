#import "@local/loci:0.1.0": mc, q, sc
#import "@preview/rubber-article:0.5.2": ctable

#set document(title: "Biologie")

= History of Biology

#sc(
  "Which statement describes Popper's criterion for scientific theories?",
  ok: "A theory must be falsifiable by empirical tests.",
  err: (
    "A theory must be proven true by experiments.",
    "A theory must be accepted by most scientists.",
    "A theory must be based on a single observation.",
  ),
)

#sc(
  "Which four theories form the foundation of modern biology?",
  ok: "Cell theory, evolution by natural selection, gene theory, homeostasis",
  err: (
    "Cell theory, special creation, gene theory, homeostasis",
    "Cell theory, evolution, germ theory, metabolism",
    "Evolution, gene theory, homeostasis, uniformitarianism",
  ),
)

#q("Who is the father of modern taxonomy, and what did he introduce?")[
  Carl von Linné. Binomial nomenclature based on shared physical characteristics. He was also the first to group humans with apes (_Anthropomorpha_).
]

#q("Who rediscovered Mendel's work in 1900?")[
  Hugo de Vries, Carl Correns and Erich von Tschermak, independently of each other.
]

#mc(
  "Which of these must a living organism show (attributes of life)?",
  ok: (
    "Order (cells, compartments)",
    "Metabolism",
    "Regulation of the internal environment",
    "Response to stimuli",
  ),
  err: ("Photosynthesis", "A cell nucleus", "Sexual reproduction"),
  why: [Also required: growth and development, reproduction (sexual or asexual), adaptation, movement. A nucleus is not required (mature mammalian red blood cells have none).],
)

#mc(
  "Which of these are borderline cases for the definition of life?",
  ok: (
    "Viruses",
    "Spores (no detectable metabolism)",
    "Proteoliposomes",
    "Mature mammalian red blood cells",
  ),
  err: ("Yeast cells", "Bacteria in a growing culture"),
)

#q(
  "What are the CHNOPS elements, and how much of the weight of most organisms do they make up?",
)[
  Carbon, hydrogen, nitrogen, oxygen, phosphorus, sulfur. More than 98% of the weight. By weight: O 65%, C 18%, H 10%, N 3%.
]

#mc(
  "Why is carbon the scaffold element of life, and silicon a poor alternative?",
  ok: (
    "Carbon forms stable, diverse chains and binds heteroatoms.",
    [SiO#sub[2] is insoluble below 1600 °C.],
    "Silanes react strongly with water.",
  ),
  err: (
    "Silicon is much more abundant than carbon in interstellar space.",
    "Silicon cannot form chains at all.",
  ),
  why: [Si:C in the interstellar medium is 1:10. Silicon does form chains, but has no complex stable chemistry in water.],
)

#q("Name five roles of water for life.")[
  Solvent for biochemical reactions, transport medium, reactant in metabolism (e.g. photosynthesis), end product of the respiratory chain, habitat. It makes up 50–98% of living beings. Hydrogen bonds explain density anomaly and high boiling point.
]

#q("What is the habitable zone?")[
  The distance from a star at which an Earth-like planet can keep liquid water on its surface. (Other candidates in the Solar System: Mars, moons Europa and Enceladus with water under ice.)
]

#sc(
  "Which is the correct order of events?",
  ok: "Earth forms, oceans form, heavy bombardment, LUCA, eukaryotes",
  err: (
    "Oceans form, Earth forms, LUCA, heavy bombardment, eukaryotes",
    "Earth forms, LUCA, oceans form, eukaryotes, heavy bombardment",
    "Earth forms, heavy bombardment, eukaryotes, oceans form, LUCA",
  ),
  why: [Earth 4.6 Gya, oceans 4.4 Gya, heavy bombardment 4.11–3.8 Gya, LUCA 3.5 Gya, eukaryotes 1.5 Gya, multicellular life 680 Mya.],
)

#q("Which three questions does abiogenesis address?")[
  + How biomolecules form from inorganic precursors.
  + How the cell arises.
  + How function (enzymes) and information (RNA, DNA) became interdependent.
]

#q(
  "Describe the Miller–Urey experiment (1952) and why it is viewed critically today.",
)[
  Simulated the primordial atmosphere (H#sub[2]O, CH#sub[4], NH#sub[3], H#sub[2], with energy input). Organic molecules such as amino acids formed, so natural formation is possible. Critique: the early atmosphere was probably only slightly reducing and then gives very low yields.
]

#q("What are alternatives to the primordial soup?")[
  Extraterrestrial import (meteorites), minerals and crystal surfaces, volcano surroundings, deep-sea hydrothermal vents (CH#sub[4], NH#sub[3], mineral catalysts, charge gradient between warm alkaline fluid and cooler acidic seawater).
]

#q("How can protocells form and grow without a genetic machinery?")[
  Fatty acids spontaneously form vesicles at suitable pH. They are permeable to small molecules and take up more fatty acids. Nucleotides polymerize and copy templates inside. Polymers raise osmotic pressure, so the vesicle grows and divides. Daughters inherit polymers, and faster-replicating sequences dominate.
]

= Evolution

#mc(
  "Which are main claims of special creation?",
  ok: (
    "Species do not change in time.",
    "Species were created independently.",
    "Species were created recently.",
    "Species were created by a designer.",
  ),
  err: (
    "Species arise by natural selection.",
    "All species share one ancestor.",
  ),
)

#q("What is irreducible complexity?")[
  A claim of intelligent design: a system cannot arise directly from slight, successive modifications of a precursor system.
]

#sc(
  "Who proposed uniformitarianism, the idea that life is much older than assumed?",
  ok: "Lyell",
  err: ("Cuvier", "Lamarck", "Geoffroy Saint-Hilaire"),
)

#sc(
  "Which scientist argued for catastrophism and said fossils do not support evolution?",
  ok: "Cuvier",
  err: ("Lamarck", "Lyell", "Darwin"),
)

#q("List Darwin's six theories.")[
  Evolution of species, common descent, multiplication of species, gradualism, natural selection, sexual selection.
]

#q("What is the difference between intrasexual and intersexual competition?")[
  Intrasexual: competition within one sex (e.g. fights between males, antlers, canines) for access to the other sex. Intersexual: individuals of one sex are chosen by the other (partner choice).
]

#sc(
  "Which statement about evolution is correct?",
  ok: "Mutations are random, but natural selection is nonrandom.",
  err: (
    "Evolution is directed toward a goal.",
    "Individuals evolve by adjusting to their environment.",
    "Selection acts for the good of the species.",
  ),
)

#q(
  "Define biological evolution. Which example is evolution: beetles on a diet, or beetles of a different colour?",
)[
  Change in the inherited characteristics of a population over generations (change in the % of individuals with a gene or trait). Beetles of a different colour. A diet is not heritable.
]

#mc(
  "Which are the four basic mechanisms that change allele frequencies?",
  ok: (
    "Mutation",
    "Migration (gene flow)",
    "Natural selection",
    "Genetic drift",
  ),
  err: ("Acclimatization", "Use and disuse"),
)

#q("What are the three primary sources of genetic variation?")[
  Mutations (DNA changes), gene flow (migration), sex (new gene combinations through recombination).
]

#q("Which genetic mechanisms lie behind Darwin's four postulates?")[
  + Individuals vary: mutation, recombination.
  + Variation is heritable: alleles are passed to offspring.
  + More offspring are produced than can survive.
  + Survival and reproduction are nonrandom.
]

#q(
  "Name evidence for common ancestry (macroevolution) and for change through time.",
)[
  Common ancestry: homologous structures (limb structure), same molecule classes, same cells, same genetic code. Change through time: observation of living populations (e.g. soapberry bug), vestigial organs (coccyx, kiwi wings), fossils and transitional species (_Archaeopteryx_, whale ancestors with hind limbs).
]

#q("How does lactase persistence illustrate microevolution?")[
  Lactase cleaves lactose into glucose and galactose and is normally switched off after weaning. A mutation in a control gene gives life-long lactase production in many humans. Lactose intolerance is the ancestral, "normal" state.
]

#sc(
  "What is a transition mutation?",
  ok: "A purine is replaced by a purine, or a pyrimidine by a pyrimidine.",
  err: (
    "A purine is replaced by a pyrimidine.",
    "A base is inserted.",
    "A chromosome segment is flipped.",
  ),
  why: [A purine replaced by a pyrimidine (or the reverse) is a transversion.],
)

#sc(
  "A point mutation leaves the amino acid sequence unchanged. What is it called?",
  ok: "Silent (synonymous) substitution",
  err: (
    "Replacement (nonsynonymous) substitution",
    "Knock-out mutation",
    "Transversion",
  ),
)

#q("Which mutation causes sickle-cell disease?")[
  Point mutation in the hemoglobin gene: Glu6Val (GAA or GAG becomes GUA or GUG). It was the first mutation characterized at the molecular level.
]

#q("Name four evolutionarily relevant mutation types with their mechanism.")[
  #ctable(
    cols: "ll[1fr]",
    [*Type*],
    [*Mechanism*],
    [Point mutation],
    [Replication or repair errors],
    [Chromosome inversion],
    [DNA breaks, e.g. by radiation],
    [Gene duplication],
    [Unequal crossing-over in meiosis or retrotransposition],
    [Genome duplication],
    [Errors in meiosis or mitosis],
  )
]

#q(
  "Compare retrotransposition and unequal crossing-over as gene duplication mechanisms.",
)[
  Retrotransposition: cDNA is inserted. The copy has no introns or regulatory sequences, has a poly-A tail, and lies far from the original. Unequal crossing-over: a meiotic error. One chromosome loses a stretch, the other gains a redundant one nearby, with introns and regulatory sequences.
]

#sc(
  "Which term describes genes that arose by duplication within one genome?",
  ok: "Paralogs",
  err: ("Orthologs", "Pseudogenes", "Alleles"),
  why: [Orthologs are homologs in different species. Paralogs form gene families (e.g. olfactory receptor genes).],
)

#q("What are the three possible fates of a duplicated gene?")[
  Loss of function (knock-out, pseudogene), the same function as the original, or a new function.
]

#q(
  "Give plant examples for triploid, tetraploid, hexaploid and octaploid species. Why is polyploidy relevant for speciation?",
)[
  Triploid: banana, seedless watermelon. Tetraploid: potato, cotton, apple. Hexaploid: wheat, kiwifruit. Octaploid: sugarcane, strawberry. Genome duplication adds a complete gene set and can create new species at once. It is common in plants and rare in animals.
]

= Molecules of Life

#sc(
  "Which atom of the pair H–F attracts the shared electrons more strongly?",
  ok: "F (electronegativity 3.98)",
  err: (
    "H (electronegativity 2.20)",
    "Both equally",
    "Neither, the bond is ionic",
  ),
)

#q("Why is water a good solvent for ions and polar molecules?")[
  Water is polar (O partly negative, H partly positive). Its partial charges attract ions and polar molecules, which form a hydration shell. These substances are hydrophilic.
]

#q("What is the difference between hydrophobic and lipophilic?")[
  Hydrophobic: nonpolar, does not dissolve in polar water. Lipophilic: dissolves in nonpolar solvents such as other lipids.
]

#sc(
  "Which statement about the energy yield of fats, carbohydrates and proteins is correct?",
  ok: "Fats: about 38 kJ/g. Carbohydrates and proteins: about 17 kJ/g.",
  err: (
    "Fats: about 17 kJ/g. Carbohydrates and proteins: about 38 kJ/g.",
    "All three yield about 38 kJ/g.",
    "All three yield about 17 kJ/g.",
  ),
)

#q("Why do phospholipids form bilayers in water?")[
  They are amphiphilic: a polar head and nonpolar tails. Heads face water, tails are shielded inside. This gives micelles, liposomes (inverted double layer) and the semipermeable cell membrane.
]

#mc(
  "Which statements about DNA are correct?",
  ok: (
    "The two strands are antiparallel.",
    "Bases pair by hydrogen bonds.",
    "Phosphates make it an acid.",
    "Information is stored twice.",
  ),
  err: (
    "It contains ribose.",
    "It contains uracil.",
    "It is usually single-stranded.",
  ),
)

#q("Compare DNA and RNA.")[
  DNA: deoxyribose, T, double helix, long-term information. RNA: ribose, U, usually a single strand folded onto itself, different functions (mRNA, tRNA, rRNA, others).
]

#sc(
  "Which RNA carries amino acids to the ribosome?",
  ok: "tRNA",
  err: ("mRNA", "rRNA", "miRNA"),
)

#q("Name the four levels of protein structure.")[
  Primary: amino acid sequence. Secondary: α-helix and β-sheet. Tertiary: 3D fold of one chain (hydrophobic effect, salt bridges, hydrogen bonds, disulfide bonds). Quaternary: several subunits in one functional unit.
]

#q(
  "Enzymes are proteins that bind a substrate and convert it into a product. What does the induced fit model say about this binding?",
)[
  Substrate binding changes the shape of the enzyme, which reshapes the binding site and directs the substrate toward the product shape.
]

#q(
  "The central dogma of molecular biology describes how genetic information flows between DNA, RNA and protein. State the dogma and its exception.",
)[
  DNA is transcribed to RNA, and RNA is translated to protein. DNA is replicated. Exception: reverse transcription (RNA to DNA).
]

#sc(
  "In which direction does DNA polymerase read the template and synthesize the new strand?",
  ok: "Reads 3′→5′, synthesizes 5′→3′",
  err: (
    "Reads 5′→3′, synthesizes 3′→5′",
    "Reads and synthesizes 5′→3′",
    "Reads and synthesizes 3′→5′",
  ),
)

#q("Compare replication and transcription.")[
  Both copy by base pairing and read the template 3′→5′ while synthesizing 5′→3′. Replication: DNA polymerase, both strands, produces DNA (semiconservative). Transcription: RNA polymerase, usually one strand, produces RNA (U for T). The promoter (upstream) binds the polymerase, the terminator (downstream) ends it.
]

#sc(
  "Which part of the ribosome forms the peptide bonds?",
  ok: "rRNA (the ribosome is a ribozyme)",
  err: ("Ribosomal proteins", "tRNA", "mRNA"),
)

#q("How does the ribosome decode mRNA?")[
  It reads mRNA 5′→3′. Each codon (3 nucleotides) pairs with the anticodon loop of a tRNA that carries the matching amino acid. The amino acid is added to the growing chain.
]

= Cytology

#sc(
  "Which organelle occupies up to 10% of the cell volume and is the site of transcription?",
  ok: "Nucleus",
  err: ("Golgi apparatus", "Endoplasmic reticulum", "Mitochondrion"),
)

#q("Describe the nuclear envelope.")[
  A double membrane. The outer membrane is continuous with the ER and carries ribosomes. The inner membrane binds chromosomes and the nuclear lamina. Nuclear pore complexes (about 30 nucleoporins) pass through it.
]

#q("What is the nucleolus?")[
  The site of ribosome biogenesis. Newly made rRNA joins ribosomal proteins imported from the cytoplasm, and the subunits migrate to the cytoplasm.
]

#q("What is the composition and function of the ribosome?")[
  RNA–protein complex (2/3 RNA, 1/3 protein) with two subunits. The small subunit matches tRNAs to mRNA codons. The large subunit forms peptide bonds. Free ribosomes make proteins for the cell, ER-bound ribosomes make proteins for export.
]

#sc(
  "Which organelle synthesizes phospholipids and lacks ribosomes?",
  ok: "Smooth ER",
  err: ("Rough ER", "Golgi apparatus", "Lysosome"),
)

#q("What does the Golgi apparatus do?")[
  It modifies proteins (adds fats or carbohydrates), packages products into vesicles for export and produces lysosomes.
]

#q("What do lysosomes contain, and what is their function?")[
  Acid hydrolases (proteases, nucleases, glycosidases, lipases, phosphatases, ...). They digest food particles, bacteria and worn-out cell parts.
]

#mc(
  "Which functions do plant vacuoles have?",
  ok: (
    "Storage of nutrients and waste",
    "Control of turgor pressure",
    "Cheap increase of cell size",
  ),
  err: ("Photosynthesis", "Production of ATP"),
)

#sc(
  "Which two organelles have their own genome?",
  ok: "Mitochondria and chloroplasts",
  err: (
    "Mitochondria and Golgi apparatus",
    "Chloroplasts and lysosomes",
    "Nucleus and ER",
  ),
)

#q("Compare mitochondria and chloroplasts.")[
  Mitochondria: all eukaryotes (plant and animal), respiration and oxidative phosphorylation, inner membrane folded into cristae. Chloroplasts: plants and photosynthetic algae, photosynthesis, unfolded inner membrane around the stroma, electron transport and ATP synthase in thylakoid membranes (grana).
]

#sc(
  "Which structure is found ONLY in animal cells?",
  ok: "Centrioles",
  err: ("Mitochondria", "Ribosomes", "Vacuoles"),
)

#q("Compare plant and fungal cell walls.")[
  Plant: cellulose microfibrils cross-linked by glycans in a pectin network (primary wall), plus lignin in secondary walls. Fungi: chitin (β-1,4 N-acetylglucosamine), glucans and mannoproteins.
]

#q("Which special cell walls do diatoms and brown algae have?")[
  Diatoms: silica (hydrated silicon dioxide). Brown algae: may contain phlorotannins.
]

#q("Compare the three cytoskeleton elements.")[
  #ctable(
    cols: "lccl[1fr]",
    [*Element*],
    [*Diameter*],
    [*Protein*],
    [*Role*],
    [Actin filaments],
    [8 nm],
    [Actin],
    [Cell surface shape, locomotion, cytokinesis],
    [Microtubules],
    [25 nm],
    [Tubulin],
    [Organelle position, transport, spindle, cilia],
    [Intermediate filaments],
    [10 nm],
    [IF proteins],
    [Mechanical strength, nuclear cage, hair, nails],
  )
]

#q("Why do cells of one organism differ although they carry the same DNA?")[
  Cell differentiation: all genetic information stays in each cell, but only part of it is used.
]

= Genetics

#sc(
  "In which phase of the cell cycle are chromosomes replicated?",
  ok: "S phase",
  err: ("G1 phase", "G2 phase", "M phase"),
)

#q("What is the outcome of mitosis and of meiosis?")[
  Mitosis: two genetically identical daughter cells (diploid). Meiosis: four genetically unique haploid cells.
]

#q("What happens in meiosis I and II?")[
  Interphase doubles the DNA. Meiosis I separates homologous chromosomes (recombination in tetrads) and gives two haploid cells, each still with two chromatids. Meiosis II separates the sister chromatids and gives four haploid cells.
]

#q("Compare the diplontic and the haplontic life cycle.")[
  Diplontic: the adult is diploid, meiosis makes gametes, the zygote grows by mitosis. Haplontic: the adult is haploid, the zygote undergoes meiosis at once, the haploid cells grow by mitosis (many fungi, protozoa).
]

#q("Define gene, genome, chromosome and allele.")[
  Gene: unit of heredity, a DNA stretch for a protein or functional RNA. Genome: all hereditary information including non-coding sequences. Chromosome: one coiled DNA molecule with proteins. Allele: one variant of a gene at a locus on a homologous chromosome.
]

#sc(
  "Which F2 phenotype ratio follows from a monohybrid cross of two heterozygotes with complete dominance?",
  ok: "3:1",
  err: ("1:2:1", "9:3:3:1", "1:1"),
  why: [The genotype ratio is 1:2:1 (AA : Aa : aa).],
)

#sc(
  "What is the F2 phenotype ratio in a dihybrid cross (two independent genes, complete dominance)?",
  ok: "9:3:3:1",
  err: ("3:1", "1:2:1", "9:6:1"),
)

#q("What is a test cross?")[
  An organism with a dominant phenotype but unknown genotype (homozygous or heterozygous) is crossed with a homozygous recessive. The offspring show the genotype.
]

#q("What is the F2 result of incomplete dominance (red × white, pink F1)?")[
  ¼ red, ½ pink, ¼ white. Phenotype ratio equals genotype ratio (1:2:1).
]

#q("How many different gametes can a human form by independent assortment?")[
  2#super[23] (about 8 million). Two parents give about 64 × 10#super[12] combinations.
]

#mc(
  "Which statements describe an autosomal recessive trait in a pedigree?",
  ok: (
    "It can skip a generation.",
    "Both sexes are equally affected.",
    "Two heterozygous carriers have about ¼ affected children.",
  ),
  err: (
    "Every affected child has an affected parent.",
    "Only males are affected.",
  ),
  why: [The two wrong options describe an autosomal dominant trait (first) and an X-linked trait (second).],
)

#sc(
  "Which blood group genotypes give phenotype A?",
  ok: [I#super[A]I#super[A] and I#super[A]I#super[0]],
  err: ([I#super[A]I#super[B]], [I#super[0]I#super[0]], [I#super[B]I#super[0]]),
)

#q(
  [A mother has genotype I#super[A]I#super[0] and a father I#super[B]I#super[0]. Which blood groups can the children have?],
)[
  All four with ¼ each: A, B, AB, 0.
]

#q("What are the A and B antigens chemically?")[
  Carbohydrate groups on lipids in the red blood cell membrane. The terminal sugar defines the specificity. They are built on the H substance (galactose, N-acetylglucosamine, fucose). I#super[A] and I#super[B] add sugars, I#super[0] adds none.
]

#q("What is the Bombay phenotype?")[
  A defective H allele: fucose cannot be added to the H substance, so no A or B sugar can be added. The person is functionally type 0 but can pass on A or B alleles.
]

#q(
  "Why are X-linked recessive traits (e.g. haemophilia A) more common in males, and how are they inherited?",
)[
  Males have one X, so one faulty allele causes the disease. A carrier mother passes the faulty X to each child with 50%. An affected father passes the gene to all daughters and to no son.
]

#q("What is a conditional mutation? Give an example.")[
  A mutation with a wild-type phenotype under permissive conditions and a mutant phenotype under restrictive conditions. Example: temperature-sensitive pigment allele in the Himalayan rabbit and Siam cat. Colour is lost at higher temperature, so only the cool ears and paws stay dark.
]

#q("What is genomic imprinting?")[
  An epigenetic mark (e.g. DNA methylation) makes a gene expressed depending on its parent of origin. Imprinted genes are functionally haploid. The imprint is reset in the germ line.
]

= Bacteria, Archaea and Subcellular Infectious Agents

#q("Why is the term prokaryotes no longer phylogenetically justified?")[
  Bacteria and Archaea are distinct domains, as distinct from each other as from Eukaryotes. The term is kept pragmatically for cells with simple structure.
]

#q(
  "What limits the upper temperature and the minimum size of prokaryotic life?",
)[
  Temperature: ATP and NADH become unstable above about 140–150 °C. Size: cells below about 0.15 µm cannot hold the essential biomolecules.
]

#q("Why does a small prokaryotic cell have an advantage?")[
  High surface-to-volume ratio (S/V = 3/r for a sphere). Fast nutrient uptake and growth. Large populations mean many mutations and rapid adaptation.
]

#sc(
  "How do membrane lipids of Bacteria and Archaea differ?",
  ok: "Bacteria: ester bonds and fatty acids. Archaea: ether bonds and (bi)phytanyl chains.",
  err: (
    "Bacteria: ether bonds. Archaea: ester bonds.",
    "Both have ester-linked fatty acids.",
    "Archaea have no membrane lipids.",
  ),
)

#mc(
  "Which are properties of the Gram-negative cell wall?",
  ok: (
    "Thin peptidoglycan layer",
    "Outer membrane with LPS",
    "Periplasmic space with enzymes and chemoreceptors",
  ),
  err: ("Up to 25 peptidoglycan layers", "Pseudomurein"),
)

#q("What is peptidoglycan made of?")[
  A glycan backbone of N-acetylglucosamine and N-acetylmuramic acid, cross-linked by short peptides with amino acids such as diaminopimelic acid, L-lysine, D-alanine, D-glutamic acid.
]

#q("What is an S-layer?")[
  A paracrystalline surface layer of (glyco)proteins in Archaea and Bacteria. It self-assembles. Functions: shape, protection from osmotic bursting, selective sieve, adhesion, defence. Used in nanotechnology.
]

#sc(
  "Which structure transfers DNA between prokaryotic cells during conjugation?",
  ok: "Pilus",
  err: ("Flagellum", "Capsule", "Endospore"),
)

#q("Compare capsules and slime layers with the cell wall.")[
  Capsules and slime layers are extracellular polysaccharides or proteins (EPS). They are not part of the cell and give no structural strength. They help attachment, protect against phagocytes, predation and desiccation, and start biofilms.
]

#q("Describe chemotaxis in bacteria.")[
  Flagella-driven movement along a gradient. The cell extends its run phase when the attractant signal increases.
]

#q("Describe the nucleoid and plasmids.")[
  Nucleoid: cytoplasmic region with one circular, double-stranded, haploid chromosome, strongly compacted. Plasmids: small independent DNA molecules (usually fewer than 30 genes), not essential but advantageous in some environments.
]

#sc(
  "Which ribosome type do Bacteria and Archaea have?",
  ok: "70S (30S and 50S subunits)",
  err: (
    "80S (40S and 60S subunits)",
    "Bacteria 70S, Archaea 80S",
    "No ribosomes in Archaea",
  ),
)

#q(
  "Name three storage inclusions of prokaryotes. Why is insoluble storage useful?",
)[
  Poly-β-hydroxyalkanoates (PHB), polyphosphate, elemental sulfur. Insoluble storage causes less osmotic stress than soluble storage.
]

#q("State the three criteria of the pragmatic prokaryotic species definition.")[
  + High phenotypic consistency with a discriminating property.
  + DNA–DNA hybridization of at least 70% similarity and ΔT#sub[m] of at most 5 °C.
  + Monophyletic, genomically coherent cluster in 16S rRNA phylogeny.
]

#sc(
  "Which taxonomic ending denotes a family?",
  ok: [_-aceae_],
  err: ([_-ales_], [_-ia_], [_-ae_]),
  why: [_-ales_ denotes an order.],
)

#q("What does a virus particle consist of?")[
  Genetic material (DNA or RNA), a protein coat (capsid), and sometimes a lipid envelope from host membranes that carries viral glycoproteins.
]

#q("What is the basis of the Baltimore classification?")[
  The mechanism by which the virus produces mRNA from its genome.
]

#q("Distinguish genetic drift and antigenic shift in viruses.")[
  Drift: point mutations. Shift: major genome change by recombination or reassortment, which can produce new pathogenic influenza strains.
]

#q("Describe the lytic and lysogenic pathways of the lambda phage.")[
  The linear dsDNA (about 50 000 bp) circularizes in the host. Lytic: the phage multiplies and destroys the cell. Latent: the DNA integrates into the host chromosome as a prophage. Cell damage induces the prophage to exit and turn lytic. Entry and exit are site-specific recombination.
]

#mc(
  "Which are hypotheses for the origin of viruses?",
  ok: (
    "Regressive (degenerated parasitic cells)",
    "Cellular origin (escaped DNA or RNA)",
    "Co-evolution (virus first)",
  ),
  err: ("Direct descent from Archaea", "Endosymbiosis of a bacterium"),
)

#q("What is a viroid?")[
  A plant pathogen: a short (few hundred nt), circular, single-stranded RNA without capsid that codes for no protein. Host RNA polymerase II replicates it by rolling-circle synthesis. Some viroids are ribozymes.
]

#q("Compare transposons and retrotransposons.")[
  Transposons move within a genome by cut and paste or copy and paste. Retrotransposons move via an RNA intermediate and amplify themselves. Human genome: about 42% retrotransposons, 2–3% DNA transposons.
]

#q("What is an Alu element?")[
  A retrotransposon of about 300 bp. The most abundant mobile element in the human genome. Insertions are linked to inherited diseases and cancers.
]

#q("What is a prion, and which diseases does it cause?")[
  An infectious agent made of misfolded protein, without nucleic acid. It causes transmissible spongiform encephalopathies: BSE in cattle, Creutzfeldt-Jakob disease in humans. They are untreatable and fatal.
]

= Toxicology

#q("Define toxicology.")[
  The study of adverse effects of chemical or physical agents on living organisms (humans, animals, environment).
]

#sc(
  "Which definition of risk is correct (WHO)?",
  ok: "The likelihood that a hazard causes harm in an exposed population in a given time, including the magnitude of harm.",
  err: (
    "An agent with the potential to cause harm.",
    "The lethal dose for 50% of test animals.",
    "The concentration with no observable effect.",
  ),
  why: [The second option defines hazard.],
)

#q("Distinguish intoxication, infection and disease.")[
  Intoxication: harm from a chemical substance. Infection: entry and multiplication of an infectious agent in the organism. Disease: symptoms of illness in a host, from intoxication or infection.
]

#q("What did Paracelsus say, and when does it not hold?")[
  "Dosis sola facit venenum" (only the dose makes the poison). It holds for substances with an activity threshold (most substances) but not for substances without a threshold.
]

#q("Name the three fundamental determinants of toxicity.")[
  Dose, chemical structure (substance and metabolites), mode of exposure (route and site, duration and frequency).
]

#q("How can water be toxic?")[
  Drinking about 20 l in a short time sharply lowers blood sodium concentration and can kill. Acute toxicity (minimal lethal dose) of water is about 300 000 mg/kg.
]

#q([What do LD#sub[50] and LC#sub[50] mean?])[
  The dose (LD#sub[50]) or concentration (LC#sub[50]) lethal for 50% of the test animals.
]

#q("Describe biotransformation of hydrophobic substances.")[
  Phase 1: enzymes (cytochrome P450, epoxide hydrolase) activate the substance. Phase 2: conjugation with hydrophilic groups. The product is excreted by the kidneys. Phase 1 can also toxify (benzo[a]pyrene epoxide near the bay region binds DNA).
]

#sc(
  "Which is the correct order of exposure routes by effectiveness (high to low)?",
  ok: "Bloodstream > inhalation > ingestion > skin contact",
  err: (
    "Ingestion > inhalation > bloodstream > skin contact",
    "Inhalation > bloodstream > skin contact > ingestion",
    "Skin contact > ingestion > inhalation > bloodstream",
  ),
)

#mc(
  "Why is inhalation an effective route?",
  ok: (
    [Large alveolar surface (80–120 m#super[2])],
    "Thin diffusion barrier (about 1 µm)",
    "Small particles and aerosols reach the alveoli",
  ),
  err: (
    "The liver filters the substances first",
    "The cornified layer helps absorption",
  ),
)

#q("Why do the stomach and the liver as filters for ingested substances?")[
  A substance enters the system only when absorbed. The stomach (pH 2–3) digests, and the liver processes and biotransforms molecules before they enter the whole blood circuit.
]

#q("Name the four categories of duration of exposure.")[
  Acute (single event), subacute, subchronic (weeks to months), chronic (years). Acute and chronic effects can be completely different.
]

#q("Compare non-covalent and covalent binding of toxicants.")[
  Non-covalent (electrostatic, hydrogen bonds, van der Waals, hydrophobic): weak, reversible, competitive ("concentration poisons"). Covalent (e.g. BaP–DNA adduct): very stable, almost irreversible, needs repair enzymes ("summation poisons").
]

#mc(
  "Which belong to the CMR endpoints?",
  ok: ("Carcinogenic", "Mutagenic", "Reprotoxic or teratogenic"),
  err: ("Corrosive", "Sensitizing"),
)

#q("Name common forms of DNA damage and the consequences of mutations.")[
  Damage: cross-links, hydroxylated bases, abasic sites, adducts, single-strand and double-strand breaks. Consequences: neutral, missense (altered protein) or nonsense (no full protein). Accumulation drives evolution, aging and cell death, and disease.
]

#q("Which two basic dose–response models exist?")[
  Threshold: below dose T no change above the background response. Non-threshold: assumed for genotoxic carcinogens.
]

#q("What is the PNEC?")[
  Predicted no-effect concentration in ecotoxicology: the result of the most sensitive laboratory test divided by an uncertainty factor.
]

#sc(
  "Which statement about the Dose–Response relationship is correct?",
  ok: "It is the scientific basis for deriving health-based water quality targets.",
  err: (
    "It applies only to acute effects.",
    "It is unnecessary for threshold substances.",
    "It always follows a linear curve.",
  ),
)
