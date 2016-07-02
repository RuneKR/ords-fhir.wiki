#!/bin/sh

pages="Home.md Architecture.md"

pandoc $pages -o ../result.docx -V geometry:margin=1in
