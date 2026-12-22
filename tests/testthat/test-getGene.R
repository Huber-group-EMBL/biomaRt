test_that("getGene() recognizes new ensembl name as ensembl", {
  # see https://github.com/Huber-group-EMBL/biomaRt/issues/122
  mart <- Mart(
    biomart = "ensembl",
    dataset = "hsapiens_gene_ensembl",
    host = "https://example.com/biomart/martservice",
    filters = data.frame(
      name = "affy_hg_u95av2",
      description = "Affymetrix probe ID"
    )
  )
  expected <- data.frame(ensembl_gene_id = "ENSG00000000001")
  testthat::local_mocked_bindings(getBM = function(...) expected)

  expect_no_error(
    g <- getGene(id = "1939_at", type = "affy_hg_u95av2", mart = mart)
  )
  expect_identical(g, expected)
})
