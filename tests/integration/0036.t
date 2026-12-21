Keywords: github regress patch pull
ID: 36
Title: Github Pull Request Patch uses correct headers

ClientArgs: -t github pulls -o foo -r bar -i 42 patch
VerifyClientExitCode: 0

# First request
ServerResponseStatus: 200 OK
ServerResponseBody: This is fine

VerifyRequestMethod: GET
VerifyRequestPath: /repos/foo/bar/pulls/42
VerifyRequestHeader[Accept]: application/vnd.github.v3.patch
