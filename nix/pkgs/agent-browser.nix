# Homebrew installs this through npm, but the npm package exists only to ship a
# prebuilt binary per platform: the root package.json has no dependencies and
# bin/agent-browser.js is a launcher that execs the matching native build. The
# actual program is the Rust crate in cli/, so this builds that directly.
{
  lib,
  rustPlatform,
  fetchurl,
}:

rustPlatform.buildRustPackage rec {
  pname = "agent-browser";
  version = "0.38.0";

  src = fetchurl {
    url = "https://github.com/vercel-labs/agent-browser/archive/refs/tags/v${version}.tar.gz";
    sha256 = "93095fef92911656aa89172ffad150420dd976009bff6dc685936235ac61010c";
  };

  sourceRoot = "${pname}-${version}/cli";

  cargoHash = "sha256-Vs20XBrEhT5fEaZQVpLuu4MErGv04pLdsHqQAE2E8wc=";

  # The remaining 1368 tests run. These ten need things the build sandbox does
  # not have: a populated PATH to probe with `which`, the macOS Keychain, and a
  # writable home directory.
  checkFlags = [
    "--skip=doctor::helpers::tests::test_which_exists_matches_common_binaries"
    "--skip=doctor::helpers::tests::test_which_path_returns_an_existing_binary"
    "--skip=native::actions::tests::test_credentials_roundtrip_via_actions"
    "--skip=native::actions::tests::test_handle_har_stop_without_path_uses_default_location"
    "--skip=native::auth::tests::test_decrypt_json_payload_format"
    "--skip=native::auth::tests::test_encrypt_decrypt_roundtrip"
    "--skip=native::auth::tests::test_encrypted_output_is_json_format"
    "--skip=native::auth::tests::test_get_encryption_key_from_env"
    "--skip=native::parity_tests::test_auth_profile_name_validation"
    "--skip=native::parity_tests::test_auth_save_and_show"
  ];

  meta = {
    description = "Browser automation CLI for AI agents";
    homepage = "https://agent-browser.dev/";
    license = lib.licenses.asl20;
    mainProgram = "agent-browser";
  };
}
