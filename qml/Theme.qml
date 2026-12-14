pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Colour themes, cycled with t. The choice is saved in $TUBE_DATA/theme
// (when tube sets TUBE_DATA) and read before the first frame.
Singleton {
    // in cycling order
    readonly property var palettes: ({
        // Nord (nordtheme.com): Polar Night backgrounds, Snow Storm text, a
        // Frost accent
        "nord": {
            base: "#2e3440",      // nord0
            mantle: "#242933",    // below nord0, behind thumbnails
            surface0: "#3b4252",  // nord1
            surface1: "#434c5e",  // nord2
            text: "#e5e9f0",      // nord5
            subtext: "#a5abb6",   // nord4 faded into nord0
            accent: "#88c0d0",    // nord8
            green: "#a3be8c",     // nord14
        },
        "catppuccin mocha": {
            base: "#1e1e2e",
            mantle: "#181825",
            surface0: "#313244",
            surface1: "#45475a",
            text: "#cdd6f4",
            subtext: "#a6adc8",   // subtext0
            accent: "#cba6f7",    // mauve
            green: "#a6e3a1",
        },
        "catppuccin latte": {
            base: "#eff1f5",
            mantle: "#e6e9ef",
            surface0: "#ccd0da",
            surface1: "#bcc0cc",
            text: "#4c4f69",
            subtext: "#6c6f85",   // subtext0
            accent: "#8839ef",    // mauve
            green: "#40a02b",
        },
        "gruvbox dark": {
            base: "#282828",      // bg0
            mantle: "#1d2021",    // bg0_h
            surface0: "#3c3836",  // bg1
            surface1: "#504945",  // bg2
            text: "#ebdbb2",      // fg1
            subtext: "#a89984",   // fg4
            accent: "#fabd2f",    // bright yellow
            green: "#b8bb26",     // bright green
        },
    })

    property string name: {
        const saved = file.text().trim();
        return palettes.hasOwnProperty(saved) ? saved : "nord";
    }

    readonly property color base: palettes[name].base
    readonly property color mantle: palettes[name].mantle
    readonly property color surface0: palettes[name].surface0
    readonly property color surface1: palettes[name].surface1
    readonly property color text: palettes[name].text
    readonly property color subtext: palettes[name].subtext
    readonly property color accent: palettes[name].accent
    readonly property color green: palettes[name].green

    readonly property string sans: "IBM Plex Sans"
    readonly property string mono: "IBM Plex Mono"

    function cycle() {
        const names = Object.keys(palettes);
        name = names[(names.indexOf(name) + 1) % names.length];
        if (file.path)
            file.setText(name + "\n");
    }

    FileView {
        id: file
        path: Quickshell.env("TUBE_DATA") ? Quickshell.env("TUBE_DATA") + "/theme" : ""
        blockLoading: true
        printErrors: false  // a missing file just means nord
    }
}
