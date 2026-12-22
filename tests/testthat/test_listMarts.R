test_that("listMarts returns a data.frame", {
  withr::local_envvar(
    BIOMART_CACHE = file.path(
      withr::local_tempdir("biomart-test-cache-"),
      "cache"
    )
  )
  ensembl_marts <- listMarts(host = "https://jun2026.archive.ensembl.org")
  expect_s3_class(ensembl_marts, class = "data.frame")
  expect_identical(colnames(ensembl_marts), c("biomart", "version"))
})

test_that("Error when old URL is used", {
  testthat::local_mocked_bindings(
    bmRequest = function(...) "not a BioMart registry"
  )
  expect_error(
    listMarts(host = "www.biomart.org", useCache = FALSE),
    regexp = "Unexpected format to the list of available marts"
  )
})
