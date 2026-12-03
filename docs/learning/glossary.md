# Glossary

- **entry point**: the point in the code where the program starts running. Think of it as the `main` function in C.
- **scene**: a description of a kind of window that displays the app
- **package**: these are shown as files in Finder, but they are actually a directory containing something (Veduta.app is a package too, even though it looks like a file in the UI)
- **target**: what Xcode builds (up to now: Veduta, VedutaTests and UI Tests)
- **layered build settings**: a way of specifying settings so that default values can be overwritten by other components. This approach is used in configuration files managed by Xcode (e.g. `project.xcproj`)
- **destination**: where the built app will run (e.g. your Mac)
- **code signing**: a procedure that adds information to the built code which allows to tell who created the software and whether it changed
- **subagent**: another agent which performs some additional tasks along with the one with which the user iteracts, useful for routines like log reading and test runs
- **XCode scheme for build and execution configuration**: while a target is _what_ Xcode builds, a scheme tells _how_ it is built, through proper settings and configurations. Useful when you want to tell Xcode what to do when doing different things during the development process: running, testing, build are typical scenarios where different schemes can be used. It is a collection of targets to build, a configuration to use, and a blueprint for executing tests. As an example, it determines what happens when you press run in XCode.
- **actor**: type designed to safely manage mutable state in concurrent code
- **main actor**: a Swift rule that that assigns code to the main thread
- **nonisolated**: keyword that, when attached to a function, allows to call that function from outside its encapsulation environment by other actors
- **CI**: continuous integration, a practice that enhances the development experience and the delivery of software by managing frequent updates to code primarily through automated means and tests upon code edits.
- **workflow (GitHub)**: github feature which allows to describe things to do automatically when something happens in the online repository
- **action**: ready-to-use building block of workflows, specific subtasks in the whole pipeline already written by someone else (uses: action/...)
- **job**: smaller step of a workflow
- **hook**: small script that Claude launches when something happens. It cannot be forgotten. CLAUDE.md are basically suggestions, hooks are stricter rules
- **skills**: specified in the SKILL.md file, they allow to create / commands that trigger a desired behavior of the agent
