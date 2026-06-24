#!/bin/bash
echo "Installing OpenKiro shortcut..."

# Make script executable
chmod +x ./kiro-run.sh

# Create alias in .bashrc
if ! grep -q "alias openkiro=" ~/.bashrc; then
    echo "alias openkiro='$(pwd)/kiro-run.sh'" >> ~/.bashrc
    echo "✅ Alias 'openkiro' added to ~/.bashrc"
else
    echo "⚠️ Alias already exists."
fi

echo "------------------------------------------------"
echo "Installation complete!"
echo "Please run: source ~/.bashrc"
echo "Then use: openkiro chat"
echo "------------------------------------------------"
