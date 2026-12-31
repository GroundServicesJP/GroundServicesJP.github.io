# GroundServicesJP site manual

[日本語](00-start.ja.md)

This manual is for people who write pages for the site: airport pages with ground handling information and GSX profiles, in Japanese and English.
You write text files and send them as a pull request. GitHub shows you a preview of the result, and when a maintainer merges your pull request the site is published. You do not need to install anything.

![Top of an airport page](img/page-overview.png)

## I want to...

| I want to... | Read |
|---|---|
| add a new airport | [Add an airport](01-add-a-page.en.md#add-an-airport) |
| add another kind of page | [Add an ordinary page](01-add-a-page.en.md#add-an-ordinary-page) |
| know what a front matter field does | [Front matter fields](01-add-a-page.en.md#front-matter-fields) |
| add a box, table, picture, speech bubble, video... | [Special items](02-special-items.en.md) |
| change GSX profile values | [GSX profile file](03-airport-settings.en.md#gsx-profile-file) |
| edit operator or SPOT tables | [Shared tables](03-airport-settings.en.md#shared-operator-and-spot-tables) |
| choose an airport's region, or list it as a major airport | [Regions](03-airport-settings.en.md#regions), [Major airports](03-airport-settings.en.md#major-airports) |
| send my change for review | [Send your change](04-preview-and-publish.en.md#send-your-change) |
| see my change before it is published | [See the preview](04-preview-and-publish.en.md#see-the-preview) |

## Where things are

Everything you write is in the `pages/` folder. One page is one folder.

```
pages/
|-- airports/
|   `-- rjfs/                 one airport, named by its ICAO code in lower case
|       |-- ja.md             the Japanese page
|       |-- en.md             the English page
|       |-- gsx-profile.md    GSX profile values, used by both pages
|       |-- tables/           operator and SPOT tables, used by both pages
|       `-- img/              the pictures of this airport
|-- home/                     the home page
`-- gsx-handlers/             another page: ja.md, en.md, img/
```

The rest of the repository (design, menus, build settings) is the site itself. You do not change it to write a page. If something there looks wrong, open an issue or tell a maintainer.

## The work in four steps

1. Write or change the files of your page: [Add a page](01-add-a-page.en.md), [Special items](02-special-items.en.md), [Airport settings](03-airport-settings.en.md).
2. Send them as a pull request: [Send your change](04-preview-and-publish.en.md#send-your-change). If you are not a member of the project, you start with your own copy of the repository, a fork.
3. Look at the preview that GitHub builds from your change: [See the preview](04-preview-and-publish.en.md#see-the-preview).
4. A maintainer reviews and merges it. The site is published a few minutes later.
