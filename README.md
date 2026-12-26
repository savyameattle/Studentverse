![Studentverse](docs/images/banner.png)

# Studentverse

An iPhone app for students to keep track of their goals, notes and schedule. I built it from April to October 2022, when I was 14. I never finished it.

## The story

I started my coding journey in 2020, during the coronavirus lockdown. I learned to code using Apple's Swift Playgrounds app, so naturally the language I became best at was Swift. From 2020 to 2022, I spent hours every day building apps and trying out ideas. It was my dream to become an app developer.

This is a project I worked on from April to October of 2022. 14-year-old me wanted to revolutionize the way students manage their time and organize their lives.

As time passed, I had less time to work on it. As the code grew bigger, it started getting tangled up, and the bugs became too frustrating to fix. With a heavy heart, I abandoned the project in October 2022.

I forgot about it for years, until I recently chanced upon it while going through old files on my computer. It was quite the throwback, to say the least. It was really cool to think about how I wanted to change an entire industry back in 10th grade. (Now, how practical that was, and how practical my idea was, is an entirely different question altogether, but at least the spirit was there.) And in this new era of vibecoding that we have entered, it's crazy to think that I spent months typing thousands of lines of code by hand and testing each version.

Studentverse never made it to the App Store. I learned that a big project gets messy really fast if you don't keep the code organized, and I didn't know how to do that yet. I'm still putting it here, because a 14-year-old cared enough to try, and that still means a lot to me.

## Screens

The app has 13 screens. Here are 8 of them.

<table>
  <tr>
    <td width="25%" align="center"><sub>Sign up</sub><br><img src="docs/images/sign-up.png" alt="Sign up"></td>
    <td width="25%" align="center"><sub>Home</sub><br><img src="docs/images/home.png" alt="Home"></td>
    <td width="25%" align="center"><sub>Goals</sub><br><img src="docs/images/goals.png" alt="Goals"></td>
    <td width="25%" align="center"><sub>New goal</sub><br><img src="docs/images/new-goal.png" alt="New goal"></td>
  </tr>
  <tr>
    <td width="25%" align="center"><sub>Notes</sub><br><img src="docs/images/notes.png" alt="Notes"></td>
    <td width="25%" align="center"><sub>Schedule</sub><br><img src="docs/images/schedule.png" alt="Schedule"></td>
    <td width="25%" align="center"><sub>New event</sub><br><img src="docs/images/new-event.png" alt="New event"></td>
    <td width="25%" align="center"><sub>Settings</sub><br><img src="docs/images/settings.png" alt="Settings"></td>
  </tr>
</table>

These are drawings based on the app's code. They are not real screenshots.

The other five are log in, new note, and the pages for opening a single goal, note or event.

## What works

- Moving between all the screens
- Filling in the forms for goals, notes and events
- Reminder notifications for goals and events
- Confetti when you finish a goal

## What doesn't work

- Nothing gets saved. The lists only show sample rows.
- Sign up and log in check what you type, but they don't create a real account. Nothing you type is stored or sent anywhere.
- The "Goals Achieved" bar always shows half.

## Technical details

- Written in Swift 5 with UIKit
- Needs iOS 15 or later
- About 4,600 lines of Swift, plus 1,900 lines for the storyboards
- Doesn't use any outside libraries

### Folders

```
Studentverse
├── Studentverse.xcodeproj    Open this in Xcode
├── Fonts                     The Montserrat font
├── docs/images               Images for this README
└── Studentverse
    ├── Assets.xcassets       Icons and logo
    ├── Delegates             Code that runs when the app starts
    ├── Model                 Goals, notes, events and shared code
    ├── Storyboard            Screen layouts
    └── View                  Code for each screen
```

### How to run it

1. Open `Studentverse.xcodeproj` in Xcode.
2. Pick an iPhone simulator and press Run.

I haven't run this version in Xcode yet, so it might need a few fixes first.

## Changes made before publishing

- Replaced all the icons and the logo. In 2022, I used icons from [Flaticon](https://www.flaticon.com). Their terms let you use the icons in an app, but not share the icon files in a public repository like this one. The ones you see here are new and were made with AI, so the app looks a little different from the original.
- Removed the donation page, which never worked. This project does not collect any money.
- Removed Firebase, because the app wasn't really using it.
- Fixed a few bugs.

## Credits

The [Montserrat](https://github.com/JulietaUla/Montserrat) font is by The Montserrat Project Authors and uses the [SIL Open Font License](Fonts/OFL.txt).

Everything else is © 2022–2026 Savya Meattle. All rights reserved. You can read the code, but please ask me before using it.

This is a personal project. It isn't on the App Store, and it has no connection to any other app or company called Studentverse.
