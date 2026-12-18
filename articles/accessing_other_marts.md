# Using a BioMart other than Ensembl

## Introduction

In recent years a wealth of biological data has become available in
public data repositories. Easy access to these valuable data resources
and firm integration with data analysis is needed for comprehensive
bioinformatics data analysis. The
*[biomaRt](https://bioconductor.org/packages/3.24/biomaRt)* package,
provides an interface to a growing collection of databases implementing
the [BioMart software
suite](https://www.ensembl.org/info/data/biomart/index.html). The
package enables retrieval of large amounts of data in a uniform way
without the need to know the underlying database schemas or write
complex SQL queries. Examples of BioMart databases are Ensembl, Uniprot
and HapMap. These major databases give
*[biomaRt](https://bioconductor.org/packages/3.24/biomaRt)* users direct
access to a diverse set of data and enable a wide range of powerful
online queries from R.

## Using a BioMart other than Ensembl

There are a small number of non-Ensembl databases that offer a BioMart
interface to their data. The
*[biomaRt](https://bioconductor.org/packages/3.24/biomaRt)* package can
be used to access these in a very similar fashion to Ensembl. The
majority of *[biomaRt](https://bioconductor.org/packages/3.24/biomaRt)*
functions will work in the same manner, but the construction of the
initial Mart object requires slightly more setup. In this section we
demonstrate the setting requires to query [Wormbase
ParaSite](https://parasite.wormbase.org/index.html) and
[Phytozome](https://phytozome.jgi.doe.gov/pz/portal.html). First we need
to load *[biomaRt](https://bioconductor.org/packages/3.24/biomaRt)*.

``` r

library(biomaRt)
```

### Wormbase

To demonstrate the use of the
*[biomaRt](https://bioconductor.org/packages/3.24/biomaRt)* package with
non-Ensembl databases the next query is performed using the Wormbase
ParaSite BioMart. In this example, we use the
[`listMarts()`](https://huber-group-embl.github.io/biomaRt/reference/listMarts.md)
function to find the name of the available marts, given the URL of
Wormbase. We use this to connect to Wormbase BioMart using the
[`useMart()`](https://huber-group-embl.github.io/biomaRt/reference/useMart.md)
function.[^1]

``` r

listMarts(host = "https://parasite.wormbase.org")
wormbase <- useMart(
  biomart = "parasite_mart",
  host = "https://parasite.wormbase.org"
)
```

We can then use functions described earlier in this vignette to find and
select the gene dataset, and print the first 6 available attributes and
filters. Then we use a list of gene names as filter and retrieve
associated transcript IDs and the transcript biotype.

``` r

listDatasets(wormbase)
wormbase <- useDataset(mart = wormbase, dataset = "wbps_gene")
head(listFilters(wormbase))
head(listAttributes(wormbase))
getBM(
  attributes = c(
    "external_gene_id",
    "wbps_transcript_id",
    "transcript_biotype"
  ),
  filters = "gene_name",
  values = c("unc-26", "his-33"),
  mart = wormbase
)
```

### Phytozome

#### Version 12

The Phytozome 12 BioMart was
[retired](https://jgi.doe.gov/more-intuitive-phytozome-interface/) in
August 2021 and can not longer be accessed.

#### Version 13

Version 13 of Phytozome can be found at
<https://phytozome-next.jgi.doe.gov/> and if you wish to query that
version the URL used to create the Mart object must reflect that.

``` r

phytozome_v13 <- useMart(
  biomart = "phytozome_mart",
  dataset = "phytozome",
  host = "https://phytozome-next.jgi.doe.gov"
)
```

Once this is set up the usual
*[biomaRt](https://bioconductor.org/packages/3.24/biomaRt)* functions
can be used to interrogate the database options and run queries.

``` r

getBM(
  attributes = c("organism_name", "gene_name1"),
  filters = "gene_name_filter",
  values = "82092",
  mart = phytozome_v13
)
```

## Session Info

``` r

sessionInfo()
```

    ## R version 4.6.2 (2026-10-29)
    ## Platform: x86_64-pc-linux-gnu
    ## Running under: Ubuntu 26.04.1 LTS
    ## 
    ## Matrix products: default
    ## BLAS:   /usr/lib/x86_64-linux-gnu/openblas-pthread/libblas.so.3 
    ## LAPACK: /usr/lib/x86_64-linux-gnu/openblas-pthread/libopenblasp-r0.3.32.so;  LAPACK version 3.12.0
    ## 
    ## locale:
    ##  [1] LC_CTYPE=C.UTF-8       LC_NUMERIC=C           LC_TIME=C.UTF-8        LC_COLLATE=C.UTF-8    
    ##  [5] LC_MONETARY=C.UTF-8    LC_MESSAGES=C.UTF-8    LC_PAPER=C.UTF-8       LC_NAME=C             
    ##  [9] LC_ADDRESS=C           LC_TELEPHONE=C         LC_MEASUREMENT=C.UTF-8 LC_IDENTIFICATION=C   
    ## 
    ## time zone: UTC
    ## tzcode source: system (glibc)
    ## 
    ## attached base packages:
    ## [1] stats     graphics  grDevices utils     datasets  methods   base     
    ## 
    ## other attached packages:
    ## [1] biomaRt_2.71.2   BiocStyle_2.40.0
    ## 
    ## loaded via a namespace (and not attached):
    ##  [1] sass_0.5.0           generics_0.1.4       stringi_1.8.9        RSQLite_3.54.1      
    ##  [5] hms_1.1.4            digest_0.6.39        magrittr_2.0.5       evaluate_1.0.5      
    ##  [9] bookdown_0.48        fastmap_1.2.0        blob_1.3.0           jsonlite_2.0.0      
    ## [13] progress_1.2.3       AnnotationDbi_1.74.0 DBI_1.4.0            BiocManager_1.30.27 
    ## [17] httr_1.4.9           Biostrings_2.80.2    httr2_1.3.0          textshaping_1.1.0   
    ## [21] jquerylib_0.1.4      cli_3.6.6            rlang_1.3.0          crayon_1.5.3        
    ## [25] XVector_0.52.0       dbplyr_2.6.1         Biobase_2.72.0       bit64_4.8.6         
    ## [29] cachem_1.1.0         yaml_2.3.12          otel_0.3.0           tools_4.6.2         
    ## [33] memoise_2.0.1        dplyr_1.2.1          filelock_1.0.3       BiocGenerics_0.58.1 
    ## [37] curl_8.3.0           png_0.1-9            vctrs_0.7.4          R6_2.6.1            
    ## [41] stats4_4.6.2         BiocFileCache_3.2.0  lifecycle_1.0.5      Seqinfo_1.2.0       
    ## [45] KEGGREST_1.52.2      stringr_1.6.0        IRanges_2.46.0       S4Vectors_0.50.3    
    ## [49] fs_2.1.0             bit_4.6.0            ragg_1.6.0           pkgconfig_2.0.3     
    ## [53] desc_1.4.3           pkgdown_2.2.1        pillar_1.11.1        bslib_0.12.0        
    ## [57] glue_1.8.1           systemfonts_1.3.6    xfun_0.63            tibble_3.3.1        
    ## [61] tidyselect_1.2.1     knitr_1.52           htmltools_0.5.9      rmarkdown_2.32      
    ## [65] compiler_4.6.2       prettyunits_1.2.0

``` r

warnings()
```

[^1]: Note that we use the `https` address and must provide the port as
    `443`. Queries to WormBase will fail without these options.
