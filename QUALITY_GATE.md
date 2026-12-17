# Code quality and release gate

## Intended use

This repository contains B.Tech learning exercises and small academic programs. It is not a deployable production application or service. Each exercise should remain independently runnable and should document its expected input/output.

## Required testing baseline

- Compile every C source independently with C11, `-Wall -Wextra -Werror -pedantic` where existing code can meet that standard.
- Execute each program with representative valid inputs, boundary values, repeated values, and invalid input.
- Check return codes and expected output; do not rely on compilation alone.
- Test integer boundaries and reject values that would overflow the selected data types.
- Run AddressSanitizer and UndefinedBehaviorSanitizer for programs that support them.
- Keep tests isolated so one exercise's files or global state cannot affect another.
- Add equivalent automated tests for Java, Python, or other languages as those folders are introduced.

## Security and maintenance

- Treat all console input as untrusted; check conversion success and input bounds.
- Avoid unsafe functions and unchecked array indexing.
- Do not commit credentials, personal data, compiled binaries, or local IDE files.
- Review CodeQL findings and update GitHub Actions dependencies through Dependabot.

## Release criteria

A program is considered verified only for the tested compiler, platform, inputs, and expected behavior recorded by its test. The current CI compiles 18 C exercises and runs selected tests for the ascending-order exercise; it does not yet provide complete runtime coverage for all exercises.

Do not describe the entire repository as production-ready. It is an educational code collection, and broader runtime tests must be added before claiming comprehensive correctness.
