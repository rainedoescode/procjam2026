import { Display } from "../lib/index.js";

const DISPLAY_SIZE = {
    width: 80,
    height: 24
}

let Game = {
    _display: null,
    init: function() {
        this._display = new Display(DISPLAY_SIZE);
    },
    getDisplay: function() {
        return this._display;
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
    screenTest(Game.getDisplay());
    document.body.appendChild(Game.getDisplay().getContainer());
}
