test_that("the interval's column title follows the confidence level", {
    r <- corrInspect::corrInspect(data = mtcars, vars = c("mpg", "hp"), ci = TRUE, ciWidth = 90)
    expect_equal(r$tableAllVsAll$getColumn("ci")$title, "90% CI")

    r <- corrInspect::corrInspect(data = mtcars, vars = c("hp", "wt"), refVar = "mpg", ci = TRUE, ciWidth = 99)
    expect_equal(r$tableRefVsRest$getColumn("ci")$title, "99% CI")
})

test_that("every coefficient's interval is one-sided with a directional hypothesis, and it says so", {
    r <- corrInspect::corrInspect(data = mtcars, vars = c("mpg", "hp"),
        spearman = TRUE, kendall = TRUE, ci = TRUE, hypothesis = "neg")
    expect_match(r$tableAllVsAll$asDF$ci, "^\\[-1.000")
    expect_output(print(r$tableAllVsAll), "one-sided")
})

test_that("pair plots are drawn for variable names containing '|'", {
    data <- setNames(mtcars[1:3], c("a|b", "c", "d"))
    options <- corrInspect:::corrInspectOptions$new(vars = names(data), plots = TRUE, plotsFormat = "pairs")
    a <- corrInspect:::corrInspectClass$new(options = options, data = data)
    a$run()
    plot <- a$.__enclos_env__$private$.plotPairs(a$results$plotPairs$items[[1]],
        ggplot2::theme_bw(), list(color = c("black", "black"), fill = c("white", "grey")))
    expect_false(isFALSE(plot))
})
