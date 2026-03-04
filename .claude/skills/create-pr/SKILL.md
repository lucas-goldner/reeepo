# Create PR - Pull Request Creation Skill

Automatically creates a Pull Request based on changes, with code review, testing verification, and proper peer reviewer assignment.

Triggered by keywords: `create pr`, `make pr`, `create pull request`, `pr create`, `make pr please`, etc.

---

## Usage

- `/create-pr` - Prompts for issue number/link
- `/create-pr <issue-number>` - Creates PR based on the specified issue (e.g., `/create-pr #123`)
- `/create-pr <issue-url>` - Creates PR based on GitHub issue URL
- `/create-pr --draft` or `/create-pr -d` - Creates as Draft PR
- `/create-pr --no-review` - Skips code review step

---

## Workflow

### Step 1: Get Issue Information

1. If no issue number/link provided, prompt user: "Enter issue number or GitHub URL:"
2. Parse issue number/URL to extract the issue ID
3. Fetch issue details using GitHub CLI:
   ```bash
   gh issue view <issue-number> --json number,title,body,labels
   ```
4. Display issue summary to user for confirmation

### Step 2: Code Review

1. Ask user if they want a detailed code review:
   - If yes: Perform thorough review of current staged changes
   - If no: Review staged changes at a high level
2. Display review results
3. Confirm with user: "Create PR with these changes? [y/n]"
   - If no: Stop the workflow
   - If yes: Continue to next step

### Step 3: Test Verification

1. Analyze changed files to determine if tests are needed:
   - **Unit Tests**: Changes to business logic files (facade, store, view_model, repository, api_client)
   - **Widget/Integration Tests**: Changes to UI components (screen, page, component)
2. Check if test files exist for changed files (e.g., `lib/xxx/yyy.dart` → `test/xxx/yyy_test.dart`)
3. If tests are missing:
   ```
   The following files are missing tests:
   - lib/xxx/facade/yyy_facade.dart (Unit Test recommended)
   - lib/xxx/component/zzz_component.dart (Widget Test recommended)

   Generate tests automatically?
   1. Generate Unit Tests
   2. Generate Widget Tests
   3. Generate both
   4. Continue without tests
   ```
4. Generate tests if selected, or continue

### Step 4: Branch Verification

1. Get current user email: `git config user.email`
2. Verify current branch:
   - If on `develop`: Suggest appropriate branch name based on issue (e.g., `feat/issue-123-description`)
   - If on another branch: Confirm it's the correct branch to branch from
3. Create and checkout new branch if needed

### Step 5: Staged Changes Verification

1. Check for uncommitted changes:
   ```bash
   git status --porcelain
   ```
2. If uncommitted changes exist:
   ```
   ⚠️ Warning: You have uncommitted changes!
   These will not be included in the PR.
   Continue? [y/n]
   ```
3. List all staged commits: `git log develop..HEAD --oneline`

### Step 6: Diff Analysis

1. Analyze committed changes:
   ```bash
   git diff develop...HEAD --name-only
   ```
2. Categorize changed files:
   - UI files (screen/, page/, component/)
   - Logic files (facade/, store/, view_model/, repository/, api_client/)
   - Other files
3. Determine if visual evidence is needed

### Step 7: Visual Evidence Collection (if needed)

If UI files changed:
1. **UI-only changes** (no logic changes) → Screenshot required
2. **UI + Logic changes** → Video required
3. Prompt user:
   ```
   This PR includes UI changes. Please provide:
   📸 Screenshots (Before / After)
   (If logic also changed) 🎬 Demonstration video

   Enter image/video URLs or file paths (comma-separated):
   ```
4. Validate and store evidence URLs

### Step 8: Generate PR Title and Body

1. Generate PR title based on issue and changes:
   - Extract type from issue labels or content (feat, fix, refactor, docs, etc.)
   - Format: `[Type] Short description from issue`
   - Example: `[feat] Add user authentication`

2. Generate PR body using template:
   ```markdown
   ## Description
   [Summary of changes from issue]

   ## Issue Reference
   Closes #[issue-number]

   ## Changes Made
   - [Changed file/component 1]
   - [Changed file/component 2]

   ## Type of Change
   - [ ] Bug fix
   - [ ] New feature
   - [ ] Breaking change
   - [ ] Documentation update

   ## Testing
   [Describe testing performed]

   ## Screenshots / Videos
   [Visual evidence from Step 7, if collected]

   ## Checklist
   - [ ] Code follows project style guidelines
   - [ ] Self-review of code completed
   - [ ] Tests added/updated
   - [ ] No new warnings generated
   ```

3. Review generated content with user before submission

### Step 9: Reviewer Assignment

1. Parse `.github/reviewers/` config files if they exist (or use simple assignment)
2. Identify available reviewers:
   - Look for team members or recent contributors
   - Exclude PR author
3. Assign 1-2 reviewers based on:
   - Code area expertise (file changes)
   - Recent activity (who made similar changes)
   - Review load balancing
4. Present selection to user with reasoning:
   ```
   Assigning reviewers:
   - @reviewer1 (worked on similar components)
   - @reviewer2 (feature area expertise)

   Approve? [y/n]
   ```

### Step 10: Create PR

1. Prepare PR creation command:
   ```bash
   gh pr create \
     --title "[Title from Step 8]" \
     --body "[Body from Step 8]" \
     --reviewer [reviewer1],[reviewer2] \
     --base develop
   ```

2. Add `--draft` flag if `--draft` or `-d` argument was provided

3. Execute PR creation and display result:
   ```
   ✅ PR created successfully!
   URL: https://github.com/[owner]/[repo]/pull/[number]
   ```

---

## Configuration Files

The skill looks for these optional files in `.github/reviewers/`:

- `peer_reviewers.yml` - List of team members who can review PRs
- `final_reviewers.yml` - Senior reviewers for final approval

**Example format:**
```yaml
# .github/reviewers/peer_reviewers.yml
reviewers:
  - name: john
    email: john@example.com
  - name: jane
    email: jane@example.com
```

---

## Important Notes

- **Uncommitted changes warning**: Always alert if there are uncommitted changes (Step 5)
- **Test generation**: Offer to generate missing tests before PR creation
- **Visual evidence**: Required for UI-related changes
- **Reviewer assignment**: Always show reasoning and ask for confirmation
- **Draft mode**: Use `--draft` flag to create PR without automatic checks
- **Issue linking**: Always link PR to original issue using "Closes #[number]"

---

## Troubleshooting

**Issue with fetching issue details:**
- Ensure GitHub CLI (`gh`) is authenticated and installed
- Verify issue number is correct

**No reviewers available:**
- Check `.github/reviewers/` configuration files exist
- Manually specify reviewers if needed

**Test generation fails:**
- Check that testing framework (flutter_test) is set up correctly
- Review generated test file and adjust if needed
