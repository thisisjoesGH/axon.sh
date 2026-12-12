#!/usr/bin/env bats

setup() {
  load ../test_helper/common-setup
  _common_setup
  load ../test_helper/logging-setup
  _logging_setup
  PATH="$PROJECT_ROOT/build:$PATH"
}

@test "server reports returns no error" {
  run -0 axon.sh server reports limit=1
}
