library(biomaRt)

test_that("useMart returns a Mart object", {
  withr::local_envvar(
    BIOMART_CACHE = file.path(
      withr::local_tempdir("biomart-test-cache-"),
      "cache"
    )
  )
  ensembl <- useMart(
    biomart = "ENSEMBL_MART_ENSEMBL",
    dataset = "hsapiens_gene_ensembl"
  )
  expect_s4_class(ensembl, "Mart")
})

test_that("show() reports missing dataset", {
  expect_output(
    object = show(Mart(biomart = "ensembl")),
    regexp = "No dataset selected"
  )
})

###############

test_that("show() reports dataset name if present", {
  expect_output(
    object = show(Mart(
      biomart = "ensembl",
      dataset = "xtropicalis_gene_ensembl"
    )),
    regexp = "Using the xtropicalis_gene_ensembl dataset"
  )
})

#############

test_that("Deprecation warning produced", {
  expect_error(useMart(
    biomart = "ensembl",
    host = "www.ensembl.org",
    ensemblRedirect = FALSE
  ))
})
