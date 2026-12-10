# Dev IRSA roles that infra-terraform created (aws/iam_sdk_apps_irsa.tf) and
# this workspace now owns. infra-terraform forgets them with removed blocks
# (destroy = false), so apply that first: until then both states manage them.
# Delete this file once the import has been applied.

import {
  provider = aws.dev
  to       = aws_iam_role.dev_irsa["bboard0"]
  id       = "sdk-apps-dev-bboard0-irsa"
}

import {
  provider = aws.dev
  to       = aws_iam_policy.dev_irsa_bucket["bboard0"]
  id       = "arn:aws:iam::368076259134:policy/sdk-apps-dev-bboard0-bucket"
}

import {
  provider = aws.dev
  to       = aws_iam_role_policy_attachment.dev_irsa_bucket["bboard0"]
  id       = "sdk-apps-dev-bboard0-irsa/arn:aws:iam::368076259134:policy/sdk-apps-dev-bboard0-bucket"
}
