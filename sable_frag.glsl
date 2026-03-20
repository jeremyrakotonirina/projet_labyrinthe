#ifdef GL_ES
precision mediump float;
#endif

uniform float time;  // pour animer le tout
varying vec2 fragTexCoord;

//pour l'aleatoire
float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

//pour l'aleatoire
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f*f*(3.0-2.0*f);
    return mix(mix(hash(i + vec2(0.0,0.0)), 
               hash(i + vec2(1.0,0.0)), u.x),
           mix(hash(i + vec2(0.0,1.0)), 
               hash(i + vec2(1.0,1.0)), u.x), u.y);
}

vec3 calculateNormal(vec2 uv) {
    float eps = 0.01;
    float h = noise(uv);
    float hx = noise(uv + vec2(eps, 0.0));
    float hy = noise(uv + vec2(0.0, eps));
    return normalize(vec3(h - hx, h - hy, eps));
}

void main() {
    vec2 uv = fragTexCoord * 8.0; 
    float t = time * 0.05;
    
    // hauteur sable
    float n1 = noise(uv * 1.0 + t) * 0.5;
    float n2 = noise(uv * 2.0 - t) * 0.25;
    float n3 = noise(uv * 4.0 + t) * 0.125;
    float height = n1 + n2 + n3;
    
    //lumiere
    vec3 normal = calculateNormal(uv);
    vec3 lightDir = normalize(vec3(0.5, 0.8, 0.6));
    float diffuse = max(dot(normal, lightDir), 0.0);
    
    // textures
    float grain = noise(uv * 20.0) * 0.1; // granuleuse
    float variation = noise(uv * 0.5) * 0.3; // variation couleur
    
    // ombres
    vec3 baseColor = mix(
        vec3(0.85, 0.75, 0.55),
        vec3(0.65, 0.55, 0.35),
        height * 0.5 + 0.5 + variation
    );
    
    // lumière finale
    vec3 finalColor = baseColor * (diffuse * 0.8 + 0.2) + grain;
    
    gl_FragColor = vec4(finalColor, 1.0);
}
