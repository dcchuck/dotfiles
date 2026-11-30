# Raycast: application launcher with opt-in commands

`policy.json` records the desired setup. It is not an importable Raycast config,
and `bin/setup` prints a reminder with the aliases and Terminal exclusion rather
than automatically applying it. Verified against Raycast
2.10.1.0 on 2026-11-02.

## Set up another Mac

1. Open Raycast Settings with Command-comma.
2. Leave **Applications** enabled. Disable other extensions using the switch
   at the top of their settings page. This disables extension commands without
   uninstalling the extension or deleting its stored data.
3. In **Applications**, uncheck **Manage Auto Quits** and **Uninstall Applications**.
4. In **Shortcuts**, use the magnifying-glass search to find any remaining command
   groups. Uncheck their group/command checkboxes. This also works for extensions
   whose sidebar settings page does not open, including Color Picker and Kill
   Process in the verified installation. Disable Screen Awareness here too.
5. In **Launcher**, turn off files and contacts in Root Search and remove all
   fallback commands.
6. In **Shortcuts**, set these application aliases. Original app names still work:

   | Application | Alias |
   |---|---|
   | ChatGPT | openai |
   | Claude | anthropic |
   | Ghostty | terminal |

7. In **Shortcuts**, search for `terminal` and uncheck **Terminal** (Apple's app),
   leaving **Ghostty** enabled. This hides Apple Terminal only from Raycast;
   it remains installed. Verified that `ter` puts Ghostty first.

To opt into a command later, enable its extension, then leave only the desired
command checkboxes checked. Record the chosen commands in `policy.json`.
Settings remain accessible with Command-comma even when Raycast Settings commands
are disabled.

## Verification and limitations

The current Mac has its configurable command extensions disabled, the two
application-management commands unchecked, file/contact search off, fallback
list emptied, and the three aliases saved.

Bing, DuckDuckGo Search, and Google Search still appear under Web Searches after
a Raycast restart. Their settings were not exposed in the sidebar, Shortcuts
search, Settings search, or command action menu in this build. The configuration
is therefore not yet fully app-only. Recheck these entries after Raycast updates.
No persistent default-deny switch for newly added commands was found; review
commands after updates and extension installations.

## Moving settings between Macs

Raycast's supported `.rayconfig` export is encrypted and includes private data
such as clipboard history, chats and notes as well as settings. Keep such backups
outside this repository. On another Mac, import only **Settings, Aliases & Hotkeys**
if restoring a private export; inspect the result afterward. This repo records a
manual baseline rather than copying or editing Raycast's live database.

References:
- https://manual.raycast.com/settings
- https://manual.raycast.com/command-aliases-and-hotkeys
- https://manual.raycast.com/import-export
