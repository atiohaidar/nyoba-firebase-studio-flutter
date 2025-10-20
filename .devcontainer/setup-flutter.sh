#!/bin/bash
set -e

# Install dependencies
sudo apt update
sudo apt install -y git curl unzip xz-utils zip libglu1-mesa

# Clone Flutter SDK
git clone https://github.com/flutter/flutter.git -b stable $HOME/flutter

# Add Flutter to PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# Enable web support
$HOME/flutter/bin/flutter config --enable-web
$HOME/flutter/bin/flutter doctor
