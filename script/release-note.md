libssh2 xibbon build rebased onto upstream `master` with `sntrup761` post-quantum KEX support.

- libssh2 source: `https://github.com/xibbon/libssh2`
- libssh2 branch: `xibbon-sntrup761` (`21f85443af14`)
- Upstream `libssh2/libssh2` `master` base: `2f9e833ec4`
- OpenSSL source: `openssl-3.5.6`

### Highlights
- Added `sntrup761x25519-sha512` and `sntrup761x25519-sha512@openssh.com` hybrid post-quantum key exchange (`willco007/libssh2` `7e5a9e07df`).
- Rebased onto upstream `libssh2/libssh2` `master` (`2f9e833ec4`), including ML-KEM hybrid KEX prioritization and zero-padding fixes, rekey state fixes, SFTP short-write resume, and upstream raw `knownhost_check()` fix.
- Preserved all `xibbon` custom patches (custom channel requests/window auto-adjust, `libssh2_openssh_pem_parse_data`, legacy hostkey ordering, SFTP EOF guard, transport resume, keepalive reply discarding, and `webauthn-sk-ecdsa-sha2-nistp256@openssh.com` passkey authentication).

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
