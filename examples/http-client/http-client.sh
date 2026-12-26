# `http` is a package, so make a project with this file
# as `main.blood`.
$ blood new http_client
$ cd http_client
$ cp ../http-client.blood main.blood

# `blood pkg add` prints the `Dep` and `Grant` lines to
# paste into `package.blood`, then lock.
$ blood pkg add http
$ blood pkg lock

# `main` decodes a stub body. `fetch_repo` shows a live
# call with `provide { http.Client.Host }`.
$ blood run
GET https://api.github.com/repos/ada/engine
ada/engine has 5 stars
