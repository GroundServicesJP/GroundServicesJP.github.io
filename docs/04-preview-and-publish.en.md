# Preview and publish

After this file you can send your change for review, see it as a real page before it is published, and know what happens next.

Nobody changes the published site directly. You send a change as a pull request and look at a preview of it. A maintainer reviews it and merges it, and the site is published automatically.

## Send your change

Where you work depends on whether you are a member of the project, that is, whether you may push to its repository.

| You are | You work | Your preview is |
|---|---|---|
| not a member | in your own copy of the repository, a fork: [Work in a fork](#work-in-a-fork) | your fork's own site |
| a member | on a branch of the project's repository: [Work on a branch](#work-on-a-branch) | under the site's address, at `/pr-<number>/` |

## Work in a fork

For everyone who is not a member. A fork is your own copy of the repository on GitHub. You may change it freely, and it builds its own copy of the site: that copy is your preview.

### Set up your fork

You do this once.

1. Open <https://github.com/GroundServicesJP/GroundServicesJP.github.io> and choose **Fork**. Keep the repository name and choose **Create fork**.
2. In your fork, open the **Actions** tab. GitHub does not build anything in a new fork until you allow it: choose **I understand my workflows, go ahead and enable them**.
3. In your fork, open **Settings > Pages**. Under **Build and deployment**, set **Source** to **GitHub Actions**.
4. Open the **Actions** tab again, choose **Build and publish** in the list on the left, then **Run workflow**. This builds your fork's site for the first time.

After a few minutes your copy of the site is at this address, with your GitHub user name in it:

```
https://<your user name>.github.io/GroundServicesJP.github.io/
```

For the user name `example` it is `https://example.github.io/GroundServicesJP.github.io/`. **Settings > Pages** of your fork shows the address too.

### Make your change

Work on the `main` branch of your fork. Your fork's site is built from that branch.

**In the browser.** Open the file in your fork, not in the project's repository, and choose the pencil button (**Edit this file**). Make the change, choose **Commit changes...** and keep **Commit directly to the `main` branch**. To add files, such as pictures, open the folder and choose **Add file > Upload files**.

**With git.** Good for a new airport, which is several files and pictures at once.

```sh
git clone https://github.com/<your user name>/GroundServicesJP.github.io.git
cd GroundServicesJP.github.io
```

Add and change the files, then:

```sh
git status
git add -A
git commit -m "Add Example Airport (RJXX)"
git push
```

Read the `git status` list before `git add -A`, so that you do not add files by accident.

Every push to `main` of your fork builds your fork's site again. The **Actions** tab of your fork shows the progress. When the run has a green mark, look at your pages on your fork's site: [See the preview](#see-the-preview).

### Open the pull request

When the preview looks right, open your fork on GitHub and choose **Contribute > Open pull request**. In the description, give the address of your page on your fork's site, so that the reviewer can open it.

To correct something later, commit to `main` of your fork again. The pull request and your fork's site both follow.

On your first pull request, the check may wait until a maintainer allows it to run.

### Before your next change

Wait until your pull request is merged or closed. Your change is then in the project's repository as one new commit, and your fork has to catch up:

1. Open your fork on GitHub and choose **Sync fork**.
2. If GitHub offers **Discard commits**, choose it. Those commits are the change that was merged, so nothing is lost. Otherwise choose **Update branch**.
3. If you work with git, bring your computer's copy in line as well. This removes changes there that you have not pushed:
   ```sh
   git fetch origin
   git reset --hard origin/main
   ```

Do this before every new change, so that you start from the current site.

## Work on a branch

For members of the project.

### In the browser

Good for a small change to an existing page.

1. Open the file on GitHub and choose the pencil button (**Edit this file**).
2. Make the change and choose **Commit changes...**. GitHub offers to put the change on a new branch and to open a pull request. Accept both.
3. To add files, such as pictures, open the folder on the same branch and choose **Add file > Upload files**.

### With git

Good for a new airport, which is several files and pictures at once.

1. Get the repository, once:
   ```sh
   git clone https://github.com/GroundServicesJP/GroundServicesJP.github.io.git
   ```
2. Make a branch, add your files, and push:
   ```sh
   git switch -c add-rjxx
   git status
   git add -A
   git commit -m "Add Example Airport (RJXX)"
   git push -u origin add-rjxx
   ```
   Read the `git status` list before `git add -A`, so that you do not add files by accident.
3. Open the pull request. GitHub prints the link after the push.

To correct something later, commit and push to the same branch. The pull request and its preview follow.

## See the preview

A dark grey band at the top of every page tells you that you are looking at a preview and not at the published site.

**If you work in a fork**, the preview is your fork's site:

```
https://<your user name>.github.io/GroundServicesJP.github.io/
```

- It shows the `main` branch of your fork and is built again after every push. That takes a few minutes.
- If it does not change, open the **Actions** tab of your fork. A red mark means that the site could not be built: see [If a check fails](#if-a-check-fails). If no run is listed, a step of [Set up your fork](#set-up-your-fork) is missing.

**If you work on a branch**, GitHub builds a preview of your pull request and puts a comment with its address on the pull request. The address is the site's address followed by `pr-` and the number of the pull request, the one after `#` beside its title. Pull request #12 is shown here:

```
https://gsjp.info/pr-12/
```

- It is built again after every push to the pull request. That takes a few minutes.
- Anyone who knows the address can open it, so do not push anything that must stay private.
- If no comment appears, look at the checks on the pull request. A red mark means that the site could not be built: see [If a check fails](#if-a-check-fails).
- Only the five pull requests that were changed last have a preview.
- The preview is removed after the pull request is merged or closed.

### What to check

![A page on a phone](img/phone.png)

1. **Both languages**: use the language button on your page.
2. **Phone width**: make the browser window narrow. Look at tables, side-by-side blocks and pictures.
3. **Links, pictures and link cards**: click them. A link card shows a title and a picture.
4. **Lists**: a new airport appears on its region page, and on "Major Airports" if you set `major: true`.

## Review and publication

1. A maintainer reads your change. Questions and requests come as comments on the pull request.
2. After approval the maintainer merges it.
3. The site is rebuilt and published within a few minutes. Open your page on the site and check it once more.

## If a check fails

A red mark means that the site could not be built from your files. On a pull request, choose **Details** beside the failed check. In the **Actions** tab of a fork, open the run with the red mark and then the job with the red mark. In both places, read the end of the step "Build": it names the file.

Likely causes:

- an `{% include_relative %}` line that names a file that does not exist,
- a `{%` or `{{` that is not closed,
- a mistake in the front matter, for example a missing `---` line or a quote that is not closed.

Correct the file and push again. If you cannot find the cause, say so in the pull request and a maintainer will help.

## Common mistakes

- New pictures were not added to the commit.
- Only `ja.md` or only `en.md` was changed.
- Pushing to `main` of the project's repository: it is refused. Push a branch and open a pull request.
- In a fork, editing the file in the project's repository instead of your fork, or on another branch than `main`: your fork's site does not show such a change.
- Looking at the published site instead of the preview address: your change is not there until it is merged.
