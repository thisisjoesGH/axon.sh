#!/usr/bin/env bats

setup() {
  load ../test_helper/common-setup
  _common_setup
  load ../test_helper/logging-setup
  _logging_setup
  PATH="$PROJECT_ROOT/build:$PATH"
}

@test "creates room successfully" {
  run axon.sh room create name="Chinese Room" topic="thought experiments" preset="private" federate="false"
  echo "$output" >&3
  assert_output --partial "Room ID: !"
}
