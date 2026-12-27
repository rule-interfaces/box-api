# Notice

`openapi.json` in this folder is Box's description of the Box Platform API, copied from
https://github.com/box/box-openapi at commit `048831234d25bc6a096f783db76f394d92d0cdea` (committed 22 December 2026),
where it has the same name. It was copied on 27 December 2026; it was then still the newest version there.
It is licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged from that commit.
The file names Box's terms of service (https://cloud.app.box.com/s/rmwxu64h1ipr41u49w3bbuvbsa29wku9).

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the description itself.

| Correction | Reason |
|---|---|
| The six calls on an upload session go to `upload.box.com` | their server is a variable whose default is that host, and the description states no header that would give another |
| For files, folders and web links, the four `#..._shared_link` paths are one read and one write at `?fields=shared_link`; the written link may be `null` | the four differ only in that body, and the query they share is fixed |
| `GET /shared_items` answers with a file, a folder, a web link or an app item; the three `#...` paths for the last three are gone | they are one call |
| `/oauth2/token#refresh` is gone | `/oauth2/token` takes the same fields |
| `/metadata_templates/schema#classifications` and every path that names `securityClassification-6VMVochwUWo` are gone | the calls on metadata and templates take these as `scope` and `template_key`, and the change of a template takes the same operations |
| The two thumbnail paths are `thumbnail.png` and `thumbnail.jpg` | the extension is part of the path, not a value of its own |
| `/users/{user_id}/folders/0` takes the folder as a parameter | the word is the ID of the root folder |
| The `302` of a download and of a thumbnail is a reply of the call | it is how Box gives the address of the content |
| The options of a metadata field name their `{namespace}` `{scope}` | it is the value the other calls on a template call so, and two names for one place declared one step twice |
| The outcomes of a workflow are a list | the description wraps the list in `allOf` with its description, which gives no type |

The profile also names calls: a `PUT` that changes only what is sent is `update`, the upload of a part is
`uploadPart`, an upload is `upload` or `uploadVersion`, a `POST` on an item that Box restores is `restore`, and a new
metadata instance is `create`.
