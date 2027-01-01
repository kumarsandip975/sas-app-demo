# SAS App Demo (Developer Repo)

![SAS Security Scan : PR Check ](https://github.com/kumarsandip975/sas-app-demo/actions/workflows/pr-check.yaml/badge.svg)

Demo developer repository showing how application teams call the central SAS security scan on every pull request.

Central repo: https://github.com/kumarsandip975/sas-security-scan

## How it works
This repo contains only SAS application code and a small caller workflow. All security rules and lint standards live in the central repo, so developers cannot weaken them.

Caller workflow (`.github/workflows/pr-check.yaml`):

    name: PR Check
    on: [pull_request, push]
    jobs:
      sas-scan:
        uses: kumarsandip975/sas-security-scan/.github/workflows/sas-scan.yaml@main
        secrets: inherit

## What gets checked
- Hardcoded passwords and secrets (custom rules + Gitleaks)
- Command execution: `X`, `CALL SYSTEM`, `SYSTASK`
- Hardcoded paths and external URL access
- SAS code style via SASjs lint with central `.sasjslint` config

Bad code fails the PR check. Fix the code and push again to pass.

## Author
Sandip Kumar - SAS Platform Administrator & DevOps Engineer, Leuven, Belgium.
