# Priya Bhatia | BDA400 | Assignment 5
crossover <- function(arr1, arr2) {
  if (!is.numeric(arr1) || !is.numeric(arr2) ||
      length(arr1) != length(arr2)) stop("Use equal numeric vectors")
  if (any(is.infinite(arr1)) || any(is.infinite(arr2)))
    stop("Infinities are not supported")
  out <- rep("None", length(arr1))
  if (length(arr1) > 1L) for (i in 2:length(arr1)) {
    if (anyNA(c(arr1[i-1L], arr1[i], arr2[i-1L], arr2[i]))) next
    if (arr1[i] > arr2[i] && arr1[i-1L] <= arr2[i-1L])
      out[i] <- "Up"
    else if (arr1[i] < arr2[i] && arr1[i-1L] >= arr2[i-1L])
      out[i] <- "Down"
  }
  out
}
