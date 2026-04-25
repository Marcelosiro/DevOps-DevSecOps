package main

# Rule 1: Dockerfile must not use 'latest' tag in base images
deny[msg] {
    input[i].Cmd == "from"
    val := input[i].Value
    contains(val[0], ":latest")
    msg := sprintf("Dockerfile uses 'latest' tag in FROM instruction: %s", [val[0]])
}

# Rule 2: Dockerfile must not expose port 22 (SSH)
deny[msg] {
    input[i].Cmd == "expose"
    val := input[i].Value
    val[0] == "22"
    msg := "Dockerfile exposes port 22 (SSH) which is a security risk"
}

# Rule 3: Dockerfile must not run as root user
deny[msg] {
    input[i].Cmd == "user"
    val := input[i].Value
    val[0] == "root"
    msg := "Dockerfile runs as root user which is a security risk"
}