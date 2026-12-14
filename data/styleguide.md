# palette

## colors

| color  | syntax                                      | ui                                                            |
| ------ | ------------------------------------------- | ------------------------------------------------------------- |
| red    | keyword                                     | error, deleted                                                |
| orange | keyword operator                            | match paren                                                   |
| yellow | types, escape sequences, regex              | warn, marked/marker/selection, dirty                          |
| lime   | strings                                     |                                                               |
| green  | functions                                   | ok, add, staged                                               |
| aqua   | special strings/punctuation, function macro | info, change, todo, markup, unique, spell                     |
| skye   | property, docstrings                        | hint, unstaged                                                |
| snow   | modules                                     | search                                                        |
| blue   |                                             | links                                                         |
| purple |                                             |                                                               |
| pink   | constants                                   | extra/source, prompt/prefix/filter, root folder, special file |
| cherry | annotations, macro, attributes              |                                                               |

## neutrals

| color    | syntax                                           | ui                                                                                     |
| -------- | ------------------------------------------------ | -------------------------------------------------------------------------------------- |
| text     | variables                                        | text                                                                                   |
| subtext1 | param (shell), value                             | untracked, file                                                                        |
| subtext0 | operator                                         | title, msg, kind, ui text                                                              |
| overlay2 | comment                                          | strike, float title, directory, non-focused panel                                      |
| overlay1 | delimiters, raw markup, coroutine/export keyword | current linenr, tabline, conceal, inlay hints, detail/description, inactive statusline |
| overlay0 | nontext                                          | ignored, thumb, empty, indent marker, deprecated, separator                            |
| surface2 | folds                                            | inactive tab                                                                           |
| surface1 |                                                  | selection, linenr, hovered text, current scope                                         |
| surface0 |                                                  | current line, guides, win separator, hovered text, indent marker                       |
| base     |                                                  |                                                                                        |
| mantle   |                                                  |                                                                                        |
| crust    |                                                  |                                                                                        |

# terminal

| id  | color    |
| --- | -------- |
| 0   | surface1 |
| 1   | red      |
| 2   | green    |
| 3   | yellow   |
| 4   | blue     |
| 5   | pink     |
| 6   | skye     |
| 7   | subtext0 |
| 8   | overlay1 |
| 9   | red      |
| 10  | green    |
| 11  | yellow   |
| 12  | blue     |
| 13  | pink     |
| 14  | skye     |
| 15  | subtext1 |

# file icons

generally follow the colors associated with language branding or logos.

| color  | category                      | filetypes                                |
| ------ | ----------------------------- | ---------------------------------------- |
| skye   |                               | qmljs, nix, lua                          |
| blue   |                               |                                          |
| aqua   |                               | LICENSE                                  |
| green  | temporary files, health files |                                          |
| text   | plain text                    | md, txt                                  |
| orange | templates, makefiles          | tera, justfile, makefile, toml, zig, cdl |
| pink   | images, media                 |                                          |
| red    |                               |                                          |
| yellow | env, config                   | envrc, lock, json                        |
