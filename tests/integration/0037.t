Keywords: github regress diff pull
ID: 37
Title: Github Pull Request Diff uses correct headers

ClientArgs: -t github pulls -o foo -r bar -i 42 diff
VerifyClientExitCode: 0

# First request
ServerResponseStatus: 200 OK
ServerResponseBody: This is fine

VerifyRequestMethod: GET
VerifyRequestPath: /repos/foo/bar/pulls/42
VerifyRequestHeader[Accept]: application/vnd.github.v3.diff
