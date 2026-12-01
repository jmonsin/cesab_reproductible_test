#######################################################################################
#
# dl_wildfinder_data.R
#
#######################################################################################

#' Title
#'
#' @param filename
#' @param path
#'
#' @returns
#'
#' @export
#' @examples

dl_wildfinder_data <- function(filename, path=here::here("data", "wildfinder")) {

  ## Download file ----
  utils::download.file(
    url = paste0(
      "https://raw.githubusercontent.com/rdatatoolbox/datarepo/main/data/wildfinder/",
      filename
    ),
    destfile = here::here(path, filename),
    mode = "wb"
  )

  return(invisible(NULL))

}
