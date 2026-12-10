# TODO

## Root resolution

- [x] Use the source file's directory for file-backed calls, including scripts
  loaded from the REPL. Search from runtime `pwd()` for calls without a
  source file, including direct REPL input and `julia -e`.
- [x] Escape only the macro arguments so `@projectroot` works with
  `using ProjectRoot: @projectroot` and resolves its own helpers even when
  the caller defines `joinpath`.
- [ ] Recognize `.git` pointer files as well as directories so Git worktrees and
  submodules can serve as project roots.

## Documentation

- [ ] Update the REPL example to show how the search can find a marked parent
  directory.
- [ ] Document that file-backed calls capture absolute paths during macro
  expansion and can retain stale paths after a precompiled package moves.
  Recommend runtime `joinpath(pkgdir(MyPackage), ...)` for assets shipped
  inside a package.

## Tests and CI

- [x] Add subprocess regression tests for direct REPL input, scripts loaded from
  the REPL, and `julia -e`.
- [x] Add regression tests for selective imports and a caller-defined
  `joinpath`.
- [ ] Add a regression test for a Git worktree with a `.git` file.
- [ ] Compare the detected root with the exact fixture path and launch
  subprocesses with `Base.julia_cmd()` so tests work with renamed checkouts
  and Julia executables outside `PATH`.
- [ ] Add CI coverage for the current stable Julia release and for Windows path
  handling.

## Maintenance

- [ ] Remove the unused `FilePathsBase` dependency and import.
- [ ] Replace the per-call dictionaries in the root search with tuples of file
  and directory markers.
