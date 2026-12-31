# push

### Git publishing, simplified.

A lightweight, interactive Git publishing utility.

## Features

- Detects the nearest Git repository.
- Supports first-commit workflows.
- Interactive file selection.
- Reviews selected changes before committing.
- Configures an origin remote when missing.
- Fetches remote history before publishing.
- Detects branch divergence.
- Supports safe fast-forward synchronization.
- Detects unfinished merges and reports conflicts.
- Never force-pushes.
- Requires explicit confirmation before publishing.

## Requirements

- Git
- Bash 4+
- Linux or macOS

## Installation

```bash
git clone https://github.com/Sreekar-dev-w/push.git
cd push
bash install.sh
```

## Usage

Navigate into any Git repository:

```bash
cd /path/to/project
push
```

Select files using their displayed numbers:

- `1,3` selects files 1 and 3.
- `all` selects every available file.
- `q` cancels.

Review the staged changes, enter a commit message,
and confirm the final push.

## Conflict handling

When histories diverge, push offers to merge the
remote main branch into local main.

If conflicts occur, resolve them manually, stage
the resolved files, and run `push` again.

## Safety

No automatic conflict resolution.
No force pushing.
No silent overwrite of remote history.

## License

MIT License.
