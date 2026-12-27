# Templates

One block per file. Drop the sections with nothing real to say, and translate
the headings to the language of the files.

## CLAUDE.md

```markdown
# {{project}}

{{What it is, for whom and what it does, in two or three sentences.}}

## Commands

- `{{command}}`: {{what it does}}

## Rules

- {{a rule that applies to every task, written so it can be checked}}

## Map

- `{{path}}`: {{what lives there}}

## Read when needed

- [Overview](docs/context/overview.md): {{when to read it}}
- [Architecture](docs/context/architecture.md): {{when to read it}}
- [Development](docs/context/development.md): {{when to read it}}
```

## docs/context/overview.md

```markdown
# Overview

## Purpose

{{problem solved and why the project exists}}

## Users

{{who uses it and how}}

## Terms

- **{{term}}**: {{meaning in this project}}

## Pending

- {{what is unknown}}
```

## docs/context/architecture.md

```markdown
# Architecture

## Components

- **{{name}}** (`{{path}}`): {{responsibility and what it depends on}}

## Main flows

1. {{step, with the file that does it}}

## External services and data

- {{service, database or file, and who uses it}}

## Decisions

- {{decision and its reason, only when a source states it}}
```

## docs/context/development.md

```markdown
# Development

## Setup

{{requirements and steps}}

## Run, test and release

- `{{command}}`: {{what it does}} ({{verified or not verified}})

## Conventions

- {{naming, style, commits and review rules seen in the repository}}
```
