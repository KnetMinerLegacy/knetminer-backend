export KETL_REL_NOTES="\n\
---------------------------\n\
Version ${KETL_DATASET_VERSION} 2026-12:\n\
\n\
- Gene names: each gene has one label: a gene name, a family ('<name> family') when the evidence cannot\n\
  say which member the gene is, or a weak match ('<name>-like'). The attribute nameSource gives the label's basis:\n\
  annotated (genome annotation or UniProt), orthologs or similarity (most similar UniProt protein). It replaces\n\
  the NameSource and NameHint attributes. Family and '-like' labels are not used in text mining, which was rerun\n\
  with the new names.\n\
---------------------------\n\
Version v63-RC5 2026-12:\n\
\n\
- Gene names: synonyms are stored without the species prefix, and gene-publication text mining matches each\n\
  name with and without it. Gene-family labels no longer carry the bare family name (e.g. WRKY, MYB) as a\n\
  synonym, and unreviewed UniProt (TrEMBL) names are used only for genes whose genome annotation gives no name.\n\
  This removes false gene-publication links from generic words and family names (e.g. CAT, MYB, BETA,\n\
  CYTOCHROME P450). Text mining was rerun with the new names.\n\
---------------------------\n\
Version v63-RC4 2026-11:\n\
\n\
- Gene names: each gene now has one display name and at most 10 synonyms. The name is the gene's own (genome\n\
  annotation, then its UniProt entry), else one shared by its orthologs, else a BLAST match. No name taken from\n\
  other genes is used for more than 50 genes of a species. Each named gene records where its name came from\n\
  (attribute NameSource: own, ortholog or blast); a gene whose only candidate name was too widely shared gets a\n\
  NameHint instead. Gene-publication text mining was rerun with the new names.\n\
- Gene and protein accessions are labelled with where their links go: REFSEQ for genomes with an NCBI RefSeq\n\
  annotation, GENBANK for the others, RRES for F. culmorum UK99 (Rothamsted annotation, not public; no link).\n\
  The yeast reference keeps its SGD ids. Previous versions labelled them all Ensembl.\n\
---------------------------\n\
Version v63-RC3 2026-11-18:\n\
\n\
- Genes of Fusarium graminearum PH-1 and Zymoseptoria tritici appear on the Map View again: their chromosome\n\
  names match the genome maps (1-4 and 1-21). In v63-RC2 they kept the raw sequence names (HG970332..., chr_1...).\n\
---------------------------\n\
Version v63-RC2 2026-10-27:\n\
\n\
- Saccharomyces cerevisiae (the reference organism) proteins now carry their species (TAXID 559292),\n\
  and the SGD accessions added by the yeast extension now attach to the real yeast proteins. Removed\n\
  6,600 spurious yeast proteins named after transcripts (Y..._MRNA) and two header-row artefacts.\n\
---------------------------\n\
Version v63-RC1 2026-10-20:\n\
\n\
- Fusarium culmorum now has two genomes, on distinct taxids: the UK99 v3 assembly with the Rothamsted\n\
  annotation v1 (FCULMUK99_ gene ids, taxid 5516), and Ensembl's EF1 annotation of GCA_900074845.1\n\
  (FCUL_ gene ids, taxid 1318462).\n\
- Zymoseptoria tritici uses the IPO323 annotation (ZtIPO323_ gene ids), matching fungi-premium.\n\
---------------------------\n\
Version v63-RC1 2026-08-25:\n\
\n\
- Ported fungi-lite onto the modern ROGER numbered-stage pipeline and the RootHOGs (FastOMA)\n\
  orthology join, replacing the old compara-based workflow_fungi-lite.xml.\n\
- Migrated etl_conf_fungi-lite.py onto etl_conf_beta, matching fungi-premium's data quality\n\
  (Ensembl-Beta alignment + PubMed-query fixes).\n\
- Fusarium graminearum genome corrected to the current PH-1 assembly (GCA_900044135.1,\n\
  2025-08-HammondKosackLab community genebuild), matching fungi-premium.\n\
---------------------------\n\
Version v61-RC2 03-11-2025:\n\
\n\
- Fixed missing Gene-enc-Protein relationships for Fusarium Graminarium.\n\
---------------------------\n\
Version v61-RC1 05-08-2025:\n\
\n\
- New semantic motif categories. Read more: https://github.com/KnetMiner/knetminer-schemas/tree/main/semantic-motif-taxonomy/knet-motif-categories-doc\n\
- Fixed character encoding for non-English letters in publication titles/authors/etc.\n\
- Added release notes to the graphs!\n\
---------------------------\n\
"
. "$KETL_HOME/config/datasets/${KETL_DATASET_ID}-${KETL_DATASET_VERSION_NUM}-cfg.sh"
