# API Summary

## What is a REST API?
A REST API is a way for one program to ask another program for data over the internet. You send a request to a URL, like opening a web page, but instead of a page you get data back, usually in JSON format. I used it to get my GitHub profile details without opening the website.

## HTTP status codes observed
- **200** means OK, the request worked and the server sent the data back.
- **404** means Not Found, the server is working but the thing I asked for (like a user that does not exist) is not there. To observe a 404 yourself run:
  `curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/this-user-does-not-exist-98765`

## jq filter used
```
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```
Each part does this: `.name` reads the name field from the JSON, `.public_repos`, `.followers` and `.created_at` read the number of public repos, the follower count and the date the account was made, and the `{ }` with `key:value` pairs builds a new small JSON object with only those four fields, using names I chose (like `repos` and `joined`).
The other command, `jq length`, counts how many items are in the posts array.
