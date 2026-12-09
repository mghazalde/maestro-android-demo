# Maestro Android demo

[![Maestro Android tests](https://github.com/mghazalde/maestro-android-demo/actions/workflows/maestro.yml/badge.svg)](https://github.com/mghazalde/maestro-android-demo/actions/workflows/maestro.yml)

Mobile UI test automation with [Maestro](https://maestro.mobile.dev) (declarative YAML flows) against the **Sauce Labs My Demo App** on Android. The tests run on an Android emulator in GitHub Actions on every push.

Author: Mohamed Ghazal, Senior QA / Test Automation Lead.

## What is tested

The app under test is the Sauce Labs *My Demo App* (a small shopping app made for test practice). It is a black-box test: the APK is downloaded at setup time and no app source is needed.

| ID | Flow | What it checks | Tags |
| --- | --- | --- | --- |
| TC01 | `flows/01_catalog_lists_products.yaml` | App launches and the catalog shows products | smoke, catalog |
| TC02 | `flows/02_product_detail.yaml` | Opening a product shows its detail page with an add to cart button | smoke, catalog |
| TC03 | `flows/03_login_success.yaml` | Valid user can log in; the menu then offers "Log Out" | login |
| TC04 | `flows/04_login_empty_username.yaml` | Empty username shows "Username is required" | login, negative |
| TC05 | `flows/05_login_empty_password.yaml` | Empty password shows "Enter Password" | login, negative |
| TC06 | `flows/06_login_locked_out_user.yaml` | Locked out user sees "Sorry this user has been locked out." | login, negative |
| TC07 | `flows/07_add_to_cart.yaml` | Adding a product puts it into "My Cart" | cart |
| TC08 | `flows/08_checkout_end_to_end.yaml` | Cart, login, shipping address, payment, review, place order, "Checkout Complete" | checkout, e2e |

Reusable steps live in `subflows/` (launch with cleared state, open the login screen, log in, add the backpack to the cart). All credentials, addresses and card numbers are the public test data of the demo app. Nothing real is used.

## Project layout

```
flows/       one file per test case (run by `maestro test flows`)
subflows/    shared steps, called with runFlow
scripts/     fetch-apk.sh downloads the pinned demo app APK
.github/     GitHub Actions workflow
```

## Run it locally

Prerequisites: Java 17+, [Maestro CLI](https://docs.maestro.dev/getting-started/installing-maestro), Android Studio (for an emulator) or a USB-connected Android device with USB debugging.

```bash
# 1. Install Maestro
curl -fsSL "https://get.maestro.mobile.dev" | bash

# 2. Start an Android emulator (or connect a device), then check it is visible
adb devices

# 3. Download the demo app (pinned version 2.3.0) and install it
./scripts/fetch-apk.sh
adb install apps/my-demo-app.apk

# 4. Run all flows
maestro test flows

# Run one flow, or only flows with a tag
maestro test flows/03_login_success.yaml
maestro test flows --include-tags=smoke

# JUnit report and screenshots/logs for debugging
maestro test flows --format junit --output reports/junit.xml --debug-output reports/debug
```

## Continuous integration

`.github/workflows/maestro.yml` runs on push, pull request and manual dispatch:

1. Installs Java 17 and Maestro, downloads the APK.
2. Boots an Android 13 (API 33) x86_64 emulator with [android-emulator-runner](https://github.com/ReactiveCircus/android-emulator-runner).
3. Installs the APK and runs `maestro test flows`.
4. Uploads the JUnit XML and Maestro debug output (screenshots, view hierarchy, logs) as the `maestro-reports` artifact.

## Credits and notes

- The demo app is the *My Demo App* by Sauce Labs: https://github.com/saucelabs/my-demo-app-android. It is not part of this repository and is not redistributed here. `scripts/fetch-apk.sh` downloads release 2.3.0 from the official releases page.
- Test code in this repository is MIT licensed (see `LICENSE`).
