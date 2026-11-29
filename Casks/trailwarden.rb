# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 tnalbant
#
# Cask for the menu-bar app. Lives in tnalbant/homebrew-trailwarden, so users run:
#   brew tap tnalbant/trailwarden && brew install --cask trailwarden
#
# `sha256` is filled in by scripts/publish.sh from the release's SHA256SUMS. Leave the placeholder.

cask "trailwarden" do
  version "0.9.0"
  sha256 "5a07bcf5e03b0c24320e3f0c8228d3db374882b3099a4ce475f200e77e071704"

  url "https://github.com/tnalbant/trailwarden/releases/download/v#{version}/Trailwarden-#{version}.dmg"
  name "Trailwarden"
  desc "Local audit trail for coding agents"
  homepage "https://github.com/tnalbant/trailwarden"

  depends_on macos: :sonoma

  app "Trailwarden.app"

  # It lives in the menu bar; quit it before an upgrade replaces the bundle.
  uninstall quit: "app.trailwarden"

  zap trash: [
    "~/Library/Application Support/Trailwarden",
    "~/Library/Preferences/app.trailwarden.plist",
  ]
end
