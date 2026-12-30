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
- Debug and release builds share the application ID but are signed with
  different keys, so Android refuses to install one over the other ("App not
  installed"). Uninstall the installed one first.
- Release builds need `app/keystore.jks` (ignored by Git) and the
  `SIGNING_STORE_PASSWORD`, `SIGNING_KEY_ALIAS` and `SIGNING_KEY_PASSWORD`
  environment variables, which `build.sh` passes into the container. The
  keystore can be created once with the image's `keytool`:

  ```sh
  docker run --rm -it --user "$(id -u):$(id -g)" -v "$PWD/app:/out" -w /out \
      hackerskeyboard-build keytool -genkeypair -keystore keystore.jks \
      -alias release -keyalg RSA -keysize 4096 -validity 10000
  ```

  Keep it backed up, as every update must be signed with the same key.
- When `compileSdkVersion` or the Android Gradle Plugin changes, update the
  version arguments at the top of the `Dockerfile`.
