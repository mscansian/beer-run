import Toybox.Graphics;
import Toybox.Lang;

// Fixed sizes in this app are in pixels of a 260-pixel screen, the Forerunner
// 255 and 955. This scales such a size up to a bigger screen, so a ring keeps
// the same share of a 454-pixel screen. Smaller screens, like the 208-pixel
// Forerunner 55, keep the sizes as they are.
function screenPixels(dc as Graphics.Dc, pixelsAt260 as Number) as Number {
    var width = dc.getWidth();
    if (width <= 260) {
        return pixelsAt260;
    }
    return pixelsAt260 * width / 260;
}
