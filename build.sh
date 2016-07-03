#!/bin/sh

pages="build/Home.md build/Architecture.md build/Dependency-Injection.md build/Routing.md"

pandoc $pages -o ../result.docx -V geometry:margin=1in
