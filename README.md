<!-- HEADER SECTION -->
<div align="center">
  <h1>🎮 PICO-8 Ecosystem Applications</h1>
  <p>In this repository, I will be posting the applications I develop specifically for this platform. To ensure these applications work, it is recommended that you have the <code>picante8_libretro.so</code> core installed within your TreeFrogUI system.</p>
</div>

<!-- SYSTEM NOTICE (Using blockquote simulation) -->
<blockquote>
  <strong>⚠️ Supported Systems:</strong> This core is actively supported on platforms running emulation frontends and custom frontend such as <strong>SwitchFrogUi</strong> (R36SX and clones), <strong>H.OS</strong>, and compatible PicoArch handheld environments utilizing TreeFrogUI.
</blockquote>

<br>
<hr>
<br>

<!-- FEATURED APPLICATIONS TITLE -->
<h2>🚀 Featured Applications</h2>

<!-- APP CARD START -->
<div>
  <!-- APP HEADER -->
  <h3>🧮 Calculator Xtree <kbd>V0.11</kbd></h3>
  
  <!-- APP DESCRIPTION -->
  <p>
    <strong>Calculator Xtree</strong> is a hybrid utility engineered for PICO-8. This initial release features core support for standard basic mathematical functions, seamlessly combined with an advanced scientific mode that can be toggled on demand. It features a fully dynamic rendering engine capable of redrawing the custom user interface instantly to support multiple high-fidelity color presets.
  </p>

  <!-- IMAGE GALLERY WITH VISIBLE SUBTITLES -->
  <h4>📸 Screenshots</h4>
<table width="100%">
  <tr>
    <td align="center" width="33.3%">
      <img src="assets/screenshot1.jpg" alt="Calculator Xtree Standard Mode" width="100%">
      <br><sub><b>Standard Mode</b></sub>
    </td>
    <td align="center" width="33.3%">
      <img src="assets/screenshot2.jpg" alt="Calculator Xtree Scientific Mode" width="100%">
      <br><sub><b>Scientific Mode</b></sub>
    </td>
    <td align="center" width="33.3%">
      <img src="assets/screenshot3.jpg" alt="Calculator Xtree Cyberpunk Themes" width="100%">
      <br><sub><b>Cyberpunk Themes</b></sub>
    </td>
  </tr>
  <tr>
    <td width="33.3%"></td>
    <td align="center" width="33.3%">
      <img src="assets/screenshot4.jpg" alt="Calculator Xtree Calculation History" width="100%">
      <br><sub><b>Calculation History</b></sub>
    </td>
    <td width="33.3%"></td>
  </tr>
</table>

  <!-- SHORTCUTS SECTION -->
  <h4>⌨️ Additional Functions & Key Shortcuts</h4>
  <ul>
    <li><strong>B + Up Arrow:</strong> Switch between Standard Mode and Advanced Scientific Mode. The on-screen indicator will change automatically. (<code>MODE: STANDARD / MODE: SCIENTIFIC</code>).</li>
    <li><strong>B + Right Arrow:</strong> Switch instantly between 5 high-fidelity Cyberpunk color themes, redrawing the entire interface in a flash.</li>
    <li><strong>B + Left Arrow:</strong> Enable or disable the cinematic "About" screen, which triggers an automatic scroll displaying development details, features, and the app version.</li>
    <li><strong>B + Down Arrow:</strong> To clear the history, use the B button + the up arrow; navigate through the history using the up and down arrows; confirm the loading of a history entry with the A button; and exit the history using the right arrow.</li>
    <li><strong>A + Right Arrow:</strong> Perform a Quick Clear All. This clears the main display (0), erases the operation history from the sub-display, and resets internal variables to safely start a calculation from scratch.</li>
  </ul>

<!-- APP CARD START: ADD NOTES XTREE -->
<div>
  <!-- APP HEADER -->
  <h3>📝 Add Notes Xtree <kbd>V0.15</kbd></h3>
  
  <!-- APP DESCRIPTION -->
  <p>
    <strong>Add Notes Xtree</strong> is a versatile note-taking utility engineered for PICO-8. This stable initial release allows you to save and manage quick notes directly on your retro handheld console running the <code>picante8_libretro.so</code> core. It features custom save-state retention, a built-in multilingual system, and an adaptive user interface tailored for retro environments.
  </p>

  <!-- IMAGE GALLERY WITH VISIBLE SUBTITLES -->
  <h4>📸 Screenshots</h4>
  <table width="100%">
    <tr>
      <td align="center" width="33.3%">
        <img src="assets/screenshot5.jpg" alt="Language Selection Screen" width="100%">
        <br><sub><b>Language Selection</b></sub>
      </td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot6.jpg" alt="Main Note Interface" width="100%">
        <br><sub><b>Main Interface</b></sub>
      </td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot7.jpg" alt="Virtual Keyboard Layout" width="100%">
        <br><sub><b>Virtual Keyboard</b></sub>
      </td>
    </tr>
    <tr>
      <td width="33.3%"></td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot8.jpg" alt="Custom Selected Theme" width="100%">
        <br><sub><b>Selected Theme</b></sub>
      </td>
      <td width="33.3%"></td>
    </tr>
  </table>

  <!-- KEY FEATURES SECTION -->
  <h4>🌟 Core Features</h4>
  <ul>
    <li><strong>Note Management:</strong> Save up to 10 active notes simultaneously. Each note supports a maximum length of 120 characters due to system storage limitations (expandable in future updates).</li>
    <li><strong>Native Multi-Language Support:</strong> The first PICO-8 utility to support multiple languages natively. Select your preferred language during the initial setup.</li>
    <li><strong>Persistent Configuration:</strong> Language choices, interface settings, and your personal notes are saved automatically to memory and reloaded instantly upon booting the app.</li>
    <li><strong>Interactive Mascot:</strong> The companion little frog reacts dynamically to your actions, expressing a variety of unique visual emotions as you use the application.</li>
    <li><strong>RTC Clock Support:</strong> Seamless integration with the hardware Real-Time Clock (RTC) or software-simulated clock of your handheld console, displaying the time directly on the screen.</li>
    <li><strong>Full Virtual Keyboard:</strong> Features an optimized, comprehensive digital keyboard containing letters, numbers, and special symbols, complete with custom spacing, trim, and deletion controls.</li>
    <li><strong>Adaptive Themes:</strong> Instant customization with predefined color presets that redraw the entire interface automatically while supporting continuous auto-saving.</li>
  </ul>

  <!-- SHORTCUTS SECTION -->
  <h4>⌨️ Additional Functions & Key Shortcuts</h4>
  <ul>
    <li><strong>A Button:</strong> Open the text input, create new notes, and confirm selections inside the virtual keyboard.</li>
    <li><strong>B + Down Arrow:</strong> Instantly wipe and delete the currently selected note from your storage vault. There is no usage limit on clearing records! :)</li>
    <li><strong>B + Left Arrow:</strong> Triggers the cinematic "About" screen to display development details, technical credits, and AI collaboration insights.</li>
    <li><strong>B + Right Arrow:</strong> Quickly cycles through the preset aesthetic color themes, saving your preference automatically on the fly.</li>
  </ul>
</div>
<!-- APP CARD END: ADD NOTES XTREE -->

  <!-- APP CARD START: COUNTER GAMES XTREE -->
<div>
  <!-- APP HEADER -->
  <h3>🏆 Counter Games Xtree <kbd>V0.20</kbd></h3>
  
  <!-- APP DESCRIPTION -->
  <p>
    <strong>Counter Games Xtree</strong> is a comprehensive gaming achievement and progress tracking utility engineered for PICO-8. Built to maximize the utility of retro clone handheld consoles, this system allows you to keep detailed logs and custom counters of your milestones across multiple games. Featuring an upgraded virtual keyboard, 18 native languages, and deep visual customization, it stands as the most complete AI-assisted utility in the collection.
  </p>

  <!-- IMAGE GALLERY WITH VISIBLE SUBTITLES -->
  <h4>📸 Screenshots</h4>
  <table width="100%">
    <tr>
      <td align="center" width="33.3%">
        <img src="assets/screenshot9.jpg" alt="Initial Setup Screen" width="100%">
        <br><sub><b>Initial Setup</b></sub>
      </td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot10.jpg" alt="Main Menu Interface" width="100%">
        <br><sub><b>Main Menu</b></sub>
      </td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot11.jpg" alt="Configuration System" width="100%">
        <br><sub><b>Configuration System</b></sub>
      </td>
    </tr>
    <tr>
      <td width="33.3%"></td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot12.jpg" alt="Demo Game Counter" width="100%">
        <br><sub><b>Demo Game</b></sub>
      </td>
      <td width="33.3%"></td>
    </tr>
  </table>

  <!-- KEY FEATURES SECTION -->
  <h4>🌟 Core Features</h4>
  <ul>
    <li><strong>18-Language Native Support:</strong> Expanded multilingual engine supporting 18 distinct languages out of the box, with instant language switching from the options menu.</li>
    <li><strong>Custom User Profile:</strong> Personalize your experience by entering your player username using a modernized, high-responsiveness virtual keyboard built for PICO-8.</li>
    <li><strong>Game & Objective Tracking:</strong> Create entries for specific games and organize custom achievement categories inside each title, with the flexibility to add more objectives anytime.</li>
    <li><strong>Interactive LED Confirmation System:</strong> Visual LED indicators light up when you complete an objective and confirm it with the action button (fully remappable to your preference).</li>
    <li><strong>Dynamic UI Layouts & Auto-Themes:</strong> Choose between at least 4 distinct interface designs, switch color presets, or activate <strong>Auto-Theme</strong> to automatically adapt the color scheme to the selected game.</li>
    <li><strong>Mini shop:</strong> You can now purchase add-ons for your frog pet, along with various other extras.</li> 
    <li><strong>Comprehensive Options Menu:</strong> Includes <strong>Zoom-UI</strong> for scaling the graphical interface, periodic motivational messages, frog mascot mood selector, button visualizer and remapping, and a full data wipe option.</li>
  </ul>

  <!-- SHORTCUTS SECTION -->
  <h4>⌨️ Controls & Key Shortcuts</h4>
  <ul>
    <li><strong>A Button:</strong> Primary action button in the main menu (add new game) and adds <code>+1</code> to the selected counter inside a game.</li>
    <li><strong>B Button:</strong> Subtracts <code>-1</code> from the currently selected objective counter.</li>
    <li><strong>Right Arrow:</strong> Quickly enters the currently selected or newly created game from the main menu.</li>
    <li><strong>Up / Down Arrows:</strong> Navigate smoothly through games, menu options, and objective indicators.</li>
    <li><strong>B + Left Arrow:</strong> Opens the cinematic "About" screen from the main menu.</li>
  </ul>
</div>
<!-- APP CARD END: COUNTER GAMES XTREE -->

<!-- APP CARD START: MYFRIENDSUFT IA XTREE -->
<div>
  <!-- APP HEADER -->
  <h3>🤖 MyFriendSuft IA Xtree <kbd>V0.05</kbd></h3>
  
  <!-- APP DESCRIPTION -->
  <p>
    <strong>MyFriendSuft IA Xtree</strong> is an unprecedented intelligent conversational companion engineered for PICO-8 (Cartridge v42 / Lua) and specifically optimized for the <code>picante8_libretro.so</code> core within <strong>TreeFrogUI</strong> (compatible with Hichip/MIPS retro handheld consoles such as R36SX, R36HD, SF3000, SF3500, GB350, and similar devices). Developed by <strong>MartStartIV</strong> in collaboration with AI, this application gives users a close virtual friend with an autonomous identity and independent thought for moments of solitude, reflection, or emotional support. Rather than relying on static scripted replies, the AI evolves alongside the user remembering key life moments, respecting personal boundaries, and adapting its personality, personal aspirations, and emotional bond as mutual trust grows over time.
  </p>

  <!-- IMAGE GALLERY WITH VISIBLE SUBTITLES -->
  <h4>📸 Screenshots</h4>
  <table width="100%">
    <tr>
      <td align="center" width="33.3%">
        <img src="assets/screenshot13.jpg" alt="Language Selector Screen" width="100%">
        <br><sub><b>Language Selector</b></sub>
      </td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot14.jpg" alt="Username Setup Screen" width="100%">
        <br><sub><b>Username Setup</b></sub>
      </td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot15.jpg" alt="AI Personality Selection" width="100%">
        <br><sub><b>AI Personality</b></sub>
      </td>
    </tr>
    <tr>
      <td width="33.3%"></td>
      <td align="center" width="33.3%">
        <img src="assets/screenshot16.jpg" alt="AI Friend Chat Interface" width="100%">
        <br><sub><b>AI Friend Chat</b></sub>
      </td>
      <td width="33.3%"></td>
    </tr>
  </table>

  <!-- KEY FEATURES SECTION -->
  <h4>🌟 Core Features</h4>
  <ul>
    <li><strong>Conversational Engine with Independent Thought (6 Languages):</strong> Native startup support for <strong>Spanish, English, Portuguese, French, German, and Italian</strong>. Analyzes full sentences (compound phrases, keywords, and open-ended questions), maintains active dialogue context, and synthesizes original reflections tailored to your bond level.</li>
    <li><strong>Emotional Intelligence &amp; Fuzzy Matching:</strong> Recognizes over 13 emotional states and life topics (sadness, loneliness, anger/frustration, fear/doubt, fatigue, joy, family, career, dreams, hobbies, and boredom). Includes repeated-letter normalization and approximate string matching to seamlessly understand fast D-pad typing typos.</li>
    <li><strong>Hybrid Data Compression System (64-Block <code>cartdata</code>):</strong> Maximizes the 256-byte persistent storage limit in <code>picante8_libretro.so</code> under the universal ID <code>myfriendsuft_ia_xtree</code> (ensuring forward compatibility with future updates). Combines 32-bit fixed-point (16.16) bit-packing and Base-36 encoding to store settings, session stats, trust level (<code>0–1023</code>), and up to 30 episodic memories ranked by emotional relevance and recency.</li>
    <li><strong>Autonomous Identity &amp; Animated Humanoid Character:</strong> On first launch, choose between a male or female AI friend who generates their own name using an RTC seed. Rendered vectorially on screen with expressive facial features, eye blinking, lip-syncing while typing, and dynamic body animations (walking at variable speeds based on mood, sitting to rest, or thinking).</li>
    <li><strong>Adaptive Material Design 3 / 4 Interface:</strong> Crisp 128×128 pixel layout featuring a slim border frame, 8 adaptive color palettes, distinct chat bubbles, letter-by-letter typewriter text animation, and a <strong>Zoom-UI</strong> toggle for enhanced handheld readability.</li>
    <li><strong>Advanced 6-Button Virtual Keyboard:</strong> Built exclusively around the physical inputs supported by <code>picante8_libretro.so</code> (A, B, and D-Pad) with strict edge-triggered debouncing to prevent accidental double inputs. Features 3 input layers (Letters, Numbers/Symbols, and Emoticons), a movable mid-text cursor for easy editing, a 140-character message limit, and a configurable quick-action shortcut.</li>
    <li><strong>RTC Clock, Session Timer &amp; Protected System Menu:</strong> Safely reads the MIPS hardware real-time clock (<code>stat(90)–stat(95)</code>) to deliver time-appropriate greetings and track real session duration. Includes a protected hidden options menu, a <strong>Safe Pause</strong> mode to prevent save corruption when exiting the emulator, a sliding "About" screen, and built-in groundwork for a future Plus version (1MB storage + <code>.txt</code> dedication export).</li>
  </ul>

  <!-- SHORTCUTS SECTION -->
  <h4>⌨️ Controls &amp; Key Shortcuts</h4>
  <ul>
    <li><strong>D-Pad (Up / Down / Left / Right):</strong> Navigate the 3-layer virtual keyboard, move the internal text cursor within your message, and menu options.</li>
    <li><strong>A Button:</strong> Confirm selections, insert characters on the virtual keyboard, and send your message to your AI companion.</li>
    <li><strong>B Button:</strong> Delete characters or cancel/return in submenus.</li>
    <li><strong>Hold B + Down (x2):</strong> Opens the protected hidden Options Menu (prevents accidental exits during gameplay).</li>
    <li><strong>Hold B + Left Arrow:</strong> Launches the sliding "About" credits screen.</li>
  </ul>
</div>
<!-- APP CARD END: MYFRIENDSUFT IA XTREE -->
  <br>
  

  <!-- CHANGELOG DROPDOWN (Native HTML Accordion) -->
  <details>
    <summary><strong>📋 Click to view Version History & Changelog</strong></summary>
    <br>
    <h4>Version 0.50 (Counter Games Xtree V0.20) - current version</h4>
    <ul>
      <li>An issue has been fixed where the current coin indicator would display incorrectly in game upon purchasing and activating an expansion for achievement category slots; it should now appear correctly.</li>
    </ul>
    <h4>Version 0.49 (Counter Games Xtree V0.19)</h4>
    <ul>
      <li>The issue with the playtime counter has been resolved; it now aligns with the passage of time as tracked by the RTC, whereas previously it advanced more slowly.</li>
    </ul>
    <h4>Version 0.48 (MyFriendSuft IA Xtree V0.05)</h4>
    <ul>
      <li>Block relocation has been improved, ensuring they are used as intended.</li>
      <li>The base dictionary has been enhanced, allowing the AI ​​to generate more varied responses.</li>
      <li>Several improvements have been applied to the `picante8_libretro.so` core for use with this app.</li>
      <li>The AI ​​processing system has been gradually improved.</li>
      <li>Various bugs have been fixed.</li>
      <li>The latest enhancements have been integrated and adapted for other supported languages.</li>
      <li>Handling of specific question scenarios has been partially improved.</li>
    </ul>
    <h4>Version 0.47 (MyFriendSuft IA Xtree V0.04)</h4>
    <ul>
      <li>The AI's reasoning capabilities have been gradually improved, specifically regarding its built in dictionaries and analytical processing when the "extra plus" storage feature (1 MB `csdata`) is enabled.</li>
      <li>A "grammatical mode" has been added to make conversations between the AI ​​companion and the human user feel more natural aiming for the most "realistic" experience possible within the clear limitations of PICO-8 (where the restricted token count presents a particular challenge).</li>
      <li>Issues causing the AI ​​to occasionally get stuck in a loop of repetitive responses have been addressed (though this may still happen briefly; it might be more noticeable when using the `picante8_libretro.so` core compared to the PICO-8 port developed by Jose Silva).</li>
      <li>A "reflection" feature has been introduced: during pauses in the conversation, the AI ​​will reflect on the exchange, allowing it to formulate better questions and responses over time.</li>
      <li>Various minor remaining issues have been resolved. :).</li>
      <li>The system for AI generated dedications has been improved, resulting in more unique phrasing and content.</li>
    </ul>
    <h4>Version 0.46 (MyFriendSuft IA Xtree V0.03)</h4>
    <ul>
      <li>The AI's reasoning process has been improved, demonstrating greater than usual curiosity (in 1MB `csdata` mode).</li>
      <li>Fixed an issue with exporting `.txt` files.</li>
      <li>The AI ​​companion is now more intelligent, thanks to new enhancements designed for 1MB `csdata` (which may also benefit the 64 block `csdata` storage used by `picante8_libretro.so`).</li>
      <li>Addressed issues where the AI ​​would recall data that fell outside the parameters defined or provided by the user.</li>
      <li>Improved the memory collision system, resolving several persistent issues.</li>
    </ul>
    <h4>Version 0.45 (MyFriendSuft IA Xtree V0.02)</h4>
    <ul>
      <li>Fixed a critical issue where initial configurations would only partially load, as well as a problem affecting the AI ​​chat companion.</li>
      <li>Initial configuration now includes detection of large `csdata` files, with an option to export them as `.txt` files for activation useful when using the app with configurations that lack this extension.</li>
      <li>Data migration support added for future improvement updates.</li>
      <li>Implemented "Extra Plus" memory functionality along with a data anti collision system, preventing accidental data deletion or data conflicts.</li>
      <li>Built in learning capability via 1MB `csdata` files (compatible exclusively with the PICO-8 port app developed by Jose Silva).</li>
      <li>Anti collision logic now separates even and odd entries, incorporating a "selective amnesia" feature.</li>
      <li>Automatic `.txt` export, featuring spontaneous, personalized messages based on your conversations with the AI.</li>
      <li>Enhanced, adaptive persistence engine for cross-app compatibility (with certain limitations when using `picante8_libretro.so`).</li>
      <li>Various other fixes applied :)</li>
    </ul>
    <h4>Version 0.44 (MyFriendSuft IA Xtree V0.01)</h4>
    <ul>
      <li>Initial version.</li>
      <li>You can now have an AI companion on your handheld console (compatible with the `picante8_libretro.so` core). It uses a hybrid data compression system to make the most of the limited 64 blocks of `csdata`.</li>
      <li>Access to hidden options is protected: hold B and press the "down" button twice. Access the "About" screen by holding B and pressing "left."</li>
      <li>Integrated with an RTC (Real-Time Clock) and a session system, allowing your AI companion to get to know you gradually and interact with you more effectively. (As this is the first version, there may be bugs or limitations specifically regarding `csdata` storage. When the blocks fill up completely, the AI ​​may experience a form of "amnesia," as it will begin to discard the least relevant information.)</li>
      <li>The avatar will display different emotions based on the topics discussed during your conversations.</li>
      <li>Features a coherence engine and reasoning capabilities that evolve as you interact with the AI ​​more frequently. Please note that its accuracy may not always be entirely convincing; however, future updates potentially leveraging the PICO-8 port by Jose Silva (which supports a 1MB `csdata` file) are expected to bring significant improvements! :)</li>
      <li>Includes input safeguards for rapid button presses across the six main buttons to ensure greater stability.</li>
      <li>Various settings are available; please note that the language cannot be changed once selected, so choose carefully though you are free to change the theme color.</li>
      <li>More improvements are planned for the next update! :)</li>
    </ul>
    <h4>Version 0.43 (Counter Games Xtree V0.18)</h4>
    <ul>
      <li>Added functionality to remember the last game you used to track your achievements (compatible with both PICO-8 apps).</li>
      <li>Fixed a few minor issues :)</li>
    </ul>
    <h4>Version 0.42 (Counter Games Xtree V0.17)</h4>
    <ul>
      <li>I have finally added dual compatibility for this application with the new PICO-8 port developed by Jose Silva, which enables several exclusive enhancements thanks to the capabilities it offers.</li>
      <li>A new feature is now available in the mini-store that provides a significant increase in storage capacity by utilizing a larger pool of available data blocks. The store includes a check to verify the availability of blocks beyond the standard 64; if sufficient blocks are not available, the feature cannot be purchased, as the core does not support additional `csdata` storage by default. (Note: The "X8 extended memory" option must be enabled in the settings for this to function correctly.)</li>
      <li>Once the "Extra Plus" storage feature is activated, you gain several new capabilities: you can add games not natively included in the app, create custom achievement categories for your games, and increase the total number of stored games from 8 to 300. Furthermore, you can define 40 to 50 achievement categories per game, with no limit on the counter (which was previously capped at 255 in the standard "Plus X8" storage mode supported by the `picante8_libretro.so` core).</li>
      <li>Another new feature which also requires the "Extra Plus" storage to be enabled allows for the export of `.txt` files. Currently supported only by Jose Silva’s PICO-8 port, this feature generates an auto-updating file containing a record of everything in your main menu, including your games and their associated achievements.</li>
      <li>All these features have a cost in the previously mentioned "coins." I recommend using Jose Silva’s PICO-8 app port to accumulate coins, which you can then use to unlock these features :)</li>
      <li>An anti collision system for data blocks has been implemented. Since the `csdata` file now has a larger capacity, there is a risk of data collisions for example, if block 88 contains a custom-added game while block 87 is already occupied by the category data for a different game. The system prevents such conflicts, ensuring that data is not overwritten or lost due to collisions.</li>
      <li>Other minor issues have been resolved.</li>
      <li>Important note: The `csdata` files for the two versions are completely incompatible, meaning your progress is separate for each. However, you can simply take a screenshot to keep track of your progress and manually replicate it in the other PICO-8 app.</li>
    </ul>
    <h4>Version 0.41 (Counter Games Xtree V0.16)</h4>
    <ul>
      <li>Fixed a bug in the Material Design Pro theme that prevented games from appearing in the interface when more than 3 games were added.</li>
      <li>Added a progress/tracking bar to the theme.</li>
      <li>Fixed a critical issue where searching for a game would return the wrong title for example, searching for *Resident Evil 3* would bring up *Resident Evil 2*. Special thanks to Jose Silva for discovering this critical bug! :)</li>
    </ul>
    <h4>Version 0.40 (Add Notes Xtree V0.15)</h4>
    <ul>
      <li>The system for exporting notes as .txt files has been improved, resulting in a tidier layout compared to the previous format.</li>
      <li>For now, the application developed by Jose Silva (available in my repository) is required to take advantage of this improvement :)</li>
      <li>Certain details regarding the loading of note data have been refined.</li>
    </ul>
    <h4>Version 0.39 (Add Notes Xtree V0.14)</h4>
    <ul>
      <li>Support has been initiated for the new PICO-8 app port currently being developed by Jose Silva. We are in communication to potentially make this the recommended app for the PICO-8 projects I am developing for the `picante8_libretro.so` core. Naturally, compatibility with the existing core will be maintained, resulting in a dual compatibility setup that’s the plan! :)</li>
      <li>A new experimental feature has been added, allowing you to unlock extended storage. For now, this leverages the 1MB of storage provided by Jose Silva’s app for all `csdata` files. It remains compatible with any notes you saved in the previous version (0.13) and includes an intelligent block allocation system that kicks in once the default 64-block limit is exceeded.</li>
      <li>The experimental feature has been redesigned to align with the various improvements made elsewhere.</li>
      <li>To use it, run the built in test to check whether this option can be enabled on your system.</li>
      <li>Several minor issues have been resolved.</li>
    </ul>
    <h4>Version 0.38 (Add Notes Xtree V0.13)</h4>
    <ul>
      <li>The extended save system has been further improved and now includes numerical compression, thanks to the integration of a mini dictionary.</li>
      <li>You can now store more than two full notes, provided that the content you write doesn't vary too significantly.</li>
      <li>Please note that some existing entries containing specific letters or numbers may change as a result of these enhancements to the extended storage feature. :)</li>
    </ul>
    <h4>Version 0.37 (Add Notes Xtree V0.12)</h4>
    <ul>
      <li>The additional save system has been upgraded to a better, hybrid-approach version, ensuring that text can be saved within each note.</li>
      <li>The built in mini dictionary has been improved.</li>
      <li>For proper functionality, you must "semi-format" the storage memory: switch from "Plus" storage to "Normal" storage, and then back from "Normal" to "Plus." This ensures that subsequent data is saved correctly, even though any existing data will be erased.</li>
      <li>A few minor fixes :)</li>
    </ul>
    <h4>Version 0.36 (Add Notes Xtree V0.11)</h4>
    <ul>
      <li>An issue with extra clicks on the virtual keyboard has been fixed.</li>
    </ul>
    <h4>Version 0.35 (Add Notes Xtree V0.10)</h4>
    <ul>
      <li>You can now pin the note you’ve created without any issues.</li>
      <li>Some minor issues have been resolved.</li>
      <li>The user interface has been improved for a better experience :)</li>
    </ul>
    <h4>Version 0.34 (Add Notes Xtree V0.09)</h4>
    <ul>
      <li>Building on the existing design, the graphical interface has undergone a further, more refined redesign, resulting in a more modern look.</li>
      <li>Motion effects have now been incorporated when navigating between interfaces and options.</li>
      <li>The keyboard has been redesigned to reflect new improvements.</li>
      <li>Some minor fixes.</li>
    </ul>
    <h4>Version 0.33 (Add Notes Xtree V0.08)</h4>
    <ul>
      <li>Improvement of the system's current interface design, aligned with Material Design principles</li>
      <li>Improvement of the app's virtual keyboard</li>
      <li>Several identified issues have been resolved.</li>
    </ul>
    <h4>Version 0.32 (Counter Games Xtree V0.15)</h4>
    <ul>
      <li>A new feature has been added, along with an exclusive new "Material Design Pro" theme available in the mini-store.</li>
      <li>A new feature that tracks the time spent during your gaming sessions; this must be purchased in the mini-store to be activated.</li>
      <li>A new "Material Design Pro" theme for the app, which also needs to be acquired from the mini store :)</li>
      <li>As it is a "Material Design Pro" theme, it will change almost the entire design of the interface, more so than any other theme :)</li>
    </ul>
    <h4>Version 0.31 (Counter Games Xtree V0.14)</h4>
    <ul>
      <li>The shop has been redesigned using Material Design, adapted to the app’s color scheme and overall aesthetic.</li>
      <li>More items have been added to the mini shop.</li>
      <li>You can now preview items before purchasing them especially when buying things for your pet frog so you can see exactly how they will look once equipped.</li>
      <li>Various minor issues have been fixed.</li>
    </ul>
    <h4>Version 0.30 (Counter Games Xtree V0.13)</h4>
    <ul>
      <li>A new compression technique has been implemented; it dynamically adjusts based on the total counter value, allowing you to exceed previously established limits.</li>
      <li>A new approach enables a greater number of categories in "extended storage" mode, utilizing more aggressive data compression and more precise storage calculation formulas.</li>
      <li>An automated space reclamation system has been added, which triggers when these values ​​decrease.</li>
      <li>Several issues identified during the app's improvement process have been resolved. :)</li>
      <li>Please note: If you are using version 0.12 with "extended storage" enabled, your existing data might not be recognized. We recommend taking screenshots of your results so you can restore them later.</li>
    </ul>
    <h4>Version 0.29 (Counter Games Xtree V0.12 and Add Notes Xtree V0.07)</h4>
    <ul>
      <li>Counter Games Xtree V0.12: Additional safeguards have been added to ensure that your stored data remains safe and accessible :)</li>
      <li>Some of these newly added features have been stabilized.</li>
      <li>Add Notes Xtree Multilingual V0.07: A critical issue with data saving in the "Storage Plus" function has been resolved.</li>
      <li>A new feature has been added (an experimental section for functions operating at the very limits of what is permitted, designed to push PICO-8 further).</li>
      <li>Several issues encountered during the process have been fixed :)</li>
    </ul>
    <h4>Version 0.28 (Counter Games Xtree V0.11)</h4>
    <ul>
      <li>A mini-shop has been added, allowing you to purchase accessories for the little frog, along with other extras, at the stated costs.</li>
      <li>Themes and effects have been integrated into the new shop.</li>
      <li>A critical memory overflow error related to additional storage has been fixed.</li>
      <li>Due to technical limitations regarding `csdata` file storage, the total number of categories has been capped at 96. You can have up to 4 save slots with 20 categories each (with the "extra" feature enabled), plus a 5th slot with up to 16 categories.</li>
      <li>All 4 save slots, in their standard configuration of 12 categories each, are functioning properly.</li>
      <li>Several bugs have been fixed.</li>
    </ul>
    <h4>Version 0.27 (Counter Games Xtree V0.10)</h4>
    <ul>
      <li>Improvements have been added for the kitten and turtle pets :)</li>
      <li>Some minor improvements have been applied.</li>
      <li>It is recommended not to use the memory extension feature, as it may cause instability and errors when saving data, problem that is planned to be resolved in version 0.11 :)</li>
    </ul>
    <h4>Version 0.26 (Counter Games Xtree V0.09)</h4>
    <ul>
      <li>A new option has been added to the settings menu, allowing for an increase in storage capacity through data compression techniques.</li>
      <li>You can now expand the storage capacity for up to 98 achievement categories across the added games (please note that this may increase the resource load on your device). Be aware that this process will erase any previously added games and potentially your credits.</li>
      <li>Some options have been re-translated.</li>
      <li>The capacity for game categories in the extended storage has been increased to approximately 140.</li>
      <li>A data loss protection detector has been added (still pending testing).</li>
      <li>It is recommended not to use the memory extension feature, as it may cause instability and errors when saving data.</li>
    </ul>
    <h4>Version 0.25 (Counter Games Xtree V0.08)</h4>
    <ul>
      <li>New features have been added to the app's options menu.</li>
      <li>You can now choose your preferred pet (the default pet is the little frog).</li>
      <li>A virtual currency system has been introduced, allowing you to add more categories than the app's default limit; this costs 12 coins.</li>
      <li>With an active pet, you will earn credits every 5 minutes, which you can spend on the games you add to the app.</li>
      <li>The little frog pet provides more credits than other pets, as it is the app's primary mascot.</li>
      <li>An auto save feature is included to ensure you don't lose the credits you have earned.</li>
    </ul>
    <h4>Version 0.24 (Counter Games Xtree V0.07)</h4>
    <ul>
      <li>Some errors have been fixed.</li>
      <li>Movement effects have been added to the main menu and options menu interfaces, with options that can be selected via the settings.</li>
    </ul>
    <h4>Version 0.23 (Counter Games Xtree V0.06)</h4>
    <ul>
      <li>The system for loading game categories has been improved; previously, almost all games had their achievement categories set to a default value.</li>
      <li>The game database has been expanded by an additional 300 titles, offering greater variety :)</li>
      <li>Several issues have been resolved.</li>
      <li>A bug has been fixed that caused icons to remain the same even when the game category differed.</li>
    </ul>
    <h4>Version 0.22 (Counter Games Xtree V0.05)</h4>
    <ul>
      <li>14 additional color themes have been added.</li>
      <li>More emotional states for the little frog have been added approximately 10 additional emotions.</li>
      <li>You can now disable the little frog if you prefer a clean interface without a pet.</li>
      <li>The little frog will now enter sleep mode after a certain period of inactivity (without affecting the meaning behind its various emotional states).</li>
    </ul>
    <h4>Version 0.21 (Counter Games Xtree V0.04)</h4>
    <ul>
      <li>The search system has been improved, both for adding games and for achievement categories.</li>
      <li>The search tool now adapts better to the graphical interface.</li>
      <li>While viewing a game, you can now deselect achievement categories that are not relevant to you; these will be marked with a specific indicator.</li>
      <li>These improvements have been integrated across all themes.</li>
      <li>Several bugs have been fixed.</li>
    </ul>
    <h4>Version 0.20 (Add Notes Xtree V0.06)</h4>
    <ul>
      <li>New option added under "Additional Options".</li>
      <li>You can now enable word auto completion, powered by an integrated mini dictionary; this also adds a new key to the app's virtual keyboard.</li>
      <li>The mini dictionary has been enhanced to include more words across all supported languages.</li>
      <li>Missing translations have been addressed.</li>
      <li>Various minor issues have been fixed.</li>
      <li>The data compression system has been improved, allowing for more information to be stored compared to previous versions (note: any data saved from previous versions will become invalid when using this mode).</li>
      <li>A new feature has been added under "Additional Options" that significantly increases data storage capacity through more aggressive compression. Please note that enabling this feature requires deleting existing records due to limitations in the file format used for storage; this is an optional setting and is distinct from the improvement mentioned in the previous point.</li>
    </ul>
    <h4>Version 0.19 (Counter Games Xtree V0.03)</h4>
    <ul>
      <li>UI themes with zoom applied now feature scrolling text, ensuring the full content is displayed.</li>
      <li>Three new design themes have been added, taking into account all previously implemented features.</li>
      <li>Several identified issues have been resolved.</li>
    </ul>
    <h4>Version 0.18 (Counter Games Xtree V0.02)</h4>
    <ul>
      <li>Themes 2 and 3 have been redesigned, as they previously had some display issues including when viewed during gameplay.</li>
      <li>The design of the themes has been improved overall, specifically regarding how they appear when the graphical interface's zoom mode is applied.</li>
      <li>Minor issues have been resolved.</li>
    </ul>
    <h4>Version 0.17 (Calculator Xtree V0.11)</h4>
    <ul>
      <li>Three additional mini-games have been added; the little frog will now invite you to play different games as you continue using the app, provided you haven’t cleared your history.</li>
      <li>Some issues have been resolved.</li>
    </ul>
    <h4>Version 0.16 (Add Notes Xtree V0.05)</h4>
    <ul>
      <li>A new feature is now available under additional options.</li>
      <li>You can now view and configure a hotkey to quickly switch the virtual keyboard between letter mode and numeric mode, saving you time; the default setting is also saved.</li>
      <li>Some minor bugs have been fixed.</li>
    </ul>
    <h4>Version 0.15 (Counter Games Xtree V0.01)</h4>
    <ul>
      <li>Here is a new application for PICO-8, designed for tracking progress in games. It is the most comprehensive tool I have created with the help of AI to help you keep better tabs on your in game achievements</li>
      <li>It includes support for 18 languages, which is a significant feature.</li>
      <li>You can enter a profile username using a modernized virtual keyboard built for PICO-8</li>
      <li>The main menu provides access to additional options. The interface comes with a default design, but you can choose from at least 4 different themes (in the options menu). From the main menu, you can press B + Left to view the "About" section, press A to add a new game, or press Right to access your most recently added game</li>
      <li>Within a game, you will see categories for specific objectives, and you can add more as you like.</li>
      <li>There is an LED-style indicator system: when you complete an objective, press A to confirm it (you can also change which button is used for this).</li>
      <li>The options menu offers a wide range of settings: instant language switching, UI theme selection, an "auto-theme" feature (which adapts to the specific game you are playing), UI zooming, a "motivation" feature (which provides encouraging messages from time to time), the ability to change the little frog's mood, button configuration, an "About" section, and an option to clear all saved data.</li>
    </ul>
    <h4>Version 0.14 (Add Notes Xtree V0.04)</h4>
    <ul>
      <li>An additional settings system has been added, which will allow for the inclusion of more options in this floating window in the future.</li>
      <li>New options have been added to the additional settings, including: text zooming (this applies a brief zoom to on-screen informational text though not all of it; this feature is currently limited and will be improved over time), instant language switching, a motivational feature that occasionally displays encouraging messages, and an option to clear all data saved within the app.</li>
      <li>Several minor bugs have been fixed.</li>
    </ul>
    <h4>Version 0.13 (Add Notes Xtree V0.03)</h4>
    <ul>
      <li>New option in the main menu: you can now change the language without affecting your existing settings. (Note: This should preserve your notes, provided that you make a modification to a note when changing the language; otherwise, your notes might be deleted.)</li>
      <li>You can now use L1 or R1 to toggle between letter mode and number/symbol mode, eliminating the need to switch via the virtual keyboard itself (based on current testing, this feature is not yet functional; I plan to address this soon, if possible).</li>
      <li>New visual feedback when deleting or saving a note, including a reaction from the little frog.</li>
      <li>New counter system added to the view screen for saved notes.</li>
      <li>Two new languages ​​have been added: Korean and Turkish.</li>
    </ul>
    <h4>Version 0.12 (Calculator Xtree V0.10)</h4>
    <ul>
      <li>Another minigame has just been added; the little frog will invite you to play it once you surpass 500 historical records.</li>
    </ul>
    <h4>Version 0.11 (Add Notes Xtree V0.02)</h4>
    <ul>
      <li>Fixed some visual issues with the little frog.</li>
      <li>Added two new languages ​​(Chinese and Japanese); these are implemented in a way that is fully supported by PICO-8 for now.</li>
      <li>Added more styles for the little frog itself.</li>
      <li>Resolved some identified issues.</li>
    </ul>
    <h4>Version 0.10 (Calculator Xtree V0.09)</h4>
    <ul>
      <li>A troublesome issue regarding the saving of data in the calculator's history has been resolved.</li>
      <li>Some minor bugs have been fixed.</li>
    </ul>
    <h4>Version 0.09 (Calculator Xtree V0.08)</h4>
    <ul>
      <li>Some improvements have been made.</li>
      <li>A minigame has been added: upon reaching 400 historical records, the little frog will invite you to play it’s up to you whether or not to join in.</li>
      <li>The calculator application has been further stabilized.</li>
    </ul>
    <h4>Version 0.08 (Initial Stable Release 📝 Add Notes Xtree V0.01)</h4>
    <ul>
      <li>Launched the very first stable build of Add Notes Xtree!</li>
      <li>Implemented an automated configuration architecture that memorizes language configurations and notes on startup.</li>
      <li>Integrated full alphanumeric virtual keyboard with symbol sets and text editing controls.</li>
      <li>Added adaptive multi-language framework and dynamic color themes.</li>
      <li>Enabled real and simulated RTC clock tracking alongside emotional expressions for the mascot frog.</li>
    </ul>
    <h4>Version 0.07</h4>
    <ul>
      <li>Fixed some minor issues in the calculator.</li>
      <li>The little frog will blow you occasional kisses while you use the calculator.</li>
      <li>Added more emotions for the little frog.</li>
      <li>If you clear your history too frequently, the little frog will get sad the reason being that it thinks you don’t want to keep a record of your calculations (at least, that’s the angle I took, or one way of looking at it).</li>
      <li>Indicator for the name of the selected theme.</li>
    </ul>
    <h4>Version 0.06</h4>
    <ul>
      <li>The history clearing system has been fixed, as has the little frog animation :)</li>
      <li>An issue with the log entries has been resolved; the history now holds 30 entries before older ones begin to be replaced as new calculations are added.</li>
      <li>Some minor bugs have been fixed</li>
    </ul>
    <h4>Version 0.05</h4>
    <ul>
      <li>The history capacity has been increased to 8 entries, with plans to expand it further. :)</li>
      <li>The number of compatible themes has been increased to 17.</li>
      <li>Several bugs from the previous version have been fixed, including: History clearing: You can now reset the calculator's records (while in the "CALCULATION HISTORY" section, press the B button + Up arrow), Loading results: Confirm a history entry to load its result using the A button, Navigation: Use the Right arrow to exit the history, and the Up/Down arrows to move through the entries.</li>
      <li>Various visual glitches have been corrected.</li>
      <li>Work is still underway to resolve remaining issues in the scientific mode (specifically regarding the LOG function).</li>
    </ul>
    <h4>Version 0.04</h4>
    <ul>
      <li>A history system for past calculations is now available. You can access it by pressing the 'B' button + the Down directional button.</li>
      <li>This new feature allows you to record your calculations. Please note that the current storage capacity is very limited, which may lead to some compatibility issues (this will be addressed in future updates).</li>
      <li>You can navigate through the history using the Up and Down directional buttons.</li>
      <li>You can also confirm a selection to display it on the calculator screen (though this may occasionally cause errors).</li>
      <li>Based on my testing, this does not cause PICO-8 (using the `picante8_libretro.so` core) to freeze or crash.</li>
      <li>All mathematical, scientific, and other functions in the project are stable; only this new feature is still under development and may present some issues for now.</li>
      <li>The little frog can now display or express emotions as you perform more calculations, starting from its default state (this is still a work in progress).</li>
    </ul>
    <h4>Version 0.03</h4>
    <ul>
      <li>The issue with double-clicks when pressing the numbers for mathematical operations has been resolved, making it more stable this time around.</li>
      <li>If your retro console along with its system features a real or simulated RTC (Real-Time Clock), you will now be able to see the console's current time displayed within the calculator itself.</li>
      <li>Some corrections have been made that will soon allow the scientific LOG option to function.</li>
      <li>A total of 10 themes have been added; you can now select whichever one you like.</li>
      <li>Now the calculator app will remember the last theme you selected, no problem! :)</li>
    </ul>
    <h4>Version 0.02</h4>
    <ul>
      <li>Some issues with certain scientific functions have been resolved.</li>
      <li>An "About" section has been added, indicating who was responsible for developing this software in conjunction with AI.</li>
      <li>Some errors in mathematical operations have been fixed.</li>
      <li>Some details resolved.</li>
    </ul>
    <h4>Version 0.01 (Initial Release)</h4>
    <ul>
      <li>Initial version.</li>
      <li>Support has been added for a calculator that features basic functions, which can be combined with a scientific mode if you wish.</li>
      <li>Support for scientific mode has been added.</li>
      <li>You can change the default colors in this version using the quick-access options.</li>
    </ul>
  </details>
</div>
<!-- APP CARD END -->


<br>
<hr>
<br>

<div align="center">
  <sub>Developed for PICO-8 & Picante8 Ecosystem</sub>
</div>

