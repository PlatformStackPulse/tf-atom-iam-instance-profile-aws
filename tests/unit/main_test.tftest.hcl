# Unit Tests for tf-atom-iam-instance-profile-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:   terraform test -test-directory=tests/unit
# Run verbose: terraform test -test-directory=tests/unit -verbose
#
# NOTE: Assertions target values that are KNOWN at plan time under a mock
# provider (the tf-label id, resource name pass-through, resource count, and
# the `enabled` flag). Computed attributes such as arn/id are UNKNOWN under a
# mock provider, so we only assert those are null when the module is disabled.

mock_provider "aws" {}

variables {
  # tf-label context
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module-specific required / sample inputs
  role_name = "eg-test-thing-role"
  path      = "/"
}

# ---------------------------------------------------------------------------
# Test: module creates the instance profile when enabled (default)
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true when the module is enabled"
  }

  assert {
    condition     = length(aws_iam_instance_profile.this) == 1
    error_message = "exactly one instance profile should be planned when enabled"
  }

  assert {
    condition     = aws_iam_instance_profile.this[0].name == "eg-test-thing"
    error_message = "instance profile name must equal the tf-label id (eg-test-thing)"
  }

  assert {
    condition     = aws_iam_instance_profile.this[0].role == var.role_name
    error_message = "instance profile role must pass through the role_name input"
  }

  assert {
    condition     = aws_iam_instance_profile.this[0].path == "/"
    error_message = "instance profile path must pass through the path input"
  }
}

# ---------------------------------------------------------------------------
# Test: module creates nothing when disabled
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "enabled output should be false when the module is disabled"
  }

  assert {
    condition     = length(aws_iam_instance_profile.this) == 0
    error_message = "no instance profile should be planned when disabled"
  }

  assert {
    condition     = output.instance_profile_arn == null
    error_message = "instance_profile_arn must be null when disabled"
  }

  assert {
    condition     = output.instance_profile_id == null
    error_message = "instance_profile_id must be null when disabled"
  }

  assert {
    condition     = output.instance_profile_name == null
    error_message = "instance_profile_name must be null when disabled"
  }
}
