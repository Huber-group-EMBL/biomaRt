## httr2 does not run its retry loop for mocked responses, so these tests
## capture the outgoing request and check the retry policy attached to it.
capture_request <- function(url) {
  captured <- new.env()
  httr2::local_mocked_responses(
    \(req) {
      captured$req <- req
      httr2::response(status_code = 200L, url = url, body = charToRaw("ok"))
    },
    env = parent.frame()
  )
  \() captured$req
}

expect_retry_policy <- function(req) {
  transient <- \(status) {
    req$policies$retry_is_transient(httr2::response(status_code = status))
  }
  expect_identical(req$policies$retry_max_tries, 5)
  for (status in c(429L, 500L, 502L, 503L, 504L, 509L)) {
    expect_true(transient(status), label = paste("retry on", status))
  }
  for (status in c(400L, 404L, 501L)) {
    expect_false(transient(status), label = paste("no retry on", status))
  }
}

test_that("queries retry 429 and transient 5xx errors", {
  host <- "https://www.ensembl.org:443/biomart/martservice?redirect=no"
  req <- capture_request(host)
  expect_identical(.submitQueryXML(host, "<Query/>", http_config = list()), "ok")
  expect_retry_policy(req())
})

test_that("metadata requests retry 429 and transient 5xx errors", {
  url <- "https://www.ensembl.org/biomart/martservice?type=registry&requestid=biomaRt"
  req <- capture_request(url)
  expect_identical(
    bmRequest("https://www.ensembl.org/biomart/martservice", type = "registry", http_config = list()),
    "ok"
  )
  expect_retry_policy(req())
})
