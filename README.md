# Cantemus-mobile-app

Introducing Cantemus the app that helps choirs plan, practice and create pieces through 
communication of other choirs and manipulation of music pieces and more.

With this app you can:

- Create Chatrooms

- Share music pieces

- Create Profiles

- Keep track of events and music pieces

## Installation 

 ### Android Studio
 
   - download the installer through this link https://developer.android.com/studio<br>
     (Android Studio download archive is here : https://developer.android.com/studio/archive)

   - Follow the instructions

   - Once done, create any file to make sure that Android Studio is working properly
     

 ### Flutter SDK setup

- Before you can run the app you will need to download the flutter sdk in the link below

- https://docs.flutter.dev/get-started/install<br>

```
  A) Installing the Flutter extension (or plugin) in Android Studio
      As we are installing Flutter for Android Studio, we will be directed to 
             https://plugins.jetbrains.com/plugin/9212-flutter

      There, I selected the Versions tab (https://plugins.jetbrains.com/plugin/9212-flutter/versions),
      configured the form to display Compatibility: Android Studio
      and chose to download Flutter 77.1.1 for its compatibility with Giraffe (2022.3.1)
  
      The downloaded file is flutter-intellij.zip
      To install it :
          a) Open Android Studio and press Ctrl+Alt+S to open the IDE settings.
          b) Select Plugins, click the cog icon and then choose Install Plugin from Disk.
          c) Select the plugin archive file (flutter-intellij.zip) and click OK.
          d) Installation process will propose to install Dart. Accept 
          e) Click OK to apply the changes and restart the IDE when prompted. 

  B) Installing Flutter itself
      I downloaded the latest version of Flutter for windows : flutter_windows_3.16.9-stable
      I then extracted the archive to a path with no special character or space
      I updated the Windows Path variable to add \<PathToFlutter\>\bin
```
- once installed locate the project folder through your terminal get in there and type "flutter run" make sure your connected to a device(phone preferrably) or emulator. Alternatively you can type "flutter run opalit_mobile" in the terminal.

- To ensure the installation went well type "flutter --version" to check if the sdk is installed properly

- Finally, install the following packages below or type "flutter pub get"

- After that, in your terminal type dart run build_runner build --delete-conflicting-outputs to correctly install the freeze models  

### Git
- Flutter website recommends installing Git 2.4 or later to manage source code<br>
  https://github.com/git-for-windows/git/releases/tag/v2.43.0.windows.1


 #### Good job you're all set :) ! 


## Configuration on my Windows 10 Pro as of 12/02/2024

- Android Studio Giraffe and Above (With Dart plugin) currently running Giraffe but a more updated version is fine

- Emulator (Comes with Android Studio, system specs are below)

- Latest Version of JDK (Also omes with Android Studio) (Currently I'm using JDK 21)

- Figma (Optional but would recommend installing the application if you do a purely designer tool)

### Emulator info 
 - API Level: 34
 
 - Resolution: 1440 x 2960
 
 - DP: 412 x 846

 - Phone skin: pixel_3_xl

 - RAM: 4GB
 
 ### Can be lowered except for the RAM (minimum of 2GB to be safe)

 - Internal Storage: 6GB 

 - VM heap: 4GB

 - SD card: 4GB


## Packages 

font_awesome_flutter - https://pub.dev/packages/font_awesome_flutter

gap - https://pub.dev/packages/gap/install

image_picker - https://pub.dev/packages/image_picker

freezed - https://pub.dev/packages/freezed

freezed_annotation - https://pub.dev/packages/freezed_annotation

build_runner - https://pub.dev/packages/build_runner

pdf_thumbnail - https://pub.dev/packages/pdf_thumbnail

json_serializable - https://pub.dev/packages/json_serializable

dio - https://pub.dev/packages/dio

async_redux - https://pub.dev/packages/async_redux

internet_connectivity_checker - https://pub.dev/packages/internet_connection_checker


## Fonts Used

TheNautigal-Regular.ttf

TheNautigal-Bold.ttf


## How To Compile Flutter Project without an ide

 - open your cli terminal 

 - navigate to the project folder (cd <path>)

 - connect to a mobile phone using a usb cable and connect it from your pc to your phone

 - verify your connected device by typing "flutter devices"

 - type in "dart run build_runner build --delete-conflicting-outputs"

 - once verified, type flutter run


## lib used in this project 
#### (note that everything within the file mentioned are all important) 

api - contains the calling of the api and also contains all of the models.

features - includes the screens, connectors and vm's all of which are needed to retrieve and distribute the data to the appropriate screens.

widgets - contains all the widgets/components needed for the screens 

misc - contains the constants, themes and the async file for the necessary features 

state - contains the actions and the state variables needed to retrieve and manipulate 
        the api data. 
        
main.dart - the main file of the app cant run without it  


### Then you're done! good job :) 
