# Research compendium
#
# Author: Jane Doe
# Date: 2026/11/30

# Setup project ----

## Install packages ----
pak::local_install_deps()

## Load packages & functions ----
devtools::load_all()

# Run project ----

## Download raw data ----
source(here::here("analyses", "download-data.R"))



#### en haut une suggestion des formateurs
######################################################################################
#### en bas ce que j'ai testé


#######################################################################################
#
# make.R
#
#######################################################################################

## Ajout d'un README ----
utils::file.edit(here::here("README.md"))

## Conversion d'un .Rmd (rmarkdown) ou .qmd(quarto) en un .md ----
rmarkdown::render("README.md")
quarto::quarto_render("README.md")

## Ajout de la licence GPL ----
usethis::use_gpl_license()

## Ajout de sous-répertoires ----
dir.create(here::here("data"))
dir.create(here::here("analyses"))
dir.create(here::here("outputs"))
dir.create(here::here("figures"))

## Ajout d'un fichier DESCRIPTION ----
usethis::use_description(check_name = FALSE)
usethis::use_gpl_license()

## Ajout des dépendances dans DESCRIPTION ----
usethis::use_package(package = "here", type = "Imports")
usethis::use_package(package = "utils", type = "Imports")

## Ajout d'une dépendance forte ----
usethis::use_package(package = "ggplot2", type = "Depends")

## Installation des packages manquants ----
pak::local_install_deps()

## Chargement des packages et des fonctions R ----
devtools::load_all()

source(here::here("analyses", "download-data.R"))

## add dir or files unwanted for push
utils::file.edit(here::here(".gitignore"))



test <- 5
test