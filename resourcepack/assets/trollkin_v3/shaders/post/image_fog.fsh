#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:globals.glsl>

uniform sampler2D InSampler;
uniform sampler2D DepthSampler;
uniform sampler2D ImageSampler;

layout(location = 0) in vec2 texCoord;

layout(std140) uniform SamplerInfo {
	vec2 OutSize;
	vec2 InSize;
};

layout(std140) uniform FogConfig {
    float fogDensity;
};

layout(location = 0) out vec4 fragColor;

const float e = 2.718281828459;
const float PI = 3.141592653589;

void main() {
	//vec2 oneTexel = 1.0 / InSize; //one pixel

	vec4 InTexel = texture(InSampler, texCoord);
	vec4 ImageTexel = texture(ImageSampler, vec2(texCoord.x, 1.0 - texCoord.y));
	float depth = texture(DepthSampler, texCoord).r;

	float f = pow(depth, 1.0 / e);
	float g = 1 - f;
	depth = f + f * g;

	float minDist = 0.35 + 0.02 * (sin(GameTime * 75 * 2 * PI) + 1) / 2;
	float maxDist = 0.15 + 0.02 * (sin(GameTime * 75 * 2 * PI) + 1) / 2;
	float t = 0.0;

	if (depth >= minDist) {
		t = 1.0;
	} else if (depth < minDist && depth > maxDist) {
		t = (depth - maxDist) * 5.0;
	} else {
		t = 0.0;
	}

	vec3 fogColor = mix(InTexel.rgb, ImageTexel.rgb, ImageTexel.a);
	
	vec3 finalColor = mix(fogColor, InTexel.rgb, t * fogDensity + (1.0 - fogDensity));

	fragColor = vec4(finalColor, 1.0);
}
