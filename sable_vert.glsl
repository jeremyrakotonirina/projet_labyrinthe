attribute vec4 position;
attribute vec3 normal;
attribute vec2 texCoord;

uniform mat4 transform;
uniform mat4 modelview;
uniform mat4 projection;

varying vec4 vertPosition;
varying vec2 fragTexCoord;

void main() {
    vertPosition = modelview * position;
    fragTexCoord = texCoord;
    gl_Position = projection * modelview * position;
}
