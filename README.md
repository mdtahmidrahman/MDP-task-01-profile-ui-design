# Profile UI Design

A modern, interactive, and responsive User Profile Screen built with Flutter. This project demonstrates beautiful UI design, state management using `setState`, dynamic theme switching, and smooth layouts.

---

## Submission Details

* **Submitted by:** Md. Tahmid Rahman
* **ID:** 232-134-039
* **Batch:** SWE 5th
* **Course:** Mobile Application Development (MDP)

---

## Features

- **Dynamic Theme Toggle**: Instantly switch between Light Mode and Dark Mode. The app adapts the text, backgrounds, buttons, and divider colors dynamically.
- **Follow/Following Interaction**: Tapping the "Follow" button changes its state to "Following", updates the button style, and increments the followers count in real-time.
- **Interactive SnackBars**: Custom floating toast notifications appear for user actions (switching theme, clicking follow, sending messages, or initiating calls).
- **Statistics Dashboard**: Visual indicators showing the number of projects, followers count (dynamic), and years of experience.
- **Personal Details Card**: Structured information cards displaying email, student ID, department, batch, location, and institution using clean icons.
- **Cover Banner & Avatar Overlay**: An elegant overlapping profile picture layout created using standard Flutter `Stack` and `Positioned` widgets.

---

## Screenshots

Below is a grid demonstrating the application under different themes and states:

<table>
  <tr>
    <td align="center"><b>Full UI (Light Mode)</b></td>
    <td align="center"><b>Full UI (Dark Mode)</b></td>
  </tr>
  <tr>
    <td><img src="screenshots/full_ui_light.jpg" width="350" alt="Full UI Light Mode"/></td>
    <td><img src="screenshots/full_ui_dark.jpg" width="350" alt="Full UI Dark Mode"/></td>
  </tr>
  <tr>
    <td align="center"><b>Theme Switch (Toast Notification)</b></td>
    <td align="center"><b>Follow State (Toast Notification)</b></td>
  </tr>
  <tr>
    <td><img src="screenshots/theme_toggle_toast.jpg" width="350" alt="Theme Switch Notification"/></td>
    <td><img src="screenshots/follow_state_toast.jpg" width="350" alt="Follow State Notification"/></td>
  </tr>
</table>

---

## Core Widgets Used & Their Purpose

Here is the breakdown of the essential Flutter widgets used to build this profile screen and their specific roles:

> ### Structural & Layout Widgets
> * **`Scaffold`**: Serves as the structural framework providing the app bar and body canvas.
> * **`SingleChildScrollView`**: Wraps the body to enable scrolling, ensuring that no layout overflows occur on smaller mobile screens.
> * **`Column` & `Row`**: Arrange content vertically (header ➔ buttons ➔ stats ➔ details) and horizontally (stats segments, button bar) respectively.
> * **`Expanded`**: Flexibly distributes space for side-by-side buttons and statistics columns inside the `Row`.

> ### Visual & Decoration Widgets
> * **`Stack` & `Positioned`**: Key to creating the overlapping cover-photo and avatar layout. The profile picture is positioned relative to the bottom edge of the banner with a negative offset (`bottom: -50`).
> * **`CircleAvatar` & `ClipOval` / `ClipRRect`**: Style and clip standard rectangular assets (`profile.jpg` and `cover.png`) into rounded designs.
> * **`Container`**: Handled background colors, custom margin/padding, border lines, and rounded shapes (`BorderRadius`) for all UI cards.

> ### Interactivity & State Widgets
> * **`IconButton` & `InkWell`**: Capture touch/tap gestures. `InkWell` adds dynamic Material touch ripples to custom buttons, while the `IconButton` triggers theme switching.
> * **`StatefulWidget`**: Enables dynamic state modification. Invoking `setState()` updates:
>   * `isDarkMode` (changing application color schemes in real-time).
>   * `isFollowing` (toggling button state between Follow and Following, and altering follower count).
> * **`ScaffoldMessenger` & `SnackBar`**: Show floating notification toasts from the bottom of the screen to confirm UI state transitions.
