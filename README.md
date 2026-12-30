## Status of this fork ##

This is a fork of the original [Hacker's Keyboard](https://github.com/klausw/hackerskeyboard) by Klaus Weidner, updated to build and run on current Android versions. It installs as a separate app (`org.serious_angel.hackers_keyboard`), so it does not replace other builds of Hacker's Keyboard.

Main changes from the original:

* Builds with current tools and targets SDK 37 (Android 17)
* Completion dictionaries work again, using AnySoftKeyboard's dictionary packs
* Export and import of settings
* Fixed gestures and sliding keys, and a "paste" gesture action
* Compose sequences for function keys and smileys, and Compose and circle keys in the compact layout (long-press Tab)
* Symbolic labels for Home, End and Del in the extension row
* Ice Cream Sandwich (orange) theme, used by default
* Settings to hide the Tab key and the smiley key on the Space row
* Voice input removed, as it relied on a binary library
* Docker build environment, see [docker/README.md](docker/README.md)

[Releases here](../../releases)

## Overview ##

Are you missing the key layout you're used to from your computer when using an Android device? This software keyboard has separate number keys, punctuation in the usual places, and arrow keys. It is based on the AOSP Gingerbread soft keyboard, so it supports multitouch for the modifier keys.

This keyboard is especially useful if you use Termux for SSH access. It provides working Tab/Ctrl/Esc keys, and the arrow keys are essential for devices that don't have a trackball or D-Pad (i.e. most Android devices today)

The supported keyboard layouts include Armenian (Հայերեն), Arabic (العربية),
British (en\_GB), Bulgarian (български език), Czech (Čeština), Danish (dansk),
Carpalx English (language "en-CX"), Dvorak English (language "en-DV"), English
(QWERTY), Finnish (Suomi), French (Français, AZERTY), German (Deutsch, QWERTZ),
German Neo2 (Deutsch, language "de-NE"),
Greek (ελληνικά), Hebrew (עברית), Hungarian (Magyar), Italian (Italiano), Lao
(ພາສາລາວ), Norwegian (Norsk bokmål), Persian (فارسی), Portuguese (Português),
Romanian (Română), Russian (Русский), Russian phonetic (Русский, ru-rPH),
Serbian (Српски), Slovak (Slovenčina), Slovenian
(Slovenščina)/Bosnian/Croatian/Latin Serbian, Spanish (Español, Español
Latinoamérica), Swedish (Svenska), Tamil (தமிழ்), Thai (ไทย), Turkish (Türkçe),
and Ukrainian (українська мова).

To install, get **[Hacker's Keyboard](../../releases)**
from the releases page, plus [dictionary packs for AnySoftKeyboard](https://anysoftkeyboard.github.io/languages/). English is not available there, probably because English is built into AnysoftKeyboard, and thus it doesn't need any external dictionary for it. Fortunately, you can still find an older version at [Apkpure](https://apkpure.com/english-for-anysoftkeyboard/com.anysoftkeyboard.languagepack.mirfatif.english).

## Building ##

Only [Docker](https://docs.docker.com/get-docker/) is needed, as the build runs in a container with a pinned JDK, Android SDK and NDK.

1. Clone this repository and change into its directory.
2. Build a debug APK with `docker/build.sh`. The first run builds the container image, which takes a while.
3. Install `app/build/outputs/apk/debug/app-debug.apk` on the device, for example with `adb install`.

For a signed release APK (`docker/build.sh assembleRelease`) and other details, see [docker/README.md](docker/README.md).

## Additional resources ##

See the **[Release Notes](../../releases)** for changes in this version.

Having problems? See the **[User's Guide](https://github.com/klausw/hackerskeyboard/wiki/UsersGuide)** and **[FAQ](https://github.com/klausw/hackerskeyboard/wiki/FrequentlyAskedQuestions)** of the original project, and check the [issue tracker](../../issues/) for known bugs or filing new ones.

Comments, requests, or contributions? Join the [discussion group](../../discussions/).

Application developers: see [the page about keyboard support in applications](https://github.com/klausw/hackerskeyboard/wiki/KeyboardSupportInApplications) if you want to enable the additional keys in your Android application, the same method also works for hardware USB or Bluetooth keyboards.

![hk-5row-en-s.png](hk-5row-en-s.png)
