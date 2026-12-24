# Meal Mate — meal tracker for Android

Meal Mate is a free, open-source meal tracker for Android. It logs what you eat and shows the calories, protein, carbs and fat for each meal and for the day. It has 73 common foods built in and searches packaged foods online through Open Food Facts. You can also type what you ate in your own words, such as "a bowl of milk with cereal", and the app estimates the foods, amounts and nutrition. You can also pick a meal photo and let the app guess the dish on your phone.

![Meal Mate main screen](screenshots/08-final-main.png)

## Download

- **[Download MealMate.apk](https://github.com/jolic22202/Meal-Mate/releases/latest/download/MealMate.apk)** — the installable Android app (17.7 MB). Android 8.0 or newer. The same file is also in this repository as [MealMate.apk](MealMate.apk).
- **[MealMate.html](MealMate.html)** — the same app as a single web page. Keep the `models` folder next to it so Photo AI can find its model.

More screenshots are in the [`screenshots`](screenshots) folder.

## Install the APK on your phone

1. Open the [MealMate.apk download link](https://github.com/jolic22202/Meal-Mate/releases/latest/download/MealMate.apk) on your Android phone.
2. Open the downloaded file.
3. If the phone asks, allow installs from the app you opened the file with (for example Files or Chrome). This is the normal "Install unknown apps" setting.
4. If Play Protect shows a warning, tap **More details**, then **Install anyway**. The APK is signed with a standard debug key, so the phone does not know the developer.
5. Tap **Install**, then **Open**.

Meal Mate needs Android 8.0 or newer. It asks for internet access for the online packaged-food search and for online AI estimates. It has no ads, no account, no sign-up and no API key.

This APK is for installing directly on a phone. It is not set up for the Google Play Store. A Play Store release needs a private signing key and an Android App Bundle.

## How to use it

- Tap **Add food**, or tap **+** on a meal card, to open the food search.
- With the search box empty, pick a category to see common foods. Or type a name, such as "corn flakes", "milk" or "banana". Common foods appear first, then packaged foods from Open Food Facts.
- Tap a food. Pick the meal (Breakfast, Lunch, Dinner or Snacks), enter the amount, and choose a unit such as a bowl, a glass, a slice or grams. The screen shows the calories and protein, carbs and fat for that amount before you add it.
- Tap **Add to Breakfast** (or the meal you picked) to save it to the day at the top of the screen.
- The ring at the top shows calories eaten, calories left and the three main nutrients against your goals.
- Tap **Goals** to change your daily targets. The starting values are general estimates for an average adult: 2,000 kcal, 100 g protein, 250 g carbs and 70 g fat.
- Tap the arrows beside the date to look at another day. You can log food on an earlier day too.
- Tap **×** beside a logged food to remove it. Tap **Undo** in the message at the bottom to put it back.
- The back button on your phone closes an open search or amount screen before it leaves the app.

Your log and goals are saved only on that phone. If you uninstall the app or clear its data, they are deleted. There is no sync between phones.

### Describe a meal (AI estimate)

- Tap **✨ Describe** at the bottom of the main screen, or open **Add food** and choose the **✨ Describe** tab.
- Type what you ate in your own words. For example: "I had a bowl of milk with cereal", "2 eggs and toast for lunch" or "a chicken burrito and a lemonade".
- Tap **✨ Estimate meal**. The app shows the foods it found, with an amount, unit, calories, protein, carbs and fat for each one.
- Change the meal, amount or unit if you want. Tap **×** to remove an item. Then tap **Add … to …** to save all the items to your day.
- You can say which meal it was: "for breakfast", "for lunch", "for dinner" or "for a snack".

How it works:

- Common foods and common portion words (a bowl, a cup, a glass, slices, grams, tablespoons, and so on) are worked out on the phone. This part is instant and works without internet.
- Other dishes use a free online AI estimate from Pollinations.ai. No API key or account is needed. The app sends only the food text that you type to that service.
- AI estimates are rough guesses. The free AI service can be busy or unavailable. It allows **one estimate every 45 seconds**. If you try again sooner, the app shows a message with a countdown until the free AI is ready. Common foods still work during the wait, and you can use **Search foods** instead.

![Free AI wait message](screenshots/32-cooldown.png)

### Photo AI

- Open **Add food** and choose the **📷 Photo** tab. Tap **📷 Choose a photo** and pick a meal photo.
- The app guesses the dish on your phone. Your photo is not uploaded. It shows up to four dish guesses with a rough percentage. Tap the right dish if the first guess is wrong.
- Check the amount and unit, pick the meal, then tap **Add … to …**. You can also tap **Another photo** or **✨ Describe instead**.
- The photo AI knows 101 common dishes (pizza, sushi, ramen, hamburger, salad, cake and more). It gives one dish for the whole photo, so mixed plates can be wrong. It cannot see oil, sauces or the exact portion. Always check the dish and amount.
- The first use needs internet to load about 30 MB of AI tools. The dish model is built into the APK. The photo AI uses the open Food-101 dish list and the EfficientNet-B0 model by Lumia101 (MIT license).

![Photo AI result](screenshots/30-photo-result.png)

### About the numbers

Common foods use average nutrition values and are estimates. AI estimates are rougher still. Packaged foods come from Open Food Facts, a public food database filled in by volunteers. Those entries can be incomplete, out of date or entered for a different version of a product. The app shows a note when a product has missing values. Check the label when the number matters.

The app uses Open Food Facts data under the Open Database License (ODbL). The attribution is shown in the app and in the search results.

### Try the web version

Open `MealMate.html` in a browser to use the app without installing it. Keep the `models` folder next to it so Photo AI can find its model. Common foods, food logging and the offline part of Describe meal work without internet. Online packaged-food search and online AI estimates can be blocked by the browser when the file is opened directly from your computer; serve the page from a web address (or use the APK) for those parts.

## Project layout

```text
MealMate.apk                       Built app, ready to install
MealMate.html                      Browser copy of the app
models/food101/model.onnx          Dish model for the browser copy
screenshots/                       Pictures of the app screens
app/index.html                     The app: layout, styles, food data and logic
app/models/food101/model.onnx      Dish model used by the Android build
android/                           Android wrapper project (Java + Gradle)
scripts/build-apk.sh               Copies the app page, builds the APK, saves it in files/
LICENSE                            MIT License
```

The generated `android/app/src/main/assets/` folder is made from `app/` during a build, so it is not kept in this repository.

## Make the APK again after a change

The whole app lives in `app/index.html`. After you edit it, rebuild the APK in one of these ways.

### Option A — Android Studio (no command line)

1. Install Android Studio from https://developer.android.com/studio if you do not have it.
2. Open the `android` folder as a project. Let it finish syncing. If it asks, install **SDK Platform 34** and **Build-Tools 34.0.0**.
3. In the menu, choose **Build → Build App Bundle(s) / APK(s) → Build APK(s)**.
4. When the build finishes, click **locate** in the message. The new APK is at `android/app/build/outputs/apk/debug/app-debug.apk`.
5. Copy that file over `MealMate.apk` in the project root, or send the new file to your phone.

The Android project copies the latest `app/index.html` into the app automatically, so you do not need to copy it by hand.

### Option B — command line

You need Java 17 or newer, the Android SDK with **SDK Platform 34** and **Build-Tools 34.0.0**, and either Gradle 8.7+ or the included Gradle wrapper.

```bash
export ANDROID_HOME="$HOME/Android/Sdk"     # macOS: "$HOME/Library/Android/sdk"
cd /path/to/this/project
bash scripts/build-apk.sh
```

On Windows, run the script in Git Bash or WSL, or use Android Studio. The script writes the new APK to `files/MealMate.apk`. Copy it to `MealMate.apk` in the project root to replace the download.

If you prefer Gradle directly:

```bash
cd android
./gradlew assembleDebug       # Windows: gradlew.bat assembleDebug
```

The APK is then at `android/app/build/outputs/apk/debug/app-debug.apk`.

## If something does not work

- **"App not installed"** — there may be an older Meal Mate with a different signature on the phone. Uninstall the old copy first, then install again.
- **Online search says it is not available** — check the phone's internet connection and tap **Try again**. Common foods still work without internet.
- **The AI estimate says it is busy or not available** — the free online AI allows one estimate every 45 seconds and can be down. Wait for the countdown, then try again, or use **Search foods**. In Describe meal, common foods still work without internet.
- **Photo AI says it could not start** — the first use needs internet to load about 30 MB of AI tools. Check the connection and try again. You can still use **✨ Describe** or **Search**.
- **The photo guess is wrong** — tap one of the other dish guesses, or use **✨ Describe** to type what you ate. Photo AI knows 101 dishes and gives a rough guess only.
- **An AI amount looks wrong** — change the amount or unit in the review list before you add it. AI portions are rough guesses.
- **A packaged food has strange numbers** — this comes from the public database. Pick another result for the same product or use a common food instead.

## License and credits

The Meal Mate app code is open source under the [MIT License](LICENSE).

- The Photo AI dish model is from [Lumia101/Food101-EfficientNet-B0](https://huggingface.co/Lumia101/Food101-EfficientNet-B0) and uses the MIT License.
- The Photo AI runs with [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (MIT License).
- Packaged-food data comes from [Open Food Facts](https://world.openfoodfacts.org/), used under the Open Database License (ODbL).
- Online AI estimates use the free service from [Pollinations.ai](https://pollinations.ai/).

Meal Mate is not a medical app. Nutrition values are estimates.
