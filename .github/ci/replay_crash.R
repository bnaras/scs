## Fork-only CI helper (bnaras/scs ci-oldmac). Replays complex_PSD, the problem
## CRAN's r-oldrel-macos-arm64 crashes on, the way inst/tinytest/test_problems.R
## calls scs(); if that survives, runs the whole tinytest suite in this process.
library(Matrix)
library(slam)
library(scs)
cat("scs", as.character(packageVersion("scs")), "from",
    dirname(getNamespaceInfo("scs", "path")), "\n")

d <- readRDS(system.file("tinytest", "problem_results", "complex_PSD.RDS", package = "scs"))
sol <- scs(A = d$data$A, P = d$data$P, b = d$data$b, obj = d$data$obj,
           cone = d$cone, initial = d$initial, control = d$settings)
cat("complex_PSD survived: status", sol$info$status, "iter", sol$info$iter, "\n")

tinytest::run_test_dir(system.file("tinytest", package = "scs"))
cat("tinytest survived\n")
