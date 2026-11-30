<#
    UpdateHistory.ps1 — in-app version changelog panel.
    Dot-sourced by Start.ps1.
    Exposes: Initialize-UpdateHistoryTool

    No Graph calls. Purely code-behind WPF built from $Script:IH_History.
    Add a new entry at the top of IH_History each time a version ships.
#>

# ── Version history ────────────────────────────────────────────────────────────
$Script:IH_History = @(
    @{
        Version = '0.50.0'
        Date    = '2026-11-30'
        Changes = @(
            'Group Manager has an Add missing, remove disabled mode for keeping a group such as a students backup group up to date. It adds the users you pick, removes members whose account is disabled, and keeps every enabled member and owner'
            'Group Manager can add the members of another group, nested groups included, to the users you pick. Disabled accounts are skipped and are no longer offered in its user lists'
            'Group Manager and Bulk Licences can pick users by office, like Team Editor and Teams Provisioning'
        )
    }
    @{
        Version = '0.49.0'
        Date    = '2026-11-20'
        Changes = @(
            'Check for updates (top right) restarts the app through the launcher, which lists what changed and asks before updating. It waits for a running bulk operation, and saved sign-ins are kept'
        )
    }
    @{
        Version = '0.48.0'
        Date    = '2026-11-20'
        Changes = @(
            'A pasted name with no match is tried surname first, so Doe Jane, Doe, Jane and De Souza Maria find Jane Doe and Maria De Souza. A reordered name shared by several users is still listed in the log instead of guessed'
        )
    }
    @{
        Version = '0.47.0'
        Date    = '2026-11-20'
        Changes = @(
            'Teams Provisioning shows Paste users / import CSV in both population modes, not only under Direct Users. Pasted users are added to the member list'
            'Year Group Passwords has Load from list, which loads the users in a pasted list of usernames or display names, or a CSV'
        )
    }
    @{
        Version = '0.46.0'
        Date    = '2026-11-20'
        Changes = @(
            'Every tool that picks several users has a Job title dropdown, for picking staff such as all Teachers or Teaching Assistants. Year Group Passwords and Teams Provisioning load the job title like a department; the other tools add it to their list'
            'Year Group Passwords includes enabled users who have only a job title'
        )
    }
    @{
        Version = '0.45.0'
        Date    = '2026-11-19'
        Changes = @(
            'Every tool that picks several users has a Form box: type 3 for all of Year 3, R for all of Reception, or one form such as 3B, RA or NPM. Year Group Passwords and Teams Provisioning load the form like a year group; the other tools add it to their list'
            'Paste users / import CSV accepts student display names as well as usernames, with or without the form: Jane Doe finds Jane Doe (3B). A name shared by several users is listed in the log instead of guessed'
            'Teams Provisioning (Direct Users), Team Editor and Immutable ID gain the Paste users / import CSV button'
            'Year Group Passwords'' Select From List also matches display names and names each entry it could not find'
        )
    }
    @{
        Version = '0.44.0'
        Date    = '2026-11-05'
        Changes = @(
            'Bulk UPN Change can find students by the form in brackets at the end of their display name: type 3 for all of Year 3, R for all of Reception, or one form such as 3B, RA or NPM, then add every match at once'
            'Bulk UPN Change search works again after switching or disconnecting tenants'
        )
    }
    @{
        Version = '0.43.0'
        Date    = '2026-10-30'
        Changes = @(
            'Every tool in the sidebar has an icon from Windows'' built-in icon font; the selected tool''s icon is highlighted'
        )
    }
    @{
        Version = '0.42.1'
        Date    = '2026-10-30'
        Changes = @(
            'GDAP mode no longer signs in silently with an admin account saved in Global Admin mode; each mode keeps its own saved sign-ins, Disconnect clears only the current mode''s, and removing a tenant clears both'
        )
    }
    @{
        Version = '0.42.0'
        Date    = '2026-10-30'
        Changes = @(
            'Choose Global Admin or GDAP sign-in when the toolbox opens; GDAP mode shows next to the version'
            'In GDAP mode, Teams Provisioning won''t create a team until at least one member is ticked as owner, and the team is created with that owner instead of you'
        )
    }
    @{
        Version = '0.41.0'
        Date    = '2026-10-06'
        Changes = @(
            'The toolbox uses Segoe UI, the Windows interface font, everywhere; the font picker in Appearance is gone and any previously chosen font is ignored'
            'Text in the Add Tenant and Import dialogs is as crisp as in the main window'
        )
    }
    @{
        Version = '0.40.0'
        Date    = '2026-10-05'
        Changes = @(
            'Leaver Workflow can remove a leaver''s directly assigned licences; group-assigned licences are listed and go when the group membership does'
        )
    }
    @{
        Version = '0.39.3'
        Date    = '2026-10-05'
        Changes = @(
            'Leaver Workflow revokes sign-in sessions again; Graph had started rejecting the request'
            'Leaver Workflow skips dynamic, synced, role-assignable and mail-enabled groups (such as a dynamic All Users group) and lists them as skipped instead of failed'
            'Intune device sync in Last Device sends the request in the form Graph now expects'
        )
    }
    @{
        Version = '0.39.2'
        Date    = '2026-10-02'
        Changes = @(
            'The update prompt lists the changes in every release since your version, newest first, not just the latest one'
        )
    }
    @{
        Version = '0.39.1'
        Date    = '2026-10-02'
        Changes = @(
            'Updates are no longer blocked by extra files in the toolbox folder; only edits to the toolbox''s own files stop an update, and they are now named'
            'If an update cannot be installed and nothing was changed, the toolbox opens the installed version instead of closing'
        )
    }
    @{
        Version = '0.39.0'
        Date    = '2026-10-02'
        Changes = @(
            'Immutable ID starts with an empty list: add all users, a department or an office location, then search by name or username to see who already has an ImmutableId'
            'Immutable ID shows each user''s department and office, every column can be sorted, and the grid no longer covers its action buttons'
            'The activity log is open when the toolbox starts; hide it with Log or Ctrl+L'
            'Sidebar tools are visibly grouped under their category'
            'Date pickers in Sign-In Logs and Change History follow the colour theme'
        )
    }
    @{
        Version = '0.38.0'
        Date    = '2026-09-29'
        Changes = @(
            'Team Editor pins the selected team in a card above the list, with how many people are already in it and how many are ready to add'
            'Team Editor reports each person added, skipped or failed in the activity log as it works, plus a summary when it finishes'
        )
    }
    @{
        Version = '0.37.2'
        Date    = '2026-09-29'
        Changes = @(
            'Team Editor no longer freezes when opened: type part of a team name (for example 2026) and press Enter or Search to find matching Teams'
        )
    }
    @{
        Version = '0.37.1'
        Date    = '2026-09-29'
        Changes = @(
            'Team Editor: people already in the Team are skipped rather than reported as failed, even if they joined after the list was built or have not yet appeared in the Teams roster'
            'Teams Provisioning: the signed-in admin is no longer added a second time when they are part of the chosen year group or department'
        )
    }
    @{
        Version = '0.37.0'
        Date    = '2026-09-29'
        Changes = @(
            'Team Editor — pick an existing Team and add missing students or staff by year group, department, office or name; people already in the Team are skipped'
            'Choose who joins as an owner, preview with Dry Run, and track progress, Stop and failures in Bulk Results; every addition is recorded in Change History'
        )
    }
    @{
        Version = '0.36.0'
        Date    = '2026-09-28'
        Changes = @(
            'Pin favourite tools: click the star beside any tool, or press Ctrl+D, to keep it in a Pinned section at the top of the sidebar'
        )
    }
    @{
        Version = '0.35.4'
        Date    = '2026-09-28'
        Changes = @(
            'User Password Reset asks for confirmation before replacing the selected user''s password'
            'Immutable ID: the Assign button now uses the same red as other permanent changes, so it no longer looks like Generate'
        )
    }
    @{
        Version = '0.35.3'
        Date    = '2026-09-28'
        Changes = @(
            'Leaver Workflow and licence removal now ask for confirmation before changing the selected user'
            'Update History, Immutable ID and the activity log now follow the selected colour theme'
            'Saved tenants and settings survive an interrupted save; an unreadable tenants file is set aside as tenants.json.corrupt instead of blocking startup'
            'Directory lists stop safely if Graph returns a repeating page link'
        )
    }
    @{
        Version = '0.35.2'
        Date    = '2026-09-22'
        Changes = @(
            'bugs fixed'
        )
    }
    @{
        Version = '0.35.1'
        Date    = '2026-09-22'
        Changes = @(
            'bugs fixed'
        )
    }
    @{
        Version = '0.35.0'
        Date    = '2026-09-21'
        Changes = @(
            'Year Group Passwords can load enabled users by office location, with user counts and demo support'
        )
    }
    @{
        Version = '0.34.2'
        Date    = '2026-09-21'
        Changes = @(
            'bugs fixed'
        )
    }
    @{
        Version = '0.34.1'
        Date    = '2026-09-10'
        Changes = @(
            'Security Group Creator no longer fails with 400 Bad Request when the description is left blank'
        )
    }
    @{
        Version = '0.34.0'
        Date    = '2026-09-10'
        Changes = @(
            'Tool navigation is organised into six collapsible sections by workflow'
            'Larger, brighter labels wrap in a wider sidebar, with a clear selected-tool marker and quieter rows'
            'Search and restored navigation reveal the selected section; arrow keys skip collapsed tools'
        )
    }
    @{
        Version = '0.33.1'
        Date    = '2026-09-09'
        Changes = @(
            'Bulk results identify added members, distinguish accepted requests and support licence outcome checks'
            'Recovery rechecks group ownership and changed licence assignments; leaver and restore batches share progress and Stop'
            'Tenant switches clear roster labels and completed runs release worker tokens'
            'Licence and group-manager dry runs and demo previews also appear in Bulk Results'
            'Stopped workflows retain accurate summaries; membership previews use direct collection reads'
        )
    }
    @{
        Version = '0.33.0'
        Date    = '2026-09-09'
        Changes = @(
            'Change History browses local tenant change records with date, operator, tool and text filters'
            'Refresh and export filtered history; report unreadable files and keep demo history offline'
        )
    }
    @{
        Version = '0.32.0'
        Date    = '2026-09-09'
        Changes = @(
            'Group Manager compares existing groups with year groups, departments or imported user rosters'
            'Preview add/remove/keep actions, preserve owners and non-user members, and reject stale membership plans'
        )
    }
    @{
        Version = '0.31.0'
        Date    = '2026-09-09'
        Changes = @(
            'Bulk Licences previews cohort assignments, available seats and direct versus group-inherited licences'
            'Apply or remove direct licences with per-user outcomes, dry run, Stop and exports; recheck assignments before writing'
        )
    }
    @{
        Version = '0.30.0'
        Date    = '2026-09-09'
        Changes = @(
            'Sign-in troubleshooting adds date ranges, Load more, readable failure reasons and correlation IDs'
            'Filter and export loaded records; include disabled users and retain earlier pages when loading fails'
        )
    }
    @{
        Version = '0.29.0'
        Date    = '2026-09-09'
        Changes = @(
            'User Overview combines account details, groups, licences, devices and recent sign-ins'
            'Global search opens Overview by default; refresh and shortcuts support helpdesk investigations'
        )
    }
    @{
        Version = '0.28.0'
        Date    = '2026-09-09'
        Changes = @(
            'Shared Bulk Results shows progress, Stop and per-request result or failure exports'
            'Explicit recovery separates confirmed failures from uncertain outcomes; secrets and object creation are never replayed'
        )
    }
    @{
        Version = '0.27.0'
        Date    = '2026-09-08'
        Changes = @(
            'Launch.cmd checks for updates before opening the app, displays the latest change description and asks Yes/No'
            'Yes updates a clean main Git checkout to the reviewed revision; No or an unavailable update check opens the installed version'
            'Updates preserve tenant configuration and refuse local edits, other branches and non-fast-forward changes'
        )
    }
    @{
        Version = '0.26.0'
        Date    = '2026-09-08'
        Changes = @(
            'Security Group Creator: search Entra devices by name or ID and add multiple selected devices'
            'Create device-only or mixed user/device groups, with member types, duplicate prevention and per-member results'
            'Device loading runs in the background and requires Device.Read.All consent; includes offline demo devices'
        )
    }
    @{
        Version = '0.25.0'
        Date    = '2026-09-08'
        Changes = @(
            'Clear all empties loaded users in Teams Provisioning, Year Group Passwords and Security Group Creator'
            'Keep names, settings and dropdown choices when clearing a list; clear buttons are disabled during active runs'
            'Security Group Creator separates Clear all members from New group, which resets the whole form'
        )
    }
    @{
        Version = '0.24.0'
        Date    = '2026-09-07'
        Changes = @(
            'Separate year-group and department dropdowns in Teams Provisioning and Year Group Passwords'
            'Bulk UPN Change adds a year-group dropdown alongside departments and office locations'
            'All four bulk user selectors share themed dropdowns, user counts and grouping rules'
            'Recognise written year names such as Year 7 alongside class codes such as 7A'
        )
    }
    @{
        Version = '0.23.0'
        Date    = '2026-09-07'
        Changes = @(
            'Security Group Creator: year-group dropdown uses the same grouping as Teams Provisioning, with user counts'
            'Separate department dropdown keeps full department names; combine both with manual and CSV selections'
        )
    }
    @{
        Version = '0.22.1'
        Date    = '2026-09-07'
        Changes = @(
            'Teams Provisioning: visible selection dots for Class / Standard and Year Group / Direct Users, with themed hover and keyboard focus'
        )
    }
    @{
        Version = '0.22.0'
        Date    = '2026-09-07'
        Changes = @(
            'Security Group Creator: combine departments, manually selected users and pasted lists or CSV imports'
            'Review and remove members before creation; duplicate users are added only once'
            'Dry-run previews, offline demo and per-member results with a directory change record'
            'Group creation requests Group.ReadWrite.All; fresh admin consent may be needed'
        )
    }
    @{
        Version = '0.21.2'
        Date    = '2026-09-07'
        Changes = @(
            'Boxed navigation tools with persistent borders and an accent outline for the selected tool'
            'Teams Provisioning owner checkboxes show a contrasting tick and toggle with a single click'
        )
    }
    @{
        Version = '0.21.1'
        Date    = '2026-09-07'
        Changes = @(
            'Fix interactive sign-in retries failing with a duplicate prompt parameter after an MFA challenge'
        )
    }
    @{
        Version = '0.21.0'
        Date    = '2026-09-07'
        Changes = @(
            'Changes that alter the directory are recorded to config\audit\ with the operator, target and result'
            'Leaver Workflow saves the group memberships it removes; Restore Groups puts them back'
            'A live year-group run can be stopped, finishing the account in progress and reporting how far it got'
            'Long batches survive their access token expiring instead of failing the remainder'
            'Select users by pasting a list or importing a CSV in Year Group Passwords and Bulk UPN Change'
            'Print Slips produces a cut-up sheet of usernames and passwords for the classroom'
            'Filter boxes on Device Compliance and Stale Devices'
            'The app reopens on the tool, and year group, last used'
        )
    }
    @{
        Version = '0.20.2'
        Date    = '2026-09-06'
        Changes = @(
            'Result tables keep the dark theme as soon as rows load, instead of flashing a white background until a row is clicked'
            'Selected rows use the toolbox highlight colour rather than the Windows default blue'
            'Hide the unused row-header strip down the left edge of every table'
        )
    }
    @{
        Version = '0.20.1'
        Date    = '2026-09-06'
        Changes = @(
            'Correct Graph scopes for password-profile updates and device sync; new permissions may require fresh consent'
            'Read every page of licences, subscribed SKUs and device compliance details'
            'Ignore detail responses for previously selected users/devices and prevent worker errors from appearing successful'
            'Pin the existing MSAL.PS dependency and detect incomplete module installations'
        )
    }
    @{
        Version = '0.20.0'
        Date    = '2026-09-06'
        Changes = @(
            'Compact keyboard-accessible navigation with tool headings, clearer typography and more readable theme contrast'
            'Responsive tenant toolbar and persistent live / dry-run / offline mode indicator'
            'Subtle panel transitions respect Windows animation preferences; search restores keyboard focus when dismissed'
            'Demo global search works offline; closing an in-progress sign-in cancels its pending work'
            'Segoe UI is the default for new installations; saved font preferences are preserved'
        )
    }
    @{
        Version = '0.19.2'
        Date    = '2026-09-06'
        Changes = @(
            'Single-user password resets run in the background; dry runs accurately report that no changes were made'
            'Keep classroom passwords with unbiased secure random selection; remove passwords from activity logs and protect CSV exports against spreadsheet formulas'
            'Reuse the Last Device inventory across user selections and recycle visible directory list rows'
            'Keep demo actions offline, skip managed/privileged group memberships, and report partial operation failures accurately'
        )
    }
    @{
        Version = '0.19.1'
        Date    = '2026-09-06'
        Changes = @(
            'Cancel and release background work on selection changes, tenant switches and shutdown; ignore stale authentication and token refresh results'
            'Restrict authenticated requests to Microsoft Graph, enforce dry run in workers and bound request timeouts'
            'Honor Retry-After and avoid replaying writes after ambiguous server failures'
        )
    }
    @{
        Version = '0.19.0'
        Date    = '2026-09-02'
        Changes = @(
            'Year Group Passwords now generates shorter passwords in the form cat.dog.pat11! — three three-letter words, a two-digit number, then an exclamation mark'
            'New "Force password change on next sign-in" checkbox in the Year Group Passwords sidebar — students are prompted to set their own password at their next login'
            'Dry run and log lines state whether a sign-in prompt will be required'
        )
    }
    @{
        Version = '0.18.0'
        Date    = '2026-07-03'
        Changes = @(
            'New tool: Appearance (APP section) — pick a colour theme and UI font'
            'Five theme presets: Slate & Amber (default), Indigo Night, Ocean, Forest, Rose'
            'Font picker with live per-font preview — Fredoka is the default; only fonts installed on the machine are offered'
            'Choices persist in settings and apply via Apply & Restart (or on next launch with Save Only)'
        )
    }
    @{
        Version = '0.17.1'
        Date    = '2026-07-03'
        Changes = @(
            'Fixed cursor flicker when hovering tools in the navigation sidebar — hovering made the item background null (not hit-testable), causing a rapid mouse enter/leave loop'
        )
    }
    @{
        Version = '0.17.0'
        Date    = '2026-07-03'
        Changes = @(
            'New: keyboard shortcut guide — press F1 or click "Keyboard shortcuts" at the bottom of the sidebar'
            'New: Search button in the tenant bar opens the global user search (same as Ctrl+K)'
        )
    }
    @{
        Version = '0.16.0'
        Date    = '2026-07-03'
        Changes = @(
            'Performance: all tools now share one cached directory user list per tenant — a single Graph fetch instead of ten identical ones; opening another tool is instant'
            'Performance: search boxes are debounced, so typing in large tenants no longer lags while lists rebuild on every keystroke'
            'New: global user search — press Ctrl+K anywhere, type a name or UPN, and jump straight to Password Reset, Devices, Sign-Ins, Licences, or Leaver for that user'
            'New: update checker — the sidebar shows a clickable notice when a newer version is available on GitHub'
            'Fixed: adding a tenant no longer triggers a second redundant sign-in behind the scenes'
        )
    }
    @{
        Version = '0.15.1'
        Date    = '2026-07-02'
        Changes = @(
            'Fixed the white box that flashed in the user list while users were loading — disabled lists now keep the dark theme and dim slightly instead'
        )
    }
    @{
        Version = '0.15.0'
        Date    = '2026-07-02'
        Changes = @(
            'Add Tenant: accepts a tenant ID, a verified domain, or a global admin UPN — domains and UPNs are resolved to the tenant ID automatically'
            'Add Tenant: entering a UPN pre-fills the sign-in prompt with that account'
            'Add Tenant: when no display name is given, a domain/UPN entry is used as the tenant label instead of the raw GUID'
        )
    }
    @{
        Version = '0.14.0'
        Date    = '2026-07-02'
        Changes = @(
            'Reliability: every Graph call now retries automatically on throttling (429, honouring Retry-After) and transient server errors (502/503/504) with exponential backoff'
            'Reliability: the access token is refreshed silently in the background before it expires — long sessions no longer fail with "session expired"'
            'UI: tool panels fade in when switching; text rendering is crisper (display-mode formatting and layout rounding)'
            'UI: connecting no longer freezes the window while the tenant name loads'
            'UI: tenant badge tooltip shows the tenant ID and signed-in account'
            'UI: Add Tenant dialog — Enter connects, Esc cancels'
            'UI: Ctrl+L toggles the activity log pane; window title now shows the version'
        )
    }
    @{
        Version = '0.13.0'
        Date    = '2026-06-30'
        Changes = @(
            'Last Device (By User): compliance dot (green/red/grey) on each device in the list'
            'Last Device (By User): detail bar now shows serial number, OS version, and last Intune sync alongside model'
            'Last Device (By User): Sync Device button requests an immediate Intune sync for the selected device'
            'Last Device (Stale Devices): Model column added to the grid'
            'Last Device (Stale Devices): Export Report (CSV) button added'
            'Auth: upgraded to DeviceManagementManagedDevices.ReadWrite.All scope (re-auth required)'
        )
    }
    @{
        Version = '0.12.3'
        Date    = '2026-06-30'
        Changes = @(
            'Last Device (By User): device detail bar now shows the model alongside the last sign-in timestamp'
        )
    }
    @{
        Version = '0.12.2'
        Date    = '2026-06-23'
        Changes = @(
            'Last Device reports: de-duplicate users per device so each user is listed once (most recent sign-in)'
        )
    }
    @{
        Version = '0.12.1'
        Date    = '2026-06-23'
        Changes = @(
            'Last Device (By Device) report: added Model and Serial Number columns'
            'Users are now listed one-per-line within the cell so devices with many users stay readable'
        )
    }
    @{
        Version = '0.12.0'
        Date    = '2026-06-23'
        Changes = @(
            'Last Device (By Device): new "Export Report (CSV)" button — one row per Intune device listing the users that signed into it (with user count, last sign-in, and last check-in) over the past 3 months'
            'Last Device (By User): report window extended from 1 month to 3 months'
        )
    }
    @{
        Version = '0.11.0'
        Date    = '2026-06-23'
        Changes = @(
            'Last Device (By User): new "Export Report (CSV)" button — exports every device and the users that signed into it within the past month'
        )
    }
    @{
        Version = '0.10.0'
        Date    = '2026-06-15'
        Changes = @(
            'New tool: Leaver Workflow — disable account, revoke sign-in sessions, and remove from all groups in one click'
            'New tool: Device Compliance — overview of all Intune device compliance states with per-device failing policy breakdown'
            'New tool: Licence Assignment — view, assign, and remove Microsoft 365 licence SKUs per user'
            'New Graph scopes: User.RevokeSessions.All, DeviceManagementConfiguration.Read.All, LicenseAssignment.ReadWrite.All'
        )
    }
    @{
        Version = '0.9.4'
        Date    = '2026-06-11'
        Changes = @(
            'New tool: Secure Score — tenant Microsoft Secure Score with percentage headline, threshold guide, and per-control breakdown table'
            'New Graph scope added: SecurityEvents.Read.All'
        )
    }
    @{
        Version = '0.9.3'
        Date    = '2026-06-09'
        Changes = @(
            'Password is now hidden behind asterisks by default in User Password Reset — use the Show/Hide toggle to reveal it'
            'Clicking Regenerate always re-masks the password'
        )
    }
    @{
        Version = '0.9.2'
        Date    = '2026-06-09'
        Changes = @(
            'Password stays visible after resetting so you can copy it — click Regenerate to get a new one'
        )
    }
    @{
        Version = '0.9.1'
        Date    = '2026-06-05'
        Changes = @(
            'App starts faster — tools are now loaded only when you first open them rather than all at once on startup'
            'Password reset runs in the background during live runs, so the window stays responsive while changes are applied'
            'Searching for users in Bulk UPN Change no longer lags on large tenants'
            'Activity log no longer grows without limit during long sessions'
        )
    }
    @{
        Version = '0.9.0'
        Date    = '2026-06-05'
        Changes = @(
            'Added this Update History screen so you can see what changed in each version'
            'Version number now shown at the bottom of the sidebar'
        )
    }
    @{
        Version = '0.8.0'
        Date    = '2026-06-05'
        Changes = @(
            'Immutable ID: you can now remove an existing Immutable ID from a user — useful when correcting a bad sync anchor'
            'Immutable ID: removal requires typing YES in a confirmation box to prevent accidents'
        )
    }
    @{
        Version = '0.7.0'
        Date    = '2026-06-05'
        Changes = @(
            'Bulk UPN Change: pick a department from the dropdown and add everyone in it to the change list in one click'
            'Bulk UPN Change: same quick-add by office location'
        )
    }
    @{
        Version = '0.6.0'
        Date    = '2026-06-05'
        Changes = @(
            'Activity log pane at the bottom of the window — shows exactly what the app is doing in real time'
            'Dry Run toggle in the toolbar — see what would change before committing to any action'
        )
    }
    @{
        Version = '0.5.0'
        Date    = '2026-06-05'
        Changes = @(
            'Navigation redesigned as a sidebar with tools grouped into categories'
            'Bulk UPN Change — rename users to a different email domain in bulk'
            'Immutable ID — assign an AD Connect sync anchor to cloud-only accounts, with per-row selection'
        )
    }
    @{
        Version = '0.4.0'
        Date    = '2026-06-02'
        Changes = @(
            'Teams Provisioning — create a Class or Staff team, add members by year group or by searching for users, and promote specific people to Owner'
        )
    }
    @{
        Version = '0.3.0'
        Date    = '2026-06-01'
        Changes = @(
            'Group Copy — copy every group membership from one user to another with a single click'
            'The app now stays signed in between restarts — no need to sign in again unless your session has expired'
        )
    }
    @{
        Version = '0.2.0'
        Date    = '2026-05-13'
        Changes = @(
            'Sign-In Logs — view the last 50 sign-ins for any user, including app name, result, IP address and location'
            'User Password Reset — reset a single user''s password and view their current group memberships'
            'Year Group Passwords — rows are now sortable and you can select multiple at once with Select All / None'
            'Demo mode — try the app with sample Contoso Academy data without connecting to a real tenant'
        )
    }
    @{
        Version = '0.1.0'
        Date    = '2026-05-12'
        Changes = @(
            'Initial release'
            'Year Group Passwords — bulk-reset passwords for an entire year group, with dry-run preview and CSV export'
            'Last Device — find the last Intune-enrolled device for any user or search by device name; filter for stale devices'
            'Connect multiple school tenants and switch between them — sign-in credentials are saved between sessions'
        )
    }
)

# ── Build WPF panel ────────────────────────────────────────────────────────────
function Initialize-UpdateHistoryTool {
    $bc = [System.Windows.Media.BrushConverter]::new()
    # Built in code, not XAML, so map legacy hexes to the active theme here.
    function IH-Brush([string]$h) { $bc.ConvertFromString($(if ($Script:ThemeMap.Contains($h)) { $Script:ThemeMap[$h] } else { $h })) }
    function IH-Thick([double]$l, [double]$t, [double]$r, [double]$b) {
        [System.Windows.Thickness]::new($l, $t, $r, $b)
    }

    $root = [System.Windows.Controls.Grid]::new()
    $root.Background = IH-Brush '#12121C'

    $scroll = [System.Windows.Controls.ScrollViewer]::new()
    $scroll.VerticalScrollBarVisibility   = 'Auto'
    $scroll.HorizontalScrollBarVisibility = 'Disabled'
    [void]$root.Children.Add($scroll)

    $outer = [System.Windows.Controls.StackPanel]::new()
    $outer.Margin = IH-Thick 28 20 28 28
    $scroll.Content = $outer

    # ── Title ──────────────────────────────────────────────────────────────────
    $h1           = [System.Windows.Controls.TextBlock]::new()
    $h1.Text      = 'Update History'
    $h1.Foreground = IH-Brush '#E2E2F0'
    $h1.FontSize  = 22
    $h1.FontWeight = [System.Windows.FontWeights]::Bold
    $h1.Margin    = IH-Thick 0 0 0 4
    [void]$outer.Children.Add($h1)

    $sub           = [System.Windows.Controls.TextBlock]::new()
    $sub.Text      = "Art's Entra Toolbox — version changelog"
    $sub.Foreground = IH-Brush '#50507A'
    $sub.FontSize  = 12
    $sub.Margin    = IH-Thick 0 0 0 24
    [void]$outer.Children.Add($sub)

    # ── One card per version ───────────────────────────────────────────────────
    foreach ($entry in $Script:IH_History) {
        $card                  = [System.Windows.Controls.Border]::new()
        $card.Background       = IH-Brush '#1C1C2A'
        $card.CornerRadius     = [System.Windows.CornerRadius]::new(8)
        $card.BorderBrush      = IH-Brush '#3C3C5A'
        $card.BorderThickness  = [System.Windows.Thickness]::new(1)
        $card.Padding          = IH-Thick 18 14 18 14
        $card.Margin           = IH-Thick 0 0 0 12

        $cs = [System.Windows.Controls.StackPanel]::new()

        # Header row: badge + date
        $hg = [System.Windows.Controls.Grid]::new()
        $c0 = [System.Windows.Controls.ColumnDefinition]::new()
        $c0.Width = [System.Windows.GridLength]::Auto
        $c1 = [System.Windows.Controls.ColumnDefinition]::new()
        $c1.Width = [System.Windows.GridLength]::new(1, [System.Windows.GridUnitType]::Star)
        $c2 = [System.Windows.Controls.ColumnDefinition]::new()
        $c2.Width = [System.Windows.GridLength]::Auto
        [void]$hg.ColumnDefinitions.Add($c0)
        [void]$hg.ColumnDefinitions.Add($c1)
        [void]$hg.ColumnDefinitions.Add($c2)

        # Version badge
        $badge                = [System.Windows.Controls.Border]::new()
        $badge.Background     = IH-Brush '#6366F1'
        $badge.CornerRadius   = [System.Windows.CornerRadius]::new(4)
        $badge.Padding        = IH-Thick 8 3 8 3
        $badge.VerticalAlignment = 'Center'
        $vt                   = [System.Windows.Controls.TextBlock]::new()
        $vt.Text              = "v$($entry.Version)"
        $vt.Foreground        = IH-Brush (Get-EtbAccentForeground)
        $vt.FontWeight        = [System.Windows.FontWeights]::Bold
        $vt.FontSize          = 13
        $badge.Child          = $vt
        [System.Windows.Controls.Grid]::SetColumn($badge, 0)
        [void]$hg.Children.Add($badge)

        # Date
        $dt                    = [System.Windows.Controls.TextBlock]::new()
        $dt.Text               = $entry.Date
        $dt.Foreground         = IH-Brush '#50507A'
        $dt.FontSize           = 11
        $dt.VerticalAlignment  = 'Center'
        [System.Windows.Controls.Grid]::SetColumn($dt, 2)
        [void]$hg.Children.Add($dt)

        [void]$cs.Children.Add($hg)

        # Separator
        $sep = [System.Windows.Controls.Border]::new()
        $sep.Height     = 1
        $sep.Background = IH-Brush '#3C3C5A'
        $sep.Margin     = IH-Thick 0 10 0 10
        [void]$cs.Children.Add($sep)

        # Bullet items
        foreach ($change in $entry.Changes) {
            $bt               = [System.Windows.Controls.TextBlock]::new()
            $bt.Text          = [char]0x2022 + "  $change"
            $bt.Foreground    = IH-Brush '#C0C0E0'
            $bt.FontSize      = 12
            $bt.TextWrapping  = 'Wrap'
            $bt.Margin        = IH-Thick 0 2 0 2
            [void]$cs.Children.Add($bt)
        }

        $card.Child = $cs
        [void]$outer.Children.Add($card)
    }

    return $root
}
