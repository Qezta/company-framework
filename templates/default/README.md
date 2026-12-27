
## Agent instructions

Edit `.apm/instructions/`. `nix develop` (or approved direnv entry) runs `apm install` and `apm compile` when inputs change or `AGENTS.md` or `CLAUDE.md` is missing. Set `APM_INIT=0` to skip.
