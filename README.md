# Brain Training: RPS 🧠

An algorithmic logic game built with SwiftUI that flips the traditional Rock-Paper-Scissors mechanics. The application challenges cognitive speed by prompting users to intentionally win or lose against the system's move under a strict turn limit.

## 📌 Executive Summary
This challenge project demonstrates advanced state manipulation and logical architecture in SwiftUI. Instead of relying on complex conditional trees, the app utilizes parallel array indexing for instant decision validation. Furthermore, it showcases custom reusable UI architectures through native Swift extensions and ViewModifiers.

## 🛠 Technical Architecture & Core Competencies

*   **Custom ViewModifiers:** Engineered a reusable `StringStyle` ViewModifier and encapsulated it within a `View` extension (`.stringStyle(color:)`). This adheres strictly to the DRY principle, keeping the declarative UI hierarchy exceptionally clean.
*   **O(1) Logical Resolution:** Bypassed nested `if-else` logic gates by architecting parallel arrays (`options`, `winningMoves`, `losingMoves`). The system evaluates the correctness of a user's choice in constant time by directly mapping the system's random index to the corresponding winning or losing array index.
*   **Dynamic State Toggling:** Leveraged `Bool.random()` alongside `Int.random(in:)` to dynamically shift the victory conditions ("WIN" vs "WASTED") per round, forcing real-time UI redraws and strict state synchronization.
*   **Modern Visual Hierarchy:** Utilized `.ultraThinMaterial` backgrounds, native symbol scaling, and `.indigo.gradient` layers to create a modern, immersive, and tactile user interface.

## 👨‍💻 Developer Insight
The primary architectural goal for this project was to avoid conditional spaghetti code (deeply nested `switch` or `if-else` blocks) typically associated with Rock-Paper-Scissors logic. By mapping the winning and losing conditions into strictly ordered parallel arrays, the validation function (`checkMove`) was reduced to a simple, highly scalable index comparison. Additionally, writing a custom `ViewModifier` early in my SwiftUI journey solidified my understanding of how Apple's declarative UI framework handles view extensions and reusable component design.
