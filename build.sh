#!/bin/sh

pages="build/Home.md build/Architecture.md build/Dependency-Injection.md build/Routing.md build/Database.md build/Auth.md"

pandoc $pages -o ../result.docx -V geometry:margin=1in
