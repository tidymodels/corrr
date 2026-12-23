d <- datasets::anscombe[, 1:7]
d[1, 1] <- NA
d <- correlate(d)

test_that("Network plot works", {
  expect_s3_class(network_plot(d), "ggplot")
  expect_s3_class(network_plot(d, colors = c("indianred2", "white", "skyblue1")), "ggplot")
})

test_that("Network plot works with 2 variables", {
  d2 <- correlate(datasets::anscombe[c("x1", "y1")])

  expect_s3_class(network_plot(d2), "ggplot")
  expect_s3_class(network_plot(d2, colors = c("indianred2", "white", "skyblue1")), "ggplot")
})

test_that("Network plot works with 1 variable", {
  d1 <- correlate(datasets::anscombe["x1"])
  expect_s3_class(network_plot(d1), "ggplot")
  expect_s3_class(network_plot(d1, colors = c("indianred2", "white", "skyblue1")), "ggplot")
})

test_that("rplot works", {
  expect_s3_class(rplot(d), "ggplot")
  expect_s3_class(rplot(d, colors = c("indianred2", "white", "skyblue1")), "ggplot")
})

test_that("autoplot works", {
  expect_s3_class(autoplot(d), "ggplot")
  expect_s3_class(autoplot(d, low = "indianred2", mid = "white", high = "skyblue1"), "ggplot")
})

test_that("plotting functions do not emit ggplot2 deprecation warnings", {
  old_opt <- options(lifecycle_verbosity = "warning")
  on.exit(options(old_opt), add = TRUE)

  expect_warning(p_r <- rplot(d, print_cor = TRUE), NA)
  expect_s3_class(p_r, "ggplot")
  expect_warning(ggplot2::ggplot_build(p_r), NA)

  expect_warning(p_net_curved <- network_plot(d, curved = TRUE), NA)
  expect_s3_class(p_net_curved, "ggplot")
  expect_warning(ggplot2::ggplot_build(p_net_curved), NA)

  expect_warning(p_net_straight <- network_plot(d, curved = FALSE), NA)
  expect_s3_class(p_net_straight, "ggplot")
  expect_warning(ggplot2::ggplot_build(p_net_straight), NA)

  expect_warning(p_auto <- autoplot(d), NA)
  expect_s3_class(p_auto, "ggplot")
  expect_warning(ggplot2::ggplot_build(p_auto), NA)
})
