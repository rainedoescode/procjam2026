import { Display } from "../lib/index.js";

const DISPLAY_SIZE = {
    width: 80,
    height: 24
}

let Game = {
    _display: null,
    _currentScreen: null,
    init: function() {
        this._display = new Display(DISPLAY_SIZE);
        let game = this; // bind current context
        
        let bindEventToScreen = function(event) {
            window.addEventListener(event, function(e) {
                // send event to screen when received
                if (game._currentScreen !== null) {
                    game._currentScreen.handleInput(event, e);
                }
            });
        }
        // Bind keyboard input
        bindEventToScreen('keydown');
        bindEventToScreen('keyup');
        bindEventToScreen('keypress');
    },
    getDisplay: function() {
        return this._display;
    },
    switchScreen: function(screen) {
        // if current screen exists, exit it
        if (this._currentScreen !== null) {
            this._currentScreen.exit();
        }
        // clear display data
        this.getDisplay().clear();

        this._currentScreen = screen;
        if (!this._currentScreen !== null) {
            this._currentScreen.enter();
            this._currentScreen.render(this._display)
        }
    }
}


let screenTest = function(disp) {

    for (let i = 0; i < DISPLAY_SIZE.width; i++) {
        for (let j = 0; j < DISPLAY_SIZE.height; j++) {
            if (!i || !j || i + 1 == DISPLAY_SIZE.width || j + 1 == DISPLAY_SIZE.height) {
                disp.draw(i, j, "#", "gray");
            } else {
                disp.draw(i, j, ".", "#666");
            }
        }
    }
    disp.draw(DISPLAY_SIZE.width >> 1, DISPLAY_SIZE.height >> 1, "@", "goldenrod");
}

window.onload = function() {
    Game.init();
    // screenTest(Game.getDisplay());
    document.body.appendChild(Game.getDisplay().getContainer());
    Game.switchScreen(Game.Screen.startScreen);
}

export { Game as Game };