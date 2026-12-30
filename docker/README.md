# Docker build

Builds the app in a container with a pinned JDK, Android SDK, NDK and CMake,
so nothing besides Docker is needed on the host.

```sh
docker/build.sh                   # debug APK
docker/build.sh assembleRelease   # release APK (needs signing, see below)
```

The APK is written to `app/build/outputs/apk/<variant>/`.

## Notes

- The container runs as your user rather than root, so build output is owned
  by you.
- The Gradle cache and the debug signing key are kept in
  `~/.cache/hackerskeyboard-build` (override with `BUILD_CACHE`). Keeping the
  key means each new debug build can be installed over the previous one.
- Debug builds use the same application ID as the official release but a
  different key, so Android refuses to install one over the other ("App not
  installed"). Uninstall the existing keyboard first.
- Release builds need `app/keystore.jks` and the `SIGNING_STORE_PASSWORD`,
  `SIGNING_KEY_ALIAS` and `SIGNING_KEY_PASSWORD` environment variables, which
  `build.sh` passes into the container.
- When `compileSdkVersion` or the Android Gradle Plugin changes, update the
  version arguments at the top of the `Dockerfile`.
