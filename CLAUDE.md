# Veduta

Veduta is a native macOS photo editor (Swift, SwiftUI, macOS 27.0+, Apple Silicon),
in the spirit of Lightroom: light, color, masks. It is a learning project:
Zeno writes most of the code to learn Swift, image processing and GitHub workflows.

## Principles

- Native macOS first: SwiftUI and Apple frameworks, no cross-platform layers.
- Non-destructive editing: the original file is never modified; edits are a
  list of parameters applied at render time.
- Core Image first, Metal only when measured to be needed.
- The processing engine is separate from the UI and has no SwiftUI imports.
- Fast and light: measure before optimizing, and prefer Apple Silicon paths.

## Who writes what

- Zeno writes app logic, imaging code and tests. Claude explains, reviews and
  handles routine work (renames, boilerplate, CI, docs) when asked.
- A file that starts with `// LEARNER-OWNED` is Zeno's: never edit it.
  Suggest the change in chat and let Zeno type it.
- When Zeno asks for help with code, give hints first; full solutions only on request.

## Working rules

- One GitHub issue per session. Current state lives in issues, history in git.
  Never write status or diary files.
- Ask before `git commit`, `git push`, or overwriting a file you did not create
  in this session. Never force-push.
- Small, verifiable steps: each one should build and be checkable in minutes.
- English for code, comments, commits and docs. Chat with Zeno in Italian.

## Commands

- Build: `xcodebuild -project Veduta.xcodeproj -scheme Veduta -destination 'platform=macOS' build`
- Test: `xcodebuild -project Veduta.xcodeproj -scheme Veduta -destination 'platform=macOS' test -only-testing:VedutaTests`
- All tests, including slow UI tests: same command without `-only-testing`.
- Run builds and tests through the `build-runner` subagent.
- The project file is `Veduta.xcodeproj/project.xcproj` (Xcode 27 format). It is correct: never rename it to `project.pbxproj`.

## References

- Glossary of terms Zeno already knows: `docs/learning/glossary.md`

