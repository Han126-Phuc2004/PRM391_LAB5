# Flutter Lab 5 - StatelessWidget & StatefulWidget

This project contains a series of Flutter lab exercises designed to practice building UIs with `StatelessWidget` and managing state with `StatefulWidget`.

## Project Structure

The project is organized into several files, each corresponding to a specific lab requirement:

### 1. StatelessWidget Labs

*   **[bai1.dart](lib/bai1.dart) - Personal Profile Card**
    *   **Objective:** Learn basic widget structure and layout design.
    *   **Features:** Profile picture (CircleAvatar), Full name, Major, Short bio, and a Contact button.
    *   **Concepts:** Container, Column, Row, CircleAvatar, Text, Icon.

*   **[bai2.dart](lib/bai2.dart) - Business Card App**
    *   **Objective:** Practice building a clean static UI.
    *   **Features:** Company logo, Employee name, Position, Phone number, and Email address.
    *   **Concepts:** Layout widgets, Styling text, Icons, Padding and margin.

*   **[bai3.dart](lib/bai3.dart) - Simple Product Display Screen**
    *   **Objective:** Create reusable UI components.
    *   **Features:** Product image, Product name, Price, Description, and a “Buy Now” button.
    *   **Concepts:** Reusable widgets, Card, Image, UI styling.

### 2. StatefulWidget Labs

*   **[bai4.dart](lib/bai4.dart) - Enhanced Counter App**
    *   **Objective:** Understand `StatefulWidget` and `setState()`.
    *   **Features:** +, -, and Reset buttons. The counter text turns red when the value is greater than 10.
    *   **Concepts:** StatefulWidget, setState, Conditional UI rendering.

*   **[bai5.dart](lib/bai5.dart) - Background Color Changer**
    *   **Objective:** Practice simple state management.
    *   **Features:** Buttons to change background to Red, Green, or Blue. Includes a "Random Color" feature.
    *   **Concepts:** State management, random generation.

*   **[bai6.dart](lib/bai6.dart) - Student Information Form**
    *   **Objective:** Work with `TextField` and state updates.
    *   **Features:** Input fields for Name, ID, and Class. Displays the entered information below the form upon clicking "Show Information".
    *   **Concepts:** TextEditingController, Column, Dynamic UI update.

*   **[bai7.dart](lib/bai7.dart) - Coffee Shop Ordering App**
    *   **Objective:** Handle multiple UI states and real-time calculations.
    *   **Features:** Menu with items (Coffee, Milk Tea, Cake). Increase/decrease quantity and see the total price update in real time.
    *   **Concepts:** Stateful UI, Real-time calculation, Widget composition.

## Getting Started

To run any of the lab exercises, use the following command in your terminal, replacing `X` with the exercise number:

```bash
flutter run lib/baiX.dart
```

For example, to run the Coffee Shop app:
```bash
flutter run lib/bai7.dart
```

## Technologies Used
*   Flutter SDK
*   Dart Programming Language
*   DiceBear API (for avatars/icons)
