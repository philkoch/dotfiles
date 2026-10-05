# DOTFILES

Backup of my dotfiles using [GNU Stow](https://www.gnu.org/software/stow/manual/stow.html).

To use the dotfiles, clone this repo and run

`stow .`

To add more configs to this folder use:

```sh
stow -v -R -t ~/.config .config
```

> [!NOTE]
> Use the `-n` option to simulate the changes without applying them.

## systemd-services

In `.config/systemd/users/` some systemd services can be found. If the dotfiles are added
to a new machine, run

```sh
systemctl --user daemon-reload
systemctl --user enable --now taskwarrior_daily.timer
systemctl --user enable --now taskwarrior_high_council.timer
```

| service | description |
| ------- | ----------- |
| taskwarrior_daily | creates a task for the Daily meeting in taskwarrior every day |
| taskwarrior_high_council | creates a task for the High Council meeting in taskwarrior every day |

## system-services

System units live in `etc/systemd/system/` (ignored by stow). Install them by hand:

```sh
sudo cp etc/systemd/system/wakeup-fix.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now wakeup-fix.service
```

| service | description |
| ------- | ----------- |
| wakeup-fix | runs `scripts/disable_wakeups.sh` at boot and after resume to disable ACPI wakeup devices |
