import { KEYS } from "../lib/index.js";
import { Game } from "./main.js";

Game.Screen = {};

// initial start screen
Game.Screen.startScreen = {
    enter: function() {
        console.log("Entered start screen.");
    },
    exit: function() {
        console.log("Exited start screen");
    },
    render: function(display) {
        // render prompt to start
        display.drawText(1, 1, "%c{yellow}Javascript Roguelike Framework");
        display.drawText(1, 2, "Press [Enter] to start!");
    },
    handleInput: function(inputType, inputData) {
        // when enter is input, goto play screen
        if (inputType === 'keydown') {
            if (inputData.keycode === KEYS.VK_RETURN) {
                Game.switchScreen(Game.Screen.playScreen);
            }
        }
    }
}

// define play screen
Game.Screen.playScreen = {
    enter: function() {
        console.log("Entered play screen.");
    },
    exit: function() {
        console.log("Exited play screen");
    },
    render: function(display) {
        display.drawText(1, 1, "%c{yellow}Welcom to DungeonFall");
        display.drawText(1, 2, "Press [Enter] to win, or [Esc] to lose!");
    },
    handleInput: function(inputType, inputData) {
        // when enter is input, goto play screen
        if (inputType === 'keydown') {
            if (inputData.keycode === KEYS.VK_RETURN) {
                Game.switchScreen(Game.Screen.winScreen);
            } else if (inputData.keycode === KEYS.VK_ESCAPE){
                Game.switchScreen(Game.Screen.loseScreen);
            }
        }
    }
}

// define win screen
Game.Screen.winScreen = {
    enter: function() {
        console.log("Entered win screen.");
    },
    exit: function() {
        console.log("Exited win screen");
    },
    render: function(display) {
        // Render our prompt to the screen
        for (var i = 0; i < 22; i++) {
            // Generate random background color
            var r = Math.floor(Math.random() * 256);
            var g = Math.floor(Math.random() * 256);
            var b = Math.floor(Math.random() * 256);
            var background = ROT.Color.toRGB([r, g, b]);
            display.drawText(2, i + 1, "%b{" + background + "}You win!");
        }
    },
    handleInput: function(inputType, inputData) {
        // TODO: handle input for win screen
    }
}

// define lose screen
Game.Screen.loseScreen = {
    enter: function() {
        console.log("Entered lose screen.");
    },
    exit: function() {
        console.log("Exited lose screen");
    },
    render: function(display) {
        // Render our prompt to the screen
        for (var i = 0; i < 22; i++) {
            display.drawText(2, i + 1, "%b{red}You lose!");
        }
    },
    handleInput: function(inputType, inputData) {
        // TODO: handle input for lose screen
    }
}

