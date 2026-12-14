varying vec2 v_vTexcoord;
varying vec4 v_vColour;
void main(){vec4 c=texture2D(gm_BaseTexture,v_vTexcoord);float spill=max(0.0,c.g-max(c.r,c.b));float a=1.0-smoothstep(0.04,0.24,spill);if(a<0.03)discard;c.g=min(c.g,max(c.r,c.b)+0.025);gl_FragColor=v_vColour*vec4(c.rgb,c.a*a);}
