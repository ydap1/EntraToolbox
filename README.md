# Entra Toolbox

## Download, install and run

On Windows, install Git and [PowerShell 7](https://aka.ms/powershell), then run:

```powershell
git clone https://github.com/ydap1/EntraToolbox.git
cd EntraToolbox
.\Launch.cmd
```

The first launch downloads the required sign-in module, so you’ll need an internet connection. At each launch, choose **Global Admin** (an admin account in each school's tenant) or **GDAP** (your partner account). Each mode keeps its own saved sign-ins, so GDAP mode never signs in with a saved admin account. Click **+** in the tenant bar, enter your tenant ID, verified domain or admin email, and sign in. In GDAP mode, enter the school's domain or tenant ID rather than your own email, and Teams Provisioning needs at least one ticked owner, because the team is created with that owner instead of you. For later launches, double-click **Launch.cmd** in the cloned folder.

There’s no separate app installer or Azure app registration. Use **Demo** to explore with sample data before connecting a tenant.

> Built for my own school IT workflow. Published for reference; it may not suit yours.

## Tools

- **Users:** account overview, individual password resets and bulk resets by year group, department or office location, leaver workflow (disable, revoke sessions, remove groups and licences) and group membership restore.
- **Bulk changes:** licence assignment, UPN changes and immutable IDs.
- **Groups & Teams:** copy or reconcile memberships, top up an existing security or Microsoft 365 group from another group or a job title while removing disabled accounts, create security groups with users or devices, provision Class or Standard Teams, and add missing students or staff to existing Teams. Creation errors show Graph’s explanation.
- **Devices:** Intune device lookup, stale devices, sign-in time reports and compliance details.
- **Reports:** sign-in logs, local change history, bulk results and Microsoft Secure Score.

Every tool that works on several users can pick them by the form at the end of their display name (type 3 for all of Year 3, or 3B for one form), by job title, or from a pasted list of usernames or display names.

Multiple tenants, CSV imports and exports, and theme customisation are supported.

## Using the app

Choose a tool from the sidebar; click its star (or press **Ctrl+D**) to pin it to the top. **Ctrl+K** searches users; **F1** opens the shortcut guide. Use **Dry Run** to preview supported changes, and **Bulk Results** to track runs or export failures. Tenant profiles and audit records are saved locally in `config`.

The app checks for updates at launch, or when you click **Check for updates** (top right), which restarts it. Accept the prompt to update a clean clone on `main`.

If Git history has diverged, the updater stops without changing app files. Back up local work before realigning your checkout, or clone into a new folder and copy your `config` folder across.

## Screenshots

<details>
<summary>View screenshots</summary>

![Year Group Passwords](assets/screenshot1.png)
![User Password Reset](assets/screenshot2.png)
![Sign-In Logs](assets/screenshot3.png)
![Last Device](assets/screenshot4.png)

</details>

## License

MIT
