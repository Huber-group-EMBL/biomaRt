library(httptest2)

# Serve requests exclusively from recorded fixtures. Missing fixtures raise
# httptest2_request errors instead of recording live responses.
.mockPaths(testthat::test_path("all_200"))
use_mock_api()
withr::defer(stop_mocking(), envir = testthat::teardown_env())

# Keep test caches out of the user's BiocFileCache.
test_cache <- withr::local_tempdir(
  "biomart-test-cache-",
  .local_envir = testthat::teardown_env()
)
withr::local_envvar(
  BIOMART_CACHE = file.path(test_cache, "cache"),
  .local_envir = testthat::teardown_env()
)
