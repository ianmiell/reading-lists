# Reading lists

The hub page at https://ianmiell.com/reading/: one card per annotated reading list, with a link, a short description and the reader's progress. All the pages share the ianmiell.com origin, so the hub reads the ticks each list saves in localStorage.

The lists, each its own repo next to this one:

| Path | Repo | localStorage key |
|---|---|---|
| `/litcrit/` | `critical-theory-reading-list` | `ct-read-v1` |
| `/joyce/` | `james-joyce-reading-list` | `joyce-read-v1` |
| `/psychoanalysis/` | `psychoanalysis-reading-list` | `psa-read-v1` |
| `/modernism/` | `modernism-reading-list` | `modernism-read-v1` |

Each list links back here from the top of its header.

## Adding a list

An external list (like the Papperoni card) takes `ext` (a source line) instead of `n`, `s` and `key`, and gets no progress bar.

Add an entry to the `L` array in `index.html` (path, title, number of texts and sections, localStorage key, accent colour, description), and add the new repo to `deploy/install-all.sh`.

## Publishing

```
sudo deploy/install.sh        # just this page
sudo deploy/install-all.sh    # this page and every list
```
