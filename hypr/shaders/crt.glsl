#version 300 es
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
uniform float time;
layout(location = 0) out vec4 fragColor;

// ---- Tunables ----------------------------------------------------------
const float CURVATURE          = -0.01; // barrel distortion, 0.0 = flat
const float SCANLINE_STRENGTH  = 0.0;   // 0.0 = off
const float SCANLINE_PERIOD    = 1.0;   // pixels per scanline (raise on HiDPI)
const float MASK_STRENGTH      = 0.0;   // RGB phosphor mask, 0.0 = off
const float VIGNETTE           = 0.35;   // 0.0 = off, higher = darker edges
const float ABERRATION         = 0.0;   // RGB split, in UV units
const float BRIGHTNESS         = 1.12;  // compensates for darkening above
// -------------------------------------------------------------------------

const float TAU = 6.28318530718;

vec2 curve(vec2 uv) {
    uv = uv * 2.0 - 1.0;
    uv *= 1.0 + dot(uv, uv) * CURVATURE;
    uv /= 1.0 + CURVATURE;          // keep edge midpoints on screen
    return uv * 0.5 + 0.5;
}

void main() {
    vec2 uv = curve(v_texcoord);

    // Outside the curved tube: black
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    // Chromatic aberration
    vec3 col;
    col.r = texture(tex, uv + vec2(ABERRATION, 0.0)).r;
    col.g = texture(tex, uv).g;
    col.b = texture(tex, uv - vec2(ABERRATION, 0.0)).b;

    // Screen size from the texture (no resolution uniform is provided)
    vec2 size = vec2(textureSize(tex, 0));

    // Scanlines
    float scan = 0.5 + 0.5 * sin(uv.y * size.y * TAU / SCANLINE_PERIOD);
    col *= mix(1.0, scan, SCANLINE_STRENGTH);

    // RGB phosphor mask
    float m = mod(floor(uv.x * size.x), 3.0);
    vec3 mask = vec3(1.0 - MASK_STRENGTH);
    if (m < 1.0)      mask.r = 1.0;
    else if (m < 2.0) mask.g = 1.0;
    else              mask.b = 1.0;
    col *= mask;

    // Vignette
    float v = uv.x * uv.y * (1.0 - uv.x) * (1.0 - uv.y) * 50.0;
    col *= pow(clamp(v, 0.0, 1.0), VIGNETTE);

    fragColor = vec4(col * BRIGHTNESS, 1.0);
}