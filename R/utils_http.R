.guess_port <- function(url) {
  if (startsWith(url, "http://")) {
    return("80")
  }
  return("443")
}

## Retry rate limiting (429 and 509) and transient server errors up to 5
## attempts. Don't wait more than 60 seconds for a server's Retry-After header.
#' @importFrom httr2 req_retry resp_status
.req_retry_transient <- function(req) {
  req_retry(
    req,
    max_tries = 5,
    is_transient = \(resp) {
      resp_status(resp) %in% c(429L, 500L, 502L, 503L, 504L, 509L)
    },
    after = \(resp) {
      after <- httr2::resp_retry_after(resp)
      if (!is.na(after) && after > 60) {
        wait <- if (after < 120) {
          sprintf("%.0f seconds", after)
        } else {
          sprintf("%.0f minutes", after / 60)
        }
        stop(
          sprintf(
            "The server asked biomaRt to wait %s before trying again.",
            wait
          ),
          call. = FALSE
        )
      }
      after
    }
  )
}

.biomaRt_user_agent <- function() {
  paste(
    "biomaRt R package (https://github.com/Huber-group-EMBL/biomaRt) version",
    utils::packageVersion("biomaRt")
  )
}
