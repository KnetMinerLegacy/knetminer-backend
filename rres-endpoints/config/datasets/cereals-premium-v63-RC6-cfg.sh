export KETL_REL_NOTES="\n\
---------------------------\n\
Version ${KETL_DATASET_VERSION} 2026-12:\n\
\n\
- Gene names: each gene has one label: a gene name (e.g. TaDFR), a family when the evidence cannot say which\n\
  member the gene is (e.g. TaTPP family), or a weak match (e.g. TaPTI1-like). The attribute nameSource gives the\n\
  label's basis: annotated (genome annotation or UniProt), orthologs, arabidopsis (closest Arabidopsis gene) or\n\
  similarity (most similar UniProt protein). It replaces the NameSource and NameHint attributes. Family and\n\
  '-like' labels are not used in text mining, which was rerun with the new names.\n\
- Display names come only from the gene-name step; gene symbols from other sources (LLM extraction, curated\n\
  lists) are now synonyms.\n\
- Arabidopsis GO annotations: electronic (IEA) and NOT annotations are no longer loaded, and each GO link carries\n\
  its evidence codes (attribute EvidenceCode) and PubMed ids (PMID). Arabidopsis genes no longer take names from\n\
  the GO file.\n\
---------------------------\n\
Version v63-RC5 2026-12:\n\
\n\
- Gene names: synonyms are stored without the species prefix, and gene-publication text mining matches each\n\
  name with and without it. Gene-family labels no longer carry the bare family name (e.g. WRKY, MYB) as a\n\
  synonym, and unreviewed UniProt (TrEMBL) names are used only for genes whose genome annotation gives no name.\n\
  This removes false gene-publication links from generic words and family names (e.g. CAT, MYB, BETA,\n\
  CYTOCHROME P450). Text mining was rerun with the new names.\n\
- Bread wheat labels name their own homoeolog (e.g. TaRHT-A1/B1/D1 instead of TaRHT-A, TaRHT-B and TaRHT1).\n\
- Bread wheat: GWAS associations (4,945 for 107 traits) and QTL (1,864 for 51 traits) from the Watkins landrace\n\
  collection (Cheng et al. 2024, Nature), linked to Trait Ontology and Wheat Crop Ontology terms.\n\
---------------------------\n\
Version v63-RC4 2026-11:\n\
\n\
- Gene names: each gene now has one display name and at most 10 synonyms. The name is the gene's own (genome\n\
  annotation, then its UniProt entry), else one shared by its orthologs, else a BLAST match. No name taken from\n\
  other genes is used for more than 50 genes of a species. Each named gene records where its name came from\n\
  (attribute NameSource: own, ortholog or blast); a gene whose only candidate name was too widely shared gets a\n\
  NameHint instead. Gene-publication text mining was rerun with the new names.\n\
- Gene and protein accessions are labelled with where their links go: REFSEQ for genomes with an NCBI RefSeq\n\
  annotation, GENBANK for the others; both link to an NCBI search.\n\
  The Arabidopsis reference keeps its TAIR ids. v63-RC3 used NCBI Gene and the new Ensembl gene pages.\n\
- Rice (japonica): 986 genes no longer carry a neighbouring gene's RAP id. MSU loci shared by several RAP genes\n\
  merged neighbouring genes; they are now left out of the merge.\n\
---------------------------\n\
Version v63-RC3 2026-11-11:\n\
\n\
- Gene and protein accessions are labelled with the database their links go to (link policy 2026-11): NCBI Gene\n\
  for rice (japonica), wheat, maize, sorghum, Brachypodium and the Arabidopsis reference; the new Ensembl gene pages\n\
  for oat, barley, indica rice and durum wheat; proteins to NCBI Protein (sorghum, Brachypodium) or the genome's NCBI\n\
  page. v63-RC1 labelled them all Ensembl.\n\
- Oat (Avena sativa OT3098) genes are now in the graph: v63-RC1 listed oat, but its 65,025 genes were not joined\n\
  (only taxid-less oat proteins from the homology groups were present).\n\
- Arabidopsis reference moved to release 63 downloads (TAIR12 gene models unchanged). Removed 48,321 duplicate\n\
  Arabidopsis and 6,600 yeast proteins whose ids were whole FASTA header lines (OMA orthologs now attach to the real\n\
  proteins); GO annotations from the current GO Consortium file; UniProt now lists 59,498 Arabidopsis entries (was\n\
  136,324: redundant unreviewed entries removed upstream).\n\
---------------------------\n\
Version v63-RC1 2026-07:\n\
\n\
- Ensembl Plants release 63; bread wheat on IWGSC RefSeq v2.1.\n\
- Nine cereals/grasses incl. hexaploid wheat + oat; Arabidopsis reference by orthology.\n\
- Homoeolog-aware gene naming + literature text-mining for polyploids.\n\
- Hybrid gene-publication layer (PubTator3 text-mined + NCBI-curated + HunFlair2) with AI summaries.\n\
- Curated crop-genomics extension (co-expression, GWAS/markers, cultivar PAV, gene regulation) for\n\
  wheat, maize and rice; v1.1->v2.1 wheat id mapping.\n\
- Full annotation + KG pipeline on the ROGER GPU cluster.\n\
---------------------------\n\
"
. "$KETL_HOME/config/datasets/${KETL_DATASET_ID}-${KETL_DATASET_VERSION_NUM}-cfg.sh"
