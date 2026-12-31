# Preview and publish

After this file you can send your change for review, see it as a real page before it is published, and know what happens next.

Nobody changes the published site directly. You send a change as a pull request. GitHub builds a preview of it. A maintainer reviews it and merges it, and the site is published automatically.

## Send your change

### In the browser

Good for a small change to an existing page.

1. Open the file on GitHub and choose the pencil button (**Edit this file**).
2. Make the change and choose **Commit changes...**. GitHub offers to put the change on a new branch (or in your own fork, if you are not a member of the project) and to open a pull request. Accept both.
3. To add files, such as pictures, open the folder on the same branch and choose **Add file > Upload files**.

### With git

Good for a new airport, which is several files and pictures at once.

1. Get the repository, once:
   ```sh
   git clone https://github.com/GroundServicesJP/GroundServicesJP.github.io.git
   ```
   If you are not a member of the project, fork the repository on GitHub first and clone your fork.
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

GitHub builds every pull request. The built pages are copied to a second repository that exists only to show previews, so nothing appears on the published site before the pull request is merged. A comment on your pull request gives you the address of your preview. You do not have to work it out yourself; open the link in the comment. The address has this form:

```
https://groundservicesjp.github.io/<preview repository>/pr-<number>/
```

| Part | Meaning |
|---|---|
| `<preview repository>` | the name of the second repository. It is the same for every pull request |
| `<number>` | the number of your pull request, the one after `#` beside its title. Pull request #12 is shown at `.../pr-12/` |

- It takes a few minutes after each push.
- A dark grey band at the top of every page says that it is a preview.
- If the checks are green but no comment with an address appears, ask a maintainer in the pull request. Either the pull request comes from a fork, in which case a maintainer starts the preview, or previews are not switched on for the repository yet. A green check still tells you that the site builds with your change.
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

A red mark on the pull request means that the site could not be built from your files. Choose **Details** beside the failed check and read the end of the step "Build": it names the file.

Likely causes:

- an `{% include_relative %}` line that names a file that does not exist,
- a `{%` or `{{` that is not closed,
- a mistake in the front matter, for example a missing `---` line or a quote that is not closed.

Correct the file and push again. If you cannot find the cause, say so in the pull request and a maintainer will help.

## Common mistakes

- New pictures were not added to the commit.
- Only `ja.md` or only `en.md` was changed.
- Pushing to `main`: it is refused. Push a branch and open a pull request.
- Looking at the published site instead of the preview address: your change is not there until it is merged.
