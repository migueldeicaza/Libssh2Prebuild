libssh2 xibbon build with post-quantum `ssh-mldsa44-ed25519` composite keys, OpenSSH `UpdateHostKeys`, transport/rekeying robustness fixes, and session/auth introspection APIs.

- libssh2 source: `https://github.com/xibbon/libssh2`
- libssh2 branch: `xibbon-2026-12-31` (`d81f5ae16d1c`)
- Upstream `libssh2/libssh2` `master` base: `2f9e833ec4`
- OpenSSL source: `openssl-3.5.6` (`ML-KEM:on`, `SNTRUP761:on`, `MLDSA:on`)

### Highlights
- **Post-quantum composite signatures (`ssh-mldsa44-ed25519` / `ssh-mldsa44-ed25519-cert`):** Host keys, user keys, and user certificates via OpenSSL 3.5+, gated by `LIBSSH2_MLDSA` / `LIBSSH2_NO_MLDSA` and reported in `libssh2_build_options()` (`MLDSA:on|off`).
- **OpenSSH `UpdateHostKeys` (`hostkeys-00@openssh.com` + `hostkeys-prove-00@openssh.com`):** Added `libssh2_session_hostkey_offered()` and `libssh2_session_hostkey_prove()` with post-auth enforcement, repeat-proof protection, and keepalive coexistence.
- **Transport & rekeying robustness:** Fixed KEXINIT partial-send deadlocks, fatal send-error cleanup, half-initialized/failed `NEWKEYS` teardown (`keys_failed`), stale post-rekey `blocksize`, and stack-allocated control/EOF/keepalive packet buffers; restored upstream `EAGAIN` handling in `transport_send_existing()`.
- **Session & authentication APIs:** Added `libssh2_session_id()`, `libssh2_session_server_sign_algorithms()`, `libssh2_userauth_failure_methods()` (for MFA partial success), generalized `"webauthn-*"` + full `sk-ecdsa-sha2-nistp384@openssh.com` security key support (both callback auth and OpenSSH SK key-stub parsing in `openssl.c`), and portable `libssh2_sign_with_keydata()` / `libssh2_verify_with_publickey()`.
- **Diagnostics & hardening:** Surfaced server descriptions in `SSH_MSG_CHANNEL_OPEN_FAILURE`, printable server startup output in `sftp_init()`, fixed `agent.c` error clobbering on success, and hardened `sntrup761.c` `Hash_prefix()` against `EVP_MD_CTX` leaks.
- **Preserved:** `sntrup761x25519-sha512` (`21f85443af`), AEAD-first cipher preference, SHA-1 disablement, and all `xibbon` custom patches (`libssh2_channel_custom_request`, window auto-adjust controls, `libssh2_openssh_pem_parse_data`, ECDSA-first `hostkey_methods[]`, SFTP EOF guard, keepalive reply discarding for `-R`, and SK method leak fix).

### Supported platforms and architectures
| Platform          |  Architectures     |
|-------------------|--------------------|
| macOS             | x86_64 arm64       |
| iOS               | arm64              |
| iOS Simulator     | x86_64 arm64       |
| watchOS           | arm64_32 arm64     |
| watchOS Simulator | x86_64 arm64       |
| tvOS              | arm64              |
| tvOS Simulator    | x86_64 arm64       |
| Maccatalyst       | x86_64 arm64       |
| visionOS          | arm64              |
| visionOS Simulator| x86_64 arm64       |
