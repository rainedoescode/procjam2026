import { Display } from "../lib/index.js";

let options = {
    width: 11,
    height: 5
}

let disp = new Display(options);
document.body.appendChild(disp.getContainer());

for (let i = 0; i < options.width; i++) {
    for (let j = 0; j < options.height; j++) {
        if (!i || !j || i + 1 == options.width || j + 1 == options.height) {
            disp.draw(i, j, "#", "gray");
        } else {
            disp.draw(i, j, ".", "#666");
        }
    }
}
disp.draw(options.width >> 1, options.height >> 1, "@", "goldenrod");
