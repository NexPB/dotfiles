#!/usr/bin/env bash
# Applies macOS preferences read from the old Mac. Safe to run more than once.
set -euo pipefail

# Close System Settings so it does not overwrite the changes below.
osascript -e 'tell application "System Settings" to quit' 2>/dev/null || true

defaults write com.apple.dock autohide -bool false                    # Keep the Dock visible.
defaults write com.apple.dock tilesize -int 34                        # Icon size in points.
defaults write com.apple.dock magnification -bool true                # Magnify icons on hover.
defaults write com.apple.dock largesize -int 58                       # Magnified icon size in points.
defaults write com.apple.dock orientation -string bottom              # Dock at the bottom of the screen.
defaults write com.apple.dock show-recents -bool false                # Hide recent apps in the Dock.
defaults write com.apple.dock show-process-indicators -bool true      # Show a dot under running apps.
defaults write com.apple.dock wvous-br-corner -int 14                 # Bottom-right hot corner opens Quick Note.
defaults write com.apple.dock wvous-br-modifier -int 0                # Hot corner needs no modifier key.

defaults write NSGlobalDomain AppleShowAllExtensions -bool true                     # Show all file extensions.
defaults write com.apple.finder FXPreferredViewStyle -string clmv                   # Column view by default.
defaults write com.apple.finder FXDefaultSearchScope -string SCcf                   # Search the current folder by default.
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true          # Show external disks on the desktop.
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true              # Show removable media on the desktop.

defaults write NSGlobalDomain KeyRepeat -int 2                        # Fastest key repeat rate (30 ms).
defaults write NSGlobalDomain InitialKeyRepeat -int 15                # Shortest delay before key repeat (225 ms).

defaults write NSGlobalDomain com.apple.trackpad.scaling -float 2.5                                   # Tracking speed.
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false                              # Turn off natural scrolling.
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool false                                 # Tap to click off (built-in trackpad).
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool false                # Tap to click off (Magic Trackpad).
defaults write com.apple.AppleMultitouchTrackpad TrackpadRightClick -bool true                        # Two-finger secondary click (built-in trackpad).
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRightClick -bool true       # Two-finger secondary click (Magic Trackpad).
defaults write com.apple.AppleMultitouchTrackpad FirstClickThreshold -int 1                           # Medium click pressure.

defaults write NSGlobalDomain AppleInterfaceStyle -string Dark        # Dark mode.

defaults write com.apple.screencapture location -string "$HOME/Desktop"   # Save screenshots to the Desktop.
defaults write com.apple.screencapture showsClicks -bool true             # Show clicks in screen recordings.

# Open text and config files in Zed instead of Xcode. Needs duti from the Brewfile.
duti -s dev.zed.Zed net.daringfireball.markdown all
duti -s dev.zed.Zed public.comma-separated-values-text all
for ext in md markdown txt json yaml yml toml sh zsh log csv; do
  duti -s dev.zed.Zed ".$ext" all
done

# Restart the affected apps so they load the new values.
killall Dock Finder SystemUIServer 2>/dev/null || true

echo "macOS settings applied. Log out and back in for keyboard and trackpad changes."
