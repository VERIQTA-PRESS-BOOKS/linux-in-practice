# Chapter 3: Creating, Copying, Moving, Finding, and Deleting Files

**Book:** printed page 193 · **Competency checklist:** printed page 2751.

**Find it in the book** · Knowledge Check **327** · Final Practice **329** · Worked terminals **330** · Answers **331** · Cheat Sheet **333**.

## Compare a copy and a link

Create your Chapter 3 workspace on printed page **194**. Use `linux-part3` for the lesson examples, `file-practice` for the project lab on pages **273–294**, and `final/` for Final Practice. If you open a new Bash session, restore the workspace variable to the full path you recorded. In `final/`, follow the book’s steps to copy and link the supplied `source/app.conf`, then rename the original and compare the results.

**Optional extra practice:** [project/config/app.conf](../../practice-files/project/config/app.conf). Copy it into a separate scratch workspace. Final Practice uses the files made on page **194**.

## Evidence to save

- **Create and inspect a practice tree:** Record the intended source and destination before making a change.

- **Compare a copy and a symbolic link:** Show which data remains available after a target is renamed.

- **Verify cleanup scope:** Identify which entries belong to the exercise before removing anything.

## Worked check

The copy still contains the same bytes. The symbolic link has a name but no longer resolves under the original target path.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
